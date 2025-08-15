-- =====================// Indexing & High Performance //======================
-- Indexes are very important in improving query performances.
-- We should always make use of indexes for large and most used traffic databases.


-- ---------- // Indexes //-----------------
-- Run the script to import 1000 rows of that so that we can see indexes and impact on performance.
-- Indexes are basically data structures which are basically used to find data in quick manner.
-- Example: Consider telephone directory, we can quickly find someone phone number because contact are shorted by first and last name, this way we don't have to go with every contect in the directory. 
-- Suppose have customer where list of state are availiable (NY, KA, TA, SA, PK, SK, SA) Now if we want SA state customer then SQL will store scan from starting to end until it finds all the SA state and it takes a lot of time if you have millions of record so we use indexes to simplify it.
-- It short the state column in alphabetical order so it should not scan complete coulmn, so just create index on state column and this will make it availiable in alphebetical order refering to actual table.
-- The indexs are very smart, they store data in memory when compare to orginal table which store in disk.
-- They also have some drawback as well:
-- a) Increase size of database (because it is permanently stored next to the table column).
-- b) Slow down the writes (When we do update/delete/create in orginal table, this should also be updates and it slowers the write speed).
-- We should always avoid indexes while creating the table, instead do it later based on the query which is performance critical.
-- They are really stored as binary tree like structure but in SQL it stores in table format.




-- ---------- // Creating Indexes //-----------------
SELECT customer_id FROM customers WHERE state = 'CA';				-- This is query to get the customer id!
EXPLAIN SELECT customer_id FROM customers WHERE state = 'CA';		-- To check how sql is executing the query!
-- The result will give you column name called "type" which say's it scanned "ALL" so it is not good as it scanned over all 1010 rows (current cx table record is also 1010)!
-- Now we will index and then we will she how it works

CREATE INDEX idx_state ON customers (state);
EXPLAIN SELECT customer_id FROM customers WHERE state = 'CA';
-- Now if we see the type column and no of rows scanned it will be show as "type = ref" and "rows columns = 112"!
-- This is how we reduced from 1010 rows scanning to 112, which is very quick!

EXPLAIN SELECT customer_id FROM customers WHERE points > 1000;
CREATE INDEX idx_points ON customers (points);
EXPLAIN SELECT customer_id FROM customers WHERE points > 1000;




-- ---------- // Viewing Indexes //-----------------
-- The below query will give all the details about indexes we have on our customers table and also the estimate scan/run.
SHOW INDEXES IN customers;

-- To get acurate run/scan we can use this below command on customer table!
ANALYZE TABLE customers;
SHOW INDEXES IN customers;				-- Run the command again to get the analyse values!

-- MySQL will also create indexes by default when we create relatioship betweent the tables!
SHOW INDEXES IN orders;




-- ---------- // Prefix Indexes //-----------------
-- While creating indexes if our main table column is CHAR, VARCHAR, TEST, BLOB, it will take a lot of storage, untimately impacting performamce.
-- We will put only first few character or pre-fix of the column to make it smaller.
CREATE INDEX idx_lastname ON customers (last_name (20));		-- This is optinal for char and varchar column but compulsary for text/blob!




-- ---------- // Full-text Indexes //-----------------
-- Execute the Full-text sample example database with data in it.
USE sql_blog;
CREATE FULLTEXT INDEX idex_title_body ON posts (title, body);

-- This will give you all the match case for react redux in body or title or in middle of statement or any other combination!
SELECT *
FROM posts
WHERE MATCH(title, body) AGAINST('react redux');


-- Also we can get relevance score (0-1), for each phrase that contains the phrase specified to look for.
SELECT *, MATCH(title, body) AGAINST('react redux') AS Relevance_Score
FROM posts
WHERE MATCH(title, body) AGAINST('react -redux');


-- We can also get just the rows which have react but not redux!
SELECT *, MATCH(title, body) AGAINST('react redux') AS Relevance_Score
FROM posts
WHERE MATCH(title, body) AGAINST('react -redux' IN BOOLEAN MODE);


-- We can also get just the rows which have 'react' but not 'redux', but should include 'form' either in text or body!
SELECT *, MATCH(title, body) AGAINST('react -redux +form') AS Relevance_Score
FROM posts
WHERE MATCH(title, body) AGAINST('react -redux +form' IN BOOLEAN MODE);


-- We can also search for exact phrase!
SELECT *, MATCH(title, body) AGAINST('handling a form') AS Relevance_Score
FROM posts
WHERE MATCH(title, body) AGAINST('"handling a form"' IN BOOLEAN MODE);		-- Put in double quotes to get the exact terms/phrase!




-- ---------- // Composite Indexes //-----------------
-- So if you look in below example the SQL index will scan quickly the state = CA but it should go for full table scan with respect to points.
-- To help with this problem we use composite indexes. We have max of 16 column in indexes which is way more!
USE sql_store;
SHOW INDEXES IN customers;
EXPLAIN SELECT customer_id FROM customers
WHERE state = 'CA' AND POINTS >1000;

-- Let's create new index and test it and it faster!
CREATE INDEX idx_state_points ON customers (state, points);
EXPLAIN SELECT customer_id FROM customers
WHERE state = 'CA' AND POINTS >1000;

-- Droping indexes.
DROP INDEX idx_state ON customers;
DROP INDEX idx_points ON customers;




-- ---------- // Order of Columns in Composite Indexes //-----------------
-- We should always use the most used column at first!
SELECT customer_id
FROM customers
WHERE state = 'CA' AND last_name LIKE 'A%';

-- What do you think which one should we use, lets see the most used/count of distinct rows (Cardinality)!
SELECT 
	COUNT(DISTINCT state),				-- We have 48 rows count!
    COUNT(DISTINCT last_name)			-- We have 996 row count!
FROM customers;

-- Lets create index for the data we got from the index cardinality!
CREATE INDEX idx_lastname_state ON customers (last_name, state);	-- We used first last_name as it has more row count but this is not the right assumption, see below example!

-- Lets see how much row in scanned!
EXPLAIN SELECT customer_id
FROM customers
WHERE state = 'CA' AND last_name LIKE 'A%';			-- It scanned about 40 rows!


-- Lets create index for opposite way!
CREATE INDEX idx_state_last_name ON customers (state, last_name);

-- Lets see other way now!
EXPLAIN SELECT customer_id
FROM customers
WHERE state = 'CA' AND last_name LIKE 'A%';			-- It scanned about 7 rows!


-- We can also ask SQL what index to use to check for better performace!
EXPLAIN SELECT customer_id
FROM customers
USE INDEX (idx_state_last_name)
WHERE state = 'NY' AND last_name LIKE 'A%';			-- It scanned only 2 rows!


-- Lets change the look up operator and test which is better one (1st Index)!
EXPLAIN SELECT customer_id
FROM customers
USE INDEX (idx_state_last_name)
WHERE state LIKE 'A%' AND last_name LIKE 'A%';			-- It scanned about 51 rows!

-- Lets change the look up operator and test which is better one (2nd Index)!
EXPLAIN SELECT customer_id
FROM customers
USE INDEX (idx_lastname_state)
WHERE state LIKE 'A%' AND last_name LIKE 'A%';			-- It scanned about 40 rows!




-- ---------- // When Indexes are Ignored //-----------------
-- If you run this below query you will see that it is scanning all the rows but to be honost it is uisng index but you still want to further index it.
EXPLAIN SELECT customer_id FROM customers
WHERE state = 'CA' or points > 1000;				-- This is idexed but scanned 1010 rows (current row in our table)\

-- We have to split this in to two parts using UNION!
EXPLAIN
	SELECT customer_id FROM customers
    WHERE state = 'CA'							-- The current index will satisfy our first query!
    UNION
    SELECT customer_id FROM customers
    WHERE points >1000;							-- This will not completely help us to improve much performace as we don't have any index for it, so will create one!
    
-- Create index for 2nd part of query!
CREATE INDEX idx_points ON customers (points);

-- Now when we run our previous query to get the output!
EXPLAIN
	SELECT customer_id FROM customers
    WHERE state = 'CA'							-- The current index will satisfy our first query!
    UNION
    SELECT customer_id FROM customers
    WHERE points >1000;							-- The points index will satisfy the 2nd one now!
    
-- Now our scanned records for the rows is 112+528 which is much improved!
SHOW INDEXES IN customers;



-- ---------- // Using Indexes for Sorting //-----------------
-- Now we have already created index for our state column, so when we use this below query it will make use of indexes.
EXPLAIN SELECT customer_id FROM customers ORDER BY state;

-- What happans if we use to sort any column which is not indexed, this will do full scan!
EXPLAIN SELECT customer_id FROM customers ORDER BY first_name;

-- Now whenever we use indexes with sorting in different ways it might give the result accurate but in return it will also increase the query costs.
-- We should always make sure the proper use of sort to understand better about this.

-- You can always look for expensive query cost by using this below command!
SHOW STATUS LIKE 'last_query_cost';



-- ---------- // Covering Indexes //-----------------
-- It act like covering index andit is easy one for the best far!
EXPLAIN SELECT customer_id FROM customers ORDER BY state;			-- It used index column at is best!
EXPLAIN SELECT * FROM customers ORDER BY state;						-- This is doing full scan now!
EXPLAIN SELECT customer_id, state FROM customers ORDER BY state;	-- It covers the other column which is not indexed!




-- ---------- // Index Maintenance //-----------------
-- To much of good thing is very bad things like below:
-- Duplicate indexes.
-- Redundant indexes [(A, B)->(A)] this is redundant.




-- ---------- // Performance Best Practices //-----------------
/*
 Here is a summary of all the performance best practices we discussed in this 
course. This list is not complete by any means, but it contains guidelines that can 
help solve a lot of performance problems. If you’re interested in learning more 
about this topic, take a look at the additional resources later in this document.
 
1. Smaller tables perform better. Don’t store the data you don’t need. Solve today’s 
problems, not tomorrow’s future problems that may never happen. 

2. Use the smallest data types possible. If you need to store people’s age, a 
TINYINT is sufficient. No need to use an INT. Saving a few bytes is not a big 
deal in a small table, but has a significant impact in a table with millions of 
records. 

3. Every table must have a primary key. 

4. Primary keys should be short. Prefer TINYINT to INT if you only need to store a 
hundred records. 

5. Prefer numeric types to strings for primary keys. This makes looking up records 
by the primary key faster. 

6. Avoid BLOBs. They increase the size of your database and have a negative 
impact on the performance. Store your files on disk if you can. 

7. If a table has too many columns, consider splitting it into two related tables 
using a one-to-one relationship. This is called vertical partitioning. For 
example, you may have a customers table with columns for storing their 
address. If these columns don’t get read often, split the table into two tables 
(users and user_addresses). 

8. In contrast, if you have several joins in your queries due to data fragmentation, 
you may want to consider denormalizing data. Denormalizing is the opposite of 
normalization. It involves duplicating a column from one table in another table 
(to reduce the number of joins) required. 

9. Consider creating summary/cache tables for expensive queries. For example, if 
the query to fetch the list of forums and the number of posts in each forum is 
expensive, create a table called forums_summary that contains the list of 
forums and the number of posts in them. You can use events to regularly refresh 
the data in this table. You may also use triggers to update the counts every time 
there is a new post.

10.Full table scans are a major cause of slow queries. Use the EXPLAIN statement 
and look for queries with type = ALL. These are full table scans. Use indexes to 
optimize these queries. 

11. When designing indexes, look at the columns in your WHERE clauses first. 
Those are the first candidates because they help narrow down the searches. 
Next, look at the columns used in the ORDER BY clauses. If they exist in the 
index, MySQL can scan your index to return ordered data without having to 
perform a sort operation (filesort). Finally, consider adding the columns in the 
SELECT clause to your indexes. This gives you a covering index that covers 
everything your query needs. MySQL doesn’t need to retrieve anything from 
your tables. 

12.Prefer composite indexes to several single-column index. 

13. The order of columns in indexes matter. Put the most frequently used columns 
and the columns with a higher cardinality first, but always take your queries 
into account. 

14. Remove duplicate, redundant and unused indexes. Duplicate indexes are the 
indexes on the same set of columns with the same order. Redundant indexes are 
unnecessary indexes that can be replaced with the existing indexes. For 
example, if you have an index on columns (A, B) and create another index on 
column (A), the latter is redundant because the former index can help. 

15. Don’t create a new index before analyzing the existing ones. 

16.Isolate your columns in your queries so MySQL can use your indexes. 

17. Avoid SELECT *. Most of the time, selecting all columns ignores your indexes 
and returns unnecessary columns you may not need. This puts an extra load on 
your database server. 

18.Return only the rows you need. Use the LIMIT clause to limit the number of 
rows returned. 

19.Avoid LIKE expressions with a leading wildcard (eg LIKE ‘%name’). 

20.If you have a slow query that uses the OR operator, consider chopping up the 
query into two queries that utilize separate indexes and combine them using the 
UNION operator.
/*
