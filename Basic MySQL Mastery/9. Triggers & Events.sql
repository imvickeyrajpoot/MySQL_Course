-- ==========================//Triggers & Events // ================================
-- Most of the time we use events to automate DB maintainance task and cleaning tables or records which are piled uped.

-- ------------- // Triggers? // -----------------
-- 1. Is a block of sql code that automatically gets executed before or after an insert, update or delete statement.
-- 2. In this below example if you see IT SAYS, whenever there is update in the payments table with respect to payments, add that payments details to invoices!
-- 3. Note: Never update the same table with the triggers, it will go in infinite loop.
USE sql_invoicing;
DELIMITER $$
CREATE TRIGGER payments_after_insert		-- We should include that trigger name in a way that it should be easily understood, payments is that table, after is the trigger & insert is to do once the trigger occurs!
		AFTER INSERT ON payments			-- We can use BEFORE/AFTER & INSERT/DELETE/UPADTE statement on payments table!
        FOR EACH ROW						 
BEGIN										-- We can use any query/call SP!
	UPDATE invoices 
    SET payment_total = payment_total + NEW.amount		-- Here we are saying, update invoices table with existing value and add the new payment done and update the table!
    WHERE invoice_id = NEW.invoice_id;					-- It should do for all the invoice id and later update the invoice id with the added result set!
END;
-- Now we will update the tables to check the trigger!
INSERT INTO payments
VALUES (DEFAULT, 5, 3, '2025-02-02', 20, 1);
-- Now when you look at the invoices table, you will see the invoice total will change and as you can see from the above query that we made changes in the payments table!
SELECT * FROM sql_invoicing.invoices;

-- Excersie (Work)!
-- QA? Create a trigger that gets fired when we delete a payments! (REDUCE THE TOTAL PAYMENT AMOUNT)
DELIMITER $$
DROP TRIGGER IF EXISTS payments_after_delete;			-- Check dropping of Triggers!
CREATE TRIGGER payments_after_delete
	AFTER DELETE ON payments
    FOR EACH ROW
BEGIN
	UPDATE invoices  
    SET payment_total = payment_total - OLD.amount		-- Old specify to get the old value before the update happened on the table!
    WHERE invoice_id = OLD.invoice_id;
END; 
-- Lets delete the payment details and check that we will get our old value or not!
DELETE FROM payments WHERE payment_id = 9;
-- Now we will check the result and you will see the updated table!
SELECT * FROM sql_invoicing.invoices;



-- ------------- // Viewing Triggers // ----------------
-- 1. We don't see any option to view triggers, but there is certains ways to do that, which follow below.
-- If you directly put SHOW, then it will show all the triggers associated DB selected! 
USE sql_invoicing;
SHOW TRIGGERS
-- You can also use match case to get specific database/table triggers!
SHOW TRIGGERS LIKE 'payments%';			-- We can use LIKE operators to look into specific tables!



-- ------------- // Dropping Triggers // -----------------
-- 1. Dropping is very easy and sample, it is similar to SP
DROP TRIGGER IF EXISTS payments_after_insert;		-- As a best practise we have to use this when we create a Triggers;



-- ------------- // Using Triggers for Auditing // -----------------
-- 1. We can also use trigger, to check logging changes for data auditing, eg.; When some one delete/update/insert a record, we can log that and check later who did it.
-- Let us create table and check how it works! (Download the script from the resource pool)
USE sql_invoicing;
CREATE TABLE payments_audit
(
	client_id		INT				NOT NULL,
    date 			DATE			NOT NULL,
    amount 			DECIMAL(9, 2)	NOT NULL,
    action_type		VARCHAR(50)		NOT NULL,
    action_date 	DATETIME 		NOT NULL
);
-- Example 1
-- Now we have created table, we will get the same example of creating triggers and will add one more entry to have audit of the updated table!
USE sql_invoicing;
DELIMITER $$
DROP TRIGGER IF EXISTS payments_after_insert;
CREATE TRIGGER payments_after_insert		-- We should include that trigger name in a way that it should be easily understood, payments is that table, after is the trigger & insert is to do once the trigger occurs!
		AFTER INSERT ON payments			-- We can use BEFORE/AFTER & INSERT/DELETE/UPADTE statement on payments table!
        FOR EACH ROW						 
BEGIN										-- We can use any query/call SP!
	UPDATE invoices 
    SET payment_total = payment_total + NEW.amount		-- Here we are saying, update invoices table with existing value and add the new payment done and update the table!
    WHERE invoice_id = NEW.invoice_id;					-- It should do for all the invoice id and later update the invoice id with the added result set!
    
    INSERT INTO payments_audit 
    VALUES (NEW.client_id, NEW.date, NEW.amount, 'Insert', NOW());		-- This parameter is coming from the table which we have newly created!
END;
-- Now we will update the tables to check the trigger!
INSERT INTO payments
VALUES (DEFAULT, 5, 3, '2024-02-02', 15, 1);
-- Now when you look at the invoices table, you will see the invoice total will change and as you can see from the above query that we made changes in the payments table!
SELECT * FROM payments_audit;

-- Example 2
-- Now we have created table, we will get the same example of creating triggers and this time we will the entry to have audit of deleted data/table!
DELIMITER $$
DROP TRIGGER IF EXISTS payments_after_delete;			-- Check dropping of Triggers!
CREATE TRIGGER payments_after_delete
	AFTER DELETE ON payments
    FOR EACH ROW
BEGIN
	UPDATE invoices  
    SET payment_total = payment_total - OLD.amount		-- Old specify to get the old value before the update happened on the table!
    WHERE invoice_id = OLD.invoice_id;
    
    INSERT INTO payments_audit 
    VALUES (OLD.client_id, OLD.date, OLD.amount, 'Delete', NOW());		-- This parameter is coming from the table which we have newly created and record the delete event!
END; 
-- Lets delete the payment details and check that we will get our old value or not!
DELETE FROM payments WHERE payment_id = 10;
-- Now we will check the result and you will see the updated table!
SELECT * FROM payments_audit;



-- ------------- // Events // -----------------
-- 1. An event is block of sql code that get executed as per the schedule. (Every day, Week Day, Monthly basis etc)
-- 2. In this type of events we will do maintainance, copying temp data and also clearing some temp data, and alot more to do with. 
SHOW VARIABLES;				-- This will give all the system variables in MySQL, now we are looking for event scheduler so there is other way to search this!
SHOW VARIABLES LIKE 'event%';		-- This will give you for what you are looking for, once you see and found that it is not turn on, then do it by using below command!
SET GLOBAL event_scheduler = ON;		-- By default it is turned ON, but some OG will turn off ti limit the system resource!

-- Creating a event!
DELIMITER $$
DROP EVENT IF EXISTS yearly_delete_stale_audit_rows;
CREATE EVENT yearly_delete_stale_audit_rows		-- Best way to remember!
ON SCHEDULE										-- We are scheduling so we have to mention ON SCHEDULE!
	-- AT '2025-02-02'							-- At is used, if you want to run it only once!
    -- EVERY 1 HOUR or EVERY 2 DAY or EVERY 1 YEAR			-- We should specify how we want to schedule!
    EVERY 1 YEAR STARTS '2025-02-03' ENDS '2029-02-03'		-- We can specify time and end date & time to stop the event schedular!
DO BEGIN
	DELETE FROM payments_audit
    WHERE action_date < NOW() - INTERVAL 1 YEAR;			-- We are modifying the table from to delete all the record from audit table which meets this condition!
END;

-- Viewing events!
SHOW EVENTS;
SHOW EVENTS LIKE 'yearly%';					-- You can pass LIKE operator to check for specific event!

-- Drop/Delete events!
DROP EVENT IF EXISTS yearly_delete_stale_audit_rows;

-- Alerting events!
-- It is similar to creating new event, just one command difference which is ALTER sql command!
DELIMITER $$
DROP EVENT IF EXISTS yearly_delete_stale_audit_rows;
ALTER EVENT yearly_delete_stale_audit_rows		-- Best way to remember is specifying what you will do!
ON SCHEDULE										-- We are scheduling so we have to mention ON SCHEDULE!
	-- AT '2025-02-02'							-- At is used, if you want to run it only once!
    -- EVERY 1 HOUR or EVERY 2 DAY or EVERY 1 YEAR			-- We should specify how we want to schedule!
    EVERY 2 DAYS STARTS '2025-03-03' ENDS '2029-03-03'		-- We can specify time and end date & time to stop the event schedular!
DO BEGIN
	DELETE FROM payments_audit
    WHERE action_date < NOW() - INTERVAL 2 YEAR;			-- We are modifying the table from to delete all the record from audit table which meets this condition!
END;

-- We can also enable/disble the events if required with ALTER sql command in EVENTS!
ALTER EVENT yearly_delete_stale_audit_rows DISABLE;		-- Disable the event!
ALTER EVENT yearly_delete_stale_audit_rows ENABLE;		-- Enable the event!
