-- ===============================// Essential MySQL Functions // ===================================== 

-- ------------- // Numeric Functions // -----------------------
-- 1. MySQL had many different inbuilt fucions to work with MySQL numaric values.
-- 2. Check this doc: "https://dev.mysql.com/doc/refman/8.0/en/numeric-functions.html"
SELECT ROUND(5.73);					-- Give the exact near value to the digit.
SELECT ROUND(5.23);
SELECT ROUND(5.7563, 2);				-- It says give the last 2 decimal point of the specified number.
SELECT TRUNCATE(5.7563, 2);				-- It will truncate all the decimal values after the 2 digit.
SELECT CEILING(5.2);					-- Smallest integer greater or equal to the specified number. 
SELECT FLOOR(5.2);					-- Largest integer greater or equal to the specified number.
SELECT ABS(5.2); -- OR -- SELECT ABS(-5.2);	-- It give the exact value specified, only positive.
SELECT RAND();						-- It generate random floating point number b/w 0-1. 


-- ------------- // String Functions // -----------------------
-- 1. We also have certain string functions to play with string values or words.
-- 2. Check this doc for more: "https://dev.mysql.com/doc/refman/8.0/en/string-functions.html"
SELECT LENGTH('Vickey');				-- It give the length of string specified.
SELECT UPPER('Vickey');					-- It give the letters in upper case of string specified.
SELECT LOWER('Vickey');					-- It give the letters in lower case of string specified.
-- Clean the spaces before & after of the string specified.
SELECT  LTRIM('  Vickey');
SELECT  RTRIM('Vickey   ');
SELECT  TRIM('   Vickey   '); 
-- Get the Left & Right values from the string specified.
SELECT LEFT('Vickey',4);
SELECT RIGHT('Vickey',2);
-- Get the substring details, any where from the string specified.
SELECT SUBSTRING('Vickey',3,5); 			-- Where 3 is the string placeholder from where it should start and it should get the value upto 5.
SELECT SUBSTRING('Vickey',3);				-- It will return everything after 3rd place.
-- Search anything letter/word/string from the specified string.
SELECT LOCATE('i', 'Vickey');
-- Replace the string values from the specified string values.
SELECT REPLACE('Vickey Singh','Singh','Rajpoot');
-- Concatinating of string values.
USE sql_store;
SELECT CONCAT(first_name, ' ', last_name) AS Full_Name
FROM customers;


-- ------------- // Date Functions in MySQL // -----------------------
-- 1. All the dates & time function to check from the list below.
-- 2. This is only for MySQL but standard one you have to follow the last one.
SELECT NOW(), CURDATE(),CURTIME();
-- This below will give the output in integer values.
SELECT YEAR(NOW());				  		-- Give the year from the NOW function.
SELECT MONTH(NOW());						-- Give the month from the NOW function.
SELECT DAY(NOW());						-- Give the day from the NOW function.
SELECT HOUR(NOW());						-- Give the hour from the NOW function.
SELECT SECOND(NOW());						-- Give the second from the NOW function.
SELECT HOUR(NOW());						-- Give the hour from the NOW function.
-- This below will give the output in string values.	
SELECT MONTHNAME(NOW());					-- Give the month from the NOW function.
SELECT DAYNAME(NOW());						-- Give the day from the NOW function.
-- This below is part of SQL standard language, so we can use this widely.
SELECT EXTRACT(MONTH FROM NOW());
SELECT EXTRACT(YEAR FROM NOW());
SELECT EXTRACT(HOUR FROM NOW());
-- Example.
SELECT *
FROM orders
WHERE YEAR(order_date) >= YEAR(NOW());
 

-- ------------- // Formatting Dates and Times // -----------------------
-- 1. For more useful and great representation we will also format the data and time in different ways.
-- 2. Check this doc: https://dev.mysql.com/doc/refman/8.0/en/date-and-time-functions.html
SELECT DATE_FORMAT(NOW(), '%y');					-- 2 Digit Year Number.
SELECT DATE_FORMAT(NOW(), '%Y');					-- 4 Digit Year NUmber.
SELECT DATE_FORMAT(NOW(), '%m %Y');					-- Month & year in digits.
SELECT DATE_FORMAT(NOW(), '%M %y');					-- Month and year in string.
SELECT DATE_FORMAT(NOW(), '%M %d %Y');				-- Give month,day & Year.
SELECT TIME_FORMAT(NOW(), '%H:%I %a/p');				-- Give Hour and PM/AM.


-- ------------- // Calculating Dates and Times // -----------------------
-- 1. Difference in date or adding an hour will help you with this.
-- 2. The difference will only return the days not the time/hour, even if you need NOW().
SELECT DATE_ADD(NOW(), INTERVAL -1 YEAR);
SELECT DATE_SUB(NOW(), INTERVAL 1 YEAR);
SELECT DATEDIFF('2025-10-10','2025-11-12');
SELECT TIME_TO_SEC('09:00') - TIME_TO_SEC('09:01');


-- ------------- // The IFNULL and COALESCE Functions // -----------------------
-- 1. IFNULL will subsititute the values specified in place of NULL.
-- 2. COALESCE: If shipper id is NULL, then return the value in comments column and if comments column is also NULL then return not assigned.
USE sql_store;
SELECT
	order_id,
      IFNULL(shipper_id, 'Not assigned') AS Shipper
FROM orders;
-- OR (COALESCE)
USE sql_store;
SELECT
	order_id,
      COALESCE(shipper_id, comments, 'Not assigned') AS Shipper
FROM orders;
-- OR
SELECT 
	CONCAT(first_name, '', last_name) AS Customer,
      COALESCE(phone, 'Unknown') AS Phone
FROM customers;
	
      
-- ------------- // The IF Function // ----------------------- 
-- 1. Paas arguments to get the result, as shown in the first example. (Check UNION Operator for getting same result)
-- 2. Expression:IF(expression, first, second), give expression and then specify the arguments.
SELECT 
	order_id,
      order_date,
      IF(
		YEAR(order_date) = YEAR (NOW()),
            'Active',
            'Archived') AS Catogery
FROM orders;
-- OR 
SELECT 
	product_id,
      name,
      COUNT(*) AS orders,
      IF(COUNT(*) >1, 'Many Times','Once') AS Frequency
FROM products
JOIN order_items USING(product_id)
GROUP BY product_id, name;


-- ------------- // The CASE Operator // -----------------------
-- 1. It is similar to IF, but with more arguments to specify so we use CASE.
-- 2.
SELECT 
	order_id,
      CASE
		WHEN YEAR(order_date) = YEAR(NOW()) THEN 'Active'
            WHEN YEAR(order_date) = YEAR(NOW()) - 4 THEN 'Last Year'
            WHEN YEAR(order_date) < YEAR(NOW()) - 10 THEN 'Archived'
            ELSE 'Future'
	END AS Catogery
FROM orders; 
-- OR
USE sql_store;
SELECT 
	CONCAT(first_name, ' ', last_name) AS Customer,
      points,
      CASE
		WHEN points > 3000 THEN 'Gold'
            WHEN ponits >= 2000 THEN 'Silver'
            ELSE 'Bronze'
	END AS Category 
FROM customers;
