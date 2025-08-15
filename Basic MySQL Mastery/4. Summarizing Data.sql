-- ====================================// Summarizing Data // =================================================== 

-- ------------- // Aggregate Functions // -----------------------
-- 1. We have certain built-in functions with in MySQL where SQL uses to do some calculative task so we call it as aggregates fnctions.
-- 2. Types of functions: MAX(), MIN(), AVG(), SUM() & COUNT(). All these functions can be called in sql so we use round braces().
-- 3. We can also apply this MAX, MIN & AVG with date and string values!
-- 4. We can use arthematic operation in this functions. Eg; See SUM function.
-- 5. If we specify the where clause, the result of all this functions will show based on conditions applied.
-- 6. By default all this functions takes duplicate values so we have to use DUPLICATE keyword to get unique values.
SELECT 
	MAX(invoice_total) AS Highest,							-- Get MAX value from invoice total from invoices table!
      MIN(invoice_total) AS Lowest,								-- Gives you MIN of invoice table!
      AVG(invoice_total) AS Average,							-- Gives you AVG of invoice table!
      SUM(invoice_total*2.5) AS Total,							-- Gives you SUM of invoice table!
      COUNT (payment_date) AS 'No of Invoices',						-- Gives you No of Count in invoice table, but don't count null values rows!
      COUNT(*) AS 'No of Invoices with/without Null Value',				-- Gives you No of Count in invoice table, null rows all included in this!
      COUNT(DISTINCT client_id) AS 'No of client_is with no duplicate Value'		-- Gives unique count for all list of data, no matter if it is duplicated!
FROM invoices
WHERE invoice_date > '2019-07-01';




-- ------------- // The GROUP BY Clause // -----------------------
-- 1. The group by can be used in different ways.
-- 2. Make sure the order of clause must be one-by-one without any change (SELECT>>FROM>>WHERE>>GROUP BY>>ORDER BY).
-- 3. The 2nd query is multiple join from different tables.
SELECT 
	client_id,							-- Get client_id!
      SUM(invoice_total) AS Total_Sales			-- Get SUM of invoice total as Total Sales!
FROM invoices
WHERE invoice_date >= '2019-07-01'				-- Details will be fetched based on this conditons!
GROUP BY client_id						-- The grouping is done based on client_id!
ORDER BY Total_Sales DESC;					-- Get deatils in decending order! (Total Sales is called here from line 3)
-- OR
SELECT 
	city,								-- Get city from diffeent table!
      state,							-- Get state from different table!
      SUM(invoice_total) AS Total_Sales			-- Get SUM of invoice total as Total Sales from invoice table!
FROM invoices i							-- Take invoice as i!
INNER JOIN clients						-- Innere Join/Join with clients by using client_id from both table (invoices & clients)!
	USING(client_id)						
GROUP BY city, state;						-- The grouping is done based on city & state!




-- ------------- // The HAVING Clause // -----------------------
-- 1. If you want to filter out data without using WHERE clause then you can use HAVING clause.
-- 2. We use HAVING clause to filter data after the GROUP clause. With WHERE clause we can group data before rows are grouped and with HAVING clause we can group data after rows are grouped.
-- 3. Note: The column which we use in HAVING clause, must be part of SELECT clause.
-- 4. As a thumb rule, when ever you have aggrigate function in SELECT statement and you are grouping the data then you must select/call all the column mentioned in SELECT clause to GROUP BY clause.
SELECT 
	client_id,							
      SUM(invoice_total) AS Total_Sales,
      COUNT(*) AS 'No of Invoices'
FROM invoices
-- WHERE 'Total Sales' > 500				-- The reason why this is commented out because, we can not use Total Sales in WHERE clause to get the data as it is not grouped yet!
GROUP BY client_id					
HAVING Total_Sales > 500;				-- Since the grouping is done above now, we can use HAVING clause to filter out data!
-- OR
SELECT 
	client_id,							
      SUM(invoice_total) AS Total_Sales,
      COUNT(*) AS No_of_Invoices
FROM invoices
-- WHERE 'Total Sales' > 500					-- The reason why this is commented out because, we can not use Total Sales in WHERE clause to get the data as it is not grouped yet!
GROUP BY client_id					
HAVING Total_Sales > 500 AND No_of_Invoices > 5;	-- We can use multiple conditons in HAVING clause as shown here!
-- OR (Get cx details located in Verginia 'VA' who have spent more than $100.)
USE sql_store;
SELECT 
	c.customer_id,
      c.first_name,
      c.last_name,
      SUM(oi.quantity * oi.unit_price) AS Total_Sales
FROM customers c
INNER JOIN orders o USING(customer_id)
INNER JOIN order_items oi USING(order_id)
WHERE state = 'VA' 
GROUP BY
	c.customer_id,
      c.first_name,
      c.last_name
HAVING Total_Sales > 100;




-- ------------- // The ROLLUP Operator // -----------------------
-- 1. This is used to sumarize data for the aggrigates fuctions, by just adding WITH ROLLUP operator in GROUP BY.
-- 2. The ROLLUP operator only applies to functions so the other columns seleted will not get summarized (Have only one SUM aggregate, so it will call in GROUP BY).
-- 3. If we use the ROLLUP operator by grouping multiple columns, we can see summary values of each group as well as well as entire result set.
-- 4. This ROLLUP is not availible to other sql servers, this is only availiable in MYSQL.
SELECT
	client_id,
      SUM(invoice_total) AS Total_Sales
FROM invoices
GROUP BY client_id WITH ROLLUP;					-- The Total Sales for all over client is summarized at last!
-- OR
SELECT
	state,
      city,
      SUM(invoice_total) AS Total_Sales
FROM invoices i
JOIN clients c using(client_id)
GROUP BY state, city WITH ROLLUP;					-- The grouping is done for kultiple columns, so the sum of each coulmn set and final overall set will be shown.

