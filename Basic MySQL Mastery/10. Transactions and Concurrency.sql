-- ========= // Transactions and Concurrency // ========
-- A transactions is group of SQL stateme nts that represent a single unit of work. (All that statement should be executed, if not it fails)
-- Ex:  Bank CREDIT & DEBIT transactions (Lets see that I send 100 ruppes to your bank account and if it debited and then credited in to your bank account then, it should work, if not is should roll back the changes) 
-- This is where ACID properties will come into picture!
-- No 1) Atomicity: No matter how many transactions/statements are executed from N numbers of statements, if an single also fails then revert back all the changes!
-- No 2) Consistency: It means when the we will not have any tables/db with inconsistance data, when it successfully complete the Atomicity.
-- No 3) Isolation: This above transactions are isolated/protected from each other, if they try to modify the same data!
-- No 4) Durability: Means once the transactions is committed, the changes made by those transactions is permanent so that we don't loose any data on power failure/crash!
-- Run the DB script to get started freshly on this course. (create_database)


-- ------------- // Create Transactions? // -----------------
-- 1. The transactions should always begin with START and later to end it we have to mention COMMIT.
USE sql_store;
START TRANSACTION;
INSERT INTO orders (customer_id, order_date, status)			-- First set of sql commands!
VALUES (1, '2025-02-02', 1);

INSERT INTO order_items
VALUES (LAST_INSERT_ID(), 1, 1, 1);								-- Second set of SQL command!
COMMIT;
-- This will run and give the result in orders and order_items table!
-- Now we will make it to fail by running only first set of commands and then disconnect from the server to recreate the problem, you will see that the entry will not happen because the second command did not run! 

-- Now most of the time when we want to check some error or manually rollbacking the transactions, then you can use ROLLBACK operator instead of COMMIT!
USE sql_store;
START TRANSACTION;
INSERT INTO orders (customer_id, order_date, status)			-- First set of sql commands!
VALUES (1, '2025-02-02', 1);

INSERT INTO order_items
VALUES (LAST_INSERT_ID(), 1, 1, 1);								-- Second set of SQL command!
ROLLBACK;



-- ------------- // Concurrency and Locking // -----------------
-- 1. Most of time when we run the transactions it will be under progress, so at this time when any other user trying to update the same table or data, will it not allow because it put a lock.
-- 2. So no two users can update the same data/row once the 1st transactions complete. Once COMMIT is done, then it move to second one.
-- 3. We can run the below command one by one, in 2 different sessions and you will see that the second command will be on hold/timed out until the first one complete.
USE sql_store;
START TRANSACTION;
INSERT INTO orders (customer_id, order_date, status)			-- First set of sql commands!
VALUES (1, '2025-02-02', 1);
COMMIT;



-- ------------- // Concurrency Problems // -----------------
-- 1. LOST UPDATES: Suppose if T1 tried to make changes in customer city and T2 tries to update points at the same for the same customer, then we might loose the data which was updated by T1, so we use locks which is by default enabled.
-- 2. DIRTY READ: We are making changes in T1 with customer points and one users is trying to get details of customer points at the same time to analyze, now he will get wrong data as still the T1 is not yet commited. What if T1 rollback the changes, then it is called dirty read.
-- 3. So we define isolation levels mentioned below and we will see later in this course. We have 4 of them.
-- 4. READ COMMITTED: When we set isolation level to any transaction to READ COMMITED, that will only read committed data.
-- 5. NON-REPEAT RECORDS (REPEATABLE READ): What if we read different data which is before and after commiting of data.(EX; if cx has zero discount and your run a transaction to give cx 10% discount and at the same time discount is read to apply. In the same transaction we write one more query for 0 discount, now it reads 0 discount so this is called NON-REPEATING RECORDS.
-- 6. PHANTOM READS (SERIALIZABLE): Suppose we are query customer who have more then 10 orders to give them discount and at the same time you are updating the points table to give them discount, later if some customer orders and he might be eligible then it will not be read in the discount catogery because he missed it as the transactions of not committed.
-- 7. SERIALIZABLE is the highest level of isolation which can be applied so that it should update the record/table one after the others. Note: This will impact system performace so we have to use only when it is critical.



-- ------------- // Transaction Isolation Levels (Check One Notes) // -----------------
-- 1. The higher the isolation, the more the resource is required so make sure to use accordingly!
SHOW VARIABLES LIKE 'transaction_isolation';						-- To get the current isolation level we can use this commands!
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;						-- This will set to most highest priority level as discussed above! 
SET SESSION TRANSACTION ISOLATION LEVEL SERIALIZABLE;						-- This will make the isolation level active onyl when the sessions are availiable! 
SET GLOBAL TRANSACTION ISOLATION LEVEL SERIALIZABLE;						-- This will set Isolation level to global! 



-- ------------- // READ COMMITTED Isolation Level // -----------------
-- 1. To replicate the issue, we have to use 2 different windows!
-- This is to run in first window!
USE sql_store;
SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
SELECT points
FROM customers
WHERE customer_id = 1;

-- This is to run the 2nd query window!
-- Start the query line by line until the update commands and later go to first query and start to read the data and you will see the uncommitted data.
USE sql_store;
START TRANSACTION;
UPDATE customers
SET points = 20
WHERE customer_id = 1;
COMMIT; -- ROLLBACK									-- Here if we rollback then the first query will give the result as 20 and it is a concurrency problem!



-- ------------- // REPEATABLE READ Isolation Level // -----------------
-- 1. To replicate the issue, we have to use 2 different windows!
-- This is to run in first window!
USE sql_store;
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
SELECT points
FROM customers
WHERE customer_id = 1;

-- This is to run the 2nd query window!
-- Start the query, line by line until the update commands but not commit and later go to first query and start to read the data and you will see the not see uncommitted data.
USE sql_store;
START TRANSACTION;
UPDATE customers
SET points = 20
WHERE customer_id = 1;
COMMIT;	-- ROLLBACK								-- Here if we rollback then the first query will give the result as it was and it is not a concurrency problem!


-- Now here we have one more problem when updating 2 or 3 statements in transactions!
-- This is to run in first window!
USE sql_store;
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
START TRANSACTION;
SELECT points FROM customers WHERE customer_id = 1;
SELECT points FROM customers WHERE customer_id = 1;
COMMIT;

-- This is to run the 2nd query window!
-- Start the query, line by line until the update commands but not commit and later go to first query and start to read the data and you will see the not see uncommitted data.
USE sql_store;
START TRANSACTION;
UPDATE customers
SET points = 2000
WHERE customer_id = 1;
COMMIT;	-- ROLLBACK								-- Here if we rollback then the first query will give the result as it was and it is not a concurrency problem!



-- ------------- // REPEATABLE READ Isolation Level // -----------------
-- This is to run in first window!
USE sql_store;													-- Run this first!
SET TRANSACTION ISOLATION LEVEL REPEATABLE READ;				-- Then this line!
START TRANSACTION;												-- Then this line!
SELECT points FROM customers WHERE customer_id = 1;				-- Then this line and now go back to 2nd window and run the commands ony by one!
SELECT points FROM customers WHERE customer_id = 1;				-- Once completed with the 2nd query windows, then run this line and you will see updated value which we did in 2nd windows!
COMMIT;

-- This is to run the 2nd query window!
-- Start the query, line by line until the update commands but not commit and later go to first query and start to read the data and you will see the not see uncommitted data.
USE sql_store;
START TRANSACTION;
UPDATE customers
SET points = 800
WHERE customer_id = 1;
COMMIT;	-- ROLLBACK								-- Here if we rollback then the first query will give the result as it was and it is not a concurrency problem!



-- ------------- // SERIALIZABLE Isolation Level // -----------------
-- This is to run in first window!
USE sql_store;													-- Run this first!
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;				    -- Then this line!
START TRANSACTION;												-- Then this line!
SELECT * FROM customers WHERE state = 'VA';				-- Once completed with the 2nd query windows, then run this line and you will see updated value which we did in 2nd windows!
COMMIT;
 
-- This is to run the 2nd query window!
-- Start the query, line by line until the update commands but not commit and later go to first query and start to read the data and you will see the not see uncommitted data.
USE sql_store;													-- Run this first!
START TRANSACTION;												-- Run this second!
UPDATE customers												-- Run this third!
SET state = 'VA'												-- Now go back to first windows and try to run the command where you left, it will not update and wait's until you commit this 2nd query windows!
WHERE customer_id = 3;
COMMIT;	-- ROLLBACK	



-- -- ------------- // Dead Lock? // -----------------
-- 1. A dead lock happens when different transactions cannot complete, bcoz each transactions will hold a lock which other needs.
-- This is to run in first window session!
USE sql_store;
START TRANSACTION;
UPDATE customers SET state = 'VA' WHERE customer_id = 1;
UPDATE orders SET status = 1 WHERE order_id = 1;
COMMIT;

-- This is to run in second window session!
USE sql_store;
START TRANSACTION;
UPDATE orders SET status = 1 WHERE order_id = 1;					-- We have just changed the order of update!
UPDATE customers SET state = 'VA' WHERE customer_id = 1;
COMMIT;
