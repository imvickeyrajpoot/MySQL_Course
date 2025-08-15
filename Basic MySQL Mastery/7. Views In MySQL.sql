-- ======================// Views //=====================

-- ----------// Creating Views // --------
-- 1. Some times when we use multiple joins and sub queries it will get some complexity, so we create views. Note: Views don't store data, it is just reference to the main table.
-- 2. The views will create query and save it for later use, when ever it is required. It can be called multiple times in any query.
USE sql_invoicing;
CREATE VIEW Sales_By_Clients AS        -- It created VIEW with name Sales_By_Client and we can call this as many times we want!
SELECT 
    c.client_id,
    c.name,
    SUM(invoice_total) AS Total_Sales
FROM clients c
JOIN invoices i USING(client_id)
GROUP BY client_id, name;

-- Call the View using normal SELECT command/as per request.
SELECT * FROM Sales_By_Clients;

-- OR (We can also call in filter and many other clause as well.)
SELECT * 
FROM Sales_By_Clients
WHERE total_sales >=200;

-- OR (We can JOIN this with tables to get results example with clients table.)
SELECT * 
FROM Sales_By_Clients
JOIN clients USING(client_id);

-- OR (Want to see the balance total for each clients so we will create one view for Balance.)
CREATE VIEW Client_Balance AS
SELECT 
    c.client_id,
    c.name,
    SUM(invoice_total - payment_total) AS Balance
FROM clients c
JOIN invoices i USING(client_id)
GROUP BY client_id, name;

-- Lets view the Balance of our clients using the VIEW which we created above.
SELECT * FROM Client_Balance;





-- ---------- // Altering or Dropping Views //----------------
-- 1. We can drop view if you don't like it and there is one more way is to use REPLACE keyword to cmake the chanegs.
-- 2. The best way to save views is to save them under some file source to share or make use of it later.
-- Drop the Views
USE sql_invoicing;
DROP VIEW Sales_By_Clients;

-- Replace the changes and create new view(most used one)
USE sql_invoicing;
CREATE OR REPLACE VIEW Sales_By_Clients AS        -- It created VIEW with name Sales_By_Client and we can call this as many times we want!
SELECT 
    c.client_id,
    c.name,
    SUM(invoice_total) AS Total_Sales
FROM clients c
JOIN invoices i USING(client_id)
GROUP BY client_id, name;





-- ------------// Updatable Views //----------------
-- 1. We can also use viwes in Select, Insert, Update & Delete statements but there are certain conditions which follows below.
-- 2. If we look at invoices table we have invoice total and payment total so we will create new VIEW to get the Balance Total and then update the records
-- //Conditions:
-- 1. It should not have any DISTINCT Keywords.
-- 2. It should not have Aggregate functions (MIN, MAX, SUM & More).
-- 3. GROUP BY /HAVING Clause.
-- 4. UNION
-- If all this above conditons satisfy then we can use VIEW to update records and tables.

-- Invoices table before changes.
USE sql_invoicing;
SELECT * FROM invoices;

-- Now we will create view for Balance Total.
CREATE OR REPLACE VIEW invoices_balance AS
SELECT 
    invoice_id,
    number,
    client_id,
    invoice_total,
    payment_total,
    invoice_total - payment_total AS Balance,      -- Creating Balance in this View!
    invoice_date,
    due_date,
    payment_date
FROM invoices
WHERE (invoice_total - payment_total) > 0;

SELECT * FROM invoices_balance;

-- Now we will use the above VIEW to update data in our invoices table.
-- Lets delete the data from invoices_balance VIEW.
DELETE FROM invoices_balance
WHERE invoice_id = 1;

-- Now we will update the table to push due_date 2 days after.
UPDATE invoices_balance
SET due_date = DATE_ADD(due_date, INTERVAL 2 DAY)
WHERE invoice_id = 2;

-- If we see the result you can see the updated records.
SELECT * FROM invoices_balance;





-- ---------// THE WITH OPTION CHECK Clause //--------------------
-- 1. Now what happens some times is when we update our VIEW invoices balance table and make the payment_total same as invoice_total it disappear the the column, instead showing as '0'. So to prevent this we will use different methodology.
-- Updated the view for payment total same as invoice total.
UPDATE invoices_balance
SET payment_total = invoice_total
WHERE invoice_id = 2;
-- Lets see the updated table now. 
SELECT * FROM invoices_balance; -- Note: The data/coulm will be deleted!

-- So when ever we create VIEW and upadte to prevent this kind of common issue, we should use WITH OPTION CHECK.
-- Now we will create new view for Balance Total.
CREATE OR REPLACE VIEW invoices_balance AS
SELECT 
    invoice_id,
    number,
    client_id,
    invoice_total,
    payment_total,
    invoice_total - payment_total AS Balance,      -- Creating Balance in this View!
    invoice_date,
    due_date,
    payment_date
FROM invoices
WHERE (invoice_total - payment_total) > 0
WITH CHECK OPTION;

-- Now when we update the VIEW table it will not happens and will give error.
UPDATE invoices_balance
SET payment_total = invoice_total
WHERE invoice_id = 3; 
-- This prevent that data, which will no longer be availiable, when we update record which is not accepted by VIEWS.




-- -----------// Other Benefits of Views //---------------
-- 1. It can reduce the impact of chanegs to the database design.
-- 2. Simplify queries.
-- 3. Restrict access to the data. All these above option is usefull but it will meass things up, so make sure to be aware before using it.