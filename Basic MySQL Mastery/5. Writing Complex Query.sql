-- ====================================// Writing Complex Query // =================================================== 

-- ------------- // Introduction // -----------------------
-- Restore the Data base to its orginal state by running the sql query file again.



-- ------------- // Subqueries // -----------------------
-- // Find products that are more expensive then lattuce (id=3)?
SELECT *
FROM products
WHERE unit_price > (
		SELECT unit_price
            FROM products
            WHERE product_id =3
			);
-- // Find employees who earn more than average salary?
USE sql_hr;
SELECT *
FROM employees
WHERE salary > (
		SELECT AVG(salary)
            FROM employees
			);




-- ------------- // The IN Operator // -----------------------
-- // Find products that have never been orderd?
USE sql_store;
SELECT *
FROM products
WHERE product_id NOT IN (
		SELECT DISTINCT product_id
		FROM order_items
				);
-- //Find client without invoices?
USE sql_invoicing;
SELECT *
FROM clients
WHERE client_id NOT IN (
		SELECT DISTINCT client_id
		FROM invoices
			);




-- ------------- // Subqueries vs Joins // -----------------------
-- 1. If you see the above IN operator we are using SUB queries but we can also acheive that using JOIN function.
-- 2. Some times the complexity of the subquery will be hard to understand and also a abit tricket to write. so we can use JOINS to easy understand.
-- //Find client without invoices?
SELECT *
FROM clients
LEFT JOIN invoices USING(client_id)
WHERE invoice_id IS NULL;
-- // Find customers who have ordered lattuce (id=3). select customer_id, first_name & last_name?
SELECT *
FROM customers
WHERE customer_id IN (
		SELECT 
			o.customer_id
            FROM order_items oi
            INNER JOIN orders o USING(order_id)
            WHERE product_id = 3);
-- OR
SELECT DISTINCT 
	customer_id, 
      first_name, 
      last_name
FROM customers c
INNER JOIN orders o USING(customer_id)
INNER JOIN order_items oi USING (order_id)
WHERE oi.product_id = 3;




-- ------------- // The ALL Keyword // -----------------------
-- 1. All is kind on MySQL keyword to get the result in another way.
-- 2. See 2nd query for more info about ALL keyword. All keyword will directly compare the values no matter if we have multiple data to compare.
-- 3. If you see in below MAX query (1st query), client 3 have multiple invoices, first we are getting the MAX values of client 3 and then compare the result set. But in ALL we can directly compare  all the values.
-- // Select all invoices, which are larger than invoice of client 3?
SELECT *
FROM invoices
WHERE invoice_total > (					-- This willl give MAX of all the invoices than compared with invoice_total to give result.
	SELECT MAX(invoice_total)
	FROM invoices
	WHERE client_id = 3
				);		
-- OR // This above can also be acheived with ALL keyword?
SELECT *
FROM invoices
WHERE invoice_total > ALL(
		SELECT
			invoice_total			-- The only difference is this line, instead of MAX using ALL but only the places are changed.
		FROM invoices
            WHERE  client_id = 3
				);




-- ------------- // The ANY Keyword // -----------------------
-- 1. It is similar to IN operator but the writing method is different. The (IN) and (= ANY) are same.
-- 2. The 1st query is implemented by using IN operator and the second one is with = ANY.
-- // Select client with at least two invoices? 
SELECT *
FROM clients
WHERE client_id IN (					-- Instead of this "IN" we can also use  "= ANY"!
	SELECT client_id
	FROM invoices
	GROUP BY client_id
	HAVING COUNT(*) >= 2 			
			);




-- ------------- // Correlated Subqueries // -----------------------
-- 1. The realtion between amin query and sub query is called correlated sub query and it is most likely used to query the same table.
-- // For each employee calculate calculate avg salary for employee.office and then return the employee if sal > avg?
USE sql_hr;
SELECT *
FROM employees e							-- Here we are using employee table as e!
WHERE salary > (
	SELECT AVG(salary)
      FROM employees						-- Again we are using employee table to compare wth in the table!
      WHERE office_id = e.office_id
		);




-- ------------- // The EXISTS Operator // -----------------------
-- 1. If we use IN operator in with sub queries then all the result will be compared back to back and then it will most likely slower the query if we have huge data to compare.
-- 2. In situation like above statement we use EXISTS operator were it always checks the existance instead of returning the value.
-- // Select clients that have an invoice?
SELECT *
FROM clients c
WHERE EXISTS (
	SELECT DISTINCT client_id
      FROM invoices
      WHERE client_id = c.client_id
		);
-- // Find product that have never been ordered?
USE sql_store;
SELECT *
FROM products p
WHERE NOT EXISTS (
	SELECT product_id
      FROM order_items
      WHERE product_id = p.product_id
			);




-- ------------- // Subqueries in the SELECT Clause // -----------------------
-- 1. The sub queries are not only limited to where clause but also can be used in select andn from clause.
-- 2. We will see how to use multiple select sub queries in the select clause only.
-- // Select invoice total, avg of all invoices and then get difference of avg invoice and each invoices.
SELECT 
	invoice_id,
      invoice_total,
      (SELECT AVG(invoice_total)							-- First Select sub query to get AVG!
	FROM invoices) AS 'Invoice Average',
      invoice_total - (SELECT 'Invoice Average') AS Difference		-- Second to get difference b/w AVG and each invoices!
FROM invoices;
-- OR
SELECT	
	client_id,
      name,								
      (SELECT SUM(invoice_total)						
      FROM invoices
      WHERE client_id = c.client_id) AS Total_Sales,				-- Get SUM of all client who match the clients in invoices!
      (SELECT AVG(invoice_total)
      FROM invoices) AS Average,							-- Get AVG of invoice_total from invoices table!
      (SELECT Total_Sales - Average) AS Difference				-- Get the difference of Total sales and avg!
FROM clients c;




-- ------------- // Subqueries in the FROM Clause // -----------------------
-- 1. The sub queries are not only limited to FROM clause but also can be used in select and with in from clause.
-- 2. If you see the below query, I am using the above WHERE clause query as sub query in FROM clause.
-- 3. The same query can also be used as "Views" and called as many time you want, we will see in upcoming articles.
SELECT *
FROM (
	SELECT
		client_id,
		name,
		(SELECT SUM(invoice_total)
		FROM invoices
		WHERE client_id = c.client_id) AS Total_Sales,			-- Get SUM of all client who match the clients in invoices
		(SELECT AVG(invoice_total)
		FROM invoices) AS Average,    					-- Get AVG of invoice_total from invoices table!
		(SELECT Total_Sales - Average) AS Difference			-- Get the difference of Total sales and avg!
	FROM clients c
      ) AS Sales_Summary
WHERE total_sales IS NOT NULL;

