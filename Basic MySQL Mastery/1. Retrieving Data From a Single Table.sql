-- ====================// Retrieving Data From a Single Table // ========================

-- -------------// The SELECT Statement // -----------------------
-- 1. The select statement can be used without any clause.
-- 2. The "--" is the comment out command, specified then it will not execute that line.
-- 3. If you don't have any data and try to run just the select command with 1, 2 values then also it is give you result.
-- 4. The clause must be in this static order (select >> from >> where >> order by), if not we will get syntax error.
SELECT *
FROM Customers
WHERE customer_id = 1
ORDER BY first_name;



-- ------------// The SELECT Clause // --------------------------
-- 1. We can use '*' to return all the column or specify the the column you want to retun (first_name, last_name, points).
-- 2. We can use arthametic operation in select commands like (+ " - " * " / " % ) to perform operations and give new value [(points + 10) * 100].
-- 3. "AS" is used as Alais Name for the updates column.
-- 4. Always use AS name with in doube quote and single quote ("" or ''). If you don't specify then you can't specify name's having space in b/w them.
-- 5. We can also use DINSTINCT keyword to get unique list of data. Specify the DINSTINCT at the beginning of the select statement.
SELECT
	first_name,
	last_name,
    points,
    (points + 10) * 100 AS 'new points' -- " * " Will be executed first and then " +", so we have to specified braces!
FROM customers;



-- ----------------// WHERE Clause // ----------------------------
-- 1. We can use comparision operator with where clause like (=, >, >=, <, <=, !=, <>). Note: Not equal to can be used in 2-ways (!= or <>).
-- 2. Always use string (basically text) with in doube quote and single quote ("" or ''). Same applies to date as well.  
SELECT * 
FROM customers
WHERE points = 3000;
-- OR
SELECT * 
FROM customers
WHERE state >= 'VA';
-- OR
SELECT * 
FROM customers
WHERE birth_date <> '1990-01-28';



-- -------------// AND, OR and NOT Operators // ---------------------
-- 1. If you are using multiple AND and OR operatior then make sure your specify in braces (), because the AND operator will be executed first and then the OR. 
-- 2. NOT is use to do the opposite of any OR and AND results. See the 2nd query, we can find that we used NOT before the condition. It will check the condition and then give result opposite of that.
-- 3. The alternate way of NOT is to change the operators wise versa. You can see in the 3rd query. [E.g., "AND" to "OR" and "<" to "<")]
SELECT *
FROM customers
WHERE 
	birth_date > '1990-01-28' OR 
    (points >= 1000 AND state = 'VA');
-- OR
SELECT *
FROM customers
WHERE NOT (birth_date > '1990-01-28' OR points > 1000);
-- OR
SELECT *
FROM customers
WHERE birth_date <= '1990-01-28' AND points <= 1000;



-- -----------------// IN Operator // ---------------------
-- 1. The IN operator is used when we want multiple values to return.
-- 2. If we see the first query, we have multiple arguments to get values for different states.
-- 3. Now, instead of using multiple time's state. We can directly specify IN and provide the values which you want from state table (Refer 2nd query).
-- 4. We can also use NOT operator before IN operator to get values apart from the specified values.
SELECT *
FROM customers
WHERE state = 'VA' OR state ='FL' OR state ='GA';
-- OR
SELECT *
FROM customers
WHERE state IN ('VA','FL','GA');




-- ----------------// BETWEEN Operators // ----------------------
-- 1. This operator is used to get data/values in between the attributes. E.g; Getting values from 1000 points to 3000 points.
-- 2. We can also get values from different range without specifying BETWEEN operator (1st query).
-- 3. As we can in the 2nd query that we have specified BETWEEN operator to get values from particular range.
SELECT *
FROM customers
WHERE points >= 1000 AND points <= 3000;
-- OR
SELECT *
FROM customers
WHERE points BETWEEN 1000 AND 3000;



-- ------------------// LIKE Operator // ----------------------
-- 1. "%" is the operator to get values based on conditions.
-- 2. See 1st query (b%) indicates "get all the values starts with letter 'b' and end with any number of characters. (It doen't matter, wheather it lower or upper case).
-- 3. See 1st query if we specify (%b) then it indicates "get all the values end with letter 'b' and can begin with any number of characters. (It doen't matter, wheather it lower or upper case).
-- 4. See 2nd query (%b%) indicated "get all values which have "b" anywhere. (It returns any number of character after or before "b").
-- 5. See 3rd query (_y) means "get one character before "y" (The number of underscore you specify, it will count and return the character).
-- 6. My name is Vickey then, operator is used as (_____y). It will return values based on underscore and the letter you specify at last.
SELECT *
FROM customers
WHERE last_name LIKE 'b%';
-- OR
SELECT *
FROM customers
WHERE last_name LIKE '%b%';
-- OR 
SELECT *
FROM customers
WHERE last_name LIKE '_____y'; -- have 5 undescore and it will return the values which have y at last!


-- ------------------// REGEXP Operator // ----------------------
-- 1. The name of the operator is Regular Expresiion (REGEXP) and it is similar to Like operator. But we have some advanced features in this expression.
-- 2. If we specify "^" at staring of the string then it says "the last_name must start with field string" (refer 2nd query). 
-- 3. If we specify "%" at end of the string then it says "the last_name must end with field" (refer 3rd query). 
-- 4. We can use multiple pipeline to have multiple search patters (refer 4 query).
-- 5. We can also use "[]" to specify rules. Suppose '[gvp]b' then it will compare any valure in 3 conditiond such as values startes from gb, vp and pb (refer 5th query).
-- 6. We can specify ranges directly like [a-h]b, it check for all possibilities from ab, bb, .....hb.
SELECT *
FROM customers
WHERE last_name REGEXP 'field'; -- returns all the names which have "field" any where!
-- OR
SELECT *
FROM customers
WHERE last_name REGEXP '^field'; -- we don't have any last_name which start with "field" so you will not find any result!
-- OR
SELECT *
FROM customers
WHERE last_name REGEXP 'field$'; -- returns all the last_name which ends with "field"!
-- OR
SELECT *
FROM customers
WHERE last_name REGEXP 'field|mac|rose'; -- you can use "$" and "^" here as well!
-- OR
SELECT *
FROM customers
WHERE last_name REGEXP '[gim]e'; -- starts checking for gb, vp and pb from last_name!



-- ------------------// IS NULL Operator // ----------------------
-- 1. It is use to get details of anu table who don't have any values or specified as null values (1st query).
-- 2. You can also use IS NOT NULL to get opssite result of the IS NULL value (2nd query).
SELECT *
FROM customers
WHERE phone IS NULL; -- Give all the values whoes phone number is not availiable!
-- OR
SELECT *
FROM customers
WHERE phone IS NOT NULL; -- Give all the values whoes phone number is availiable!



-- ------------------// ORDER BY Clause // ----------------------
-- 1. This query is used to filter data based on alpabetical or number wise or accessiding or decending order (see 1st query).
-- 2. We can always use arthimetic operatores in the select clause and get the result as shown in 2nd query.
-- 3. Note: The 2nd query is only applicable for MySQL, it might not work from database servers.
SELECT *
FROM customers
ORDER BY state ASC, first_name DESC; -- We have specified multiple coulmn's and also by ASC or DESC order.
-- OR
SELECT first_name, last_name, 10 AS points 
FROM customers
ORDER BY points, first_name;
-- OR
SELECT *, quantity * unit_price AS total_price -- We want total_price but we dont have that column in DB, so I am using alais (AS) then passing the expression to do the calculation.
FROM order_items
where order_id = '2'
ORDER BY total_price DESC; -- Now, we called the "otal_price" form the 1st line.



-- ------------------// The LIMIT Clause // ----------------------
-- 1. The limit clause is used to get limited rows of data, example if we have 10 rows of data but we need only first 3 then we use this LIMIT (see 1st query).
-- 2. We can also use to get the data in pagination wise. Suppose if we want data form 6-9 columns then we can specify like 2nd query. This will be skipped 1-5 automatically.
-- 3. NOTE: The limit clause must always come at the end. (select >> from >> where >> order by >> limit)
SELECT *
FROM customers
LIMIT 3;  -- Pick the first 3 rows of data.
-- OR
SELECT *
FROM customers
LIMIT 5, 4; -- First number (5) is to skip the no of rows from starting and last number (4) is to select the rows of data after skipping starting 5.
-- OR 
SELECT *
FROM customers
WHERE points >= 500
ORDER BY points DESC -- We are getting the top 3 loyal customers based on points earned.
LIMIT 3;