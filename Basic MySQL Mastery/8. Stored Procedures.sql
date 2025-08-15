-- ===============================//  Stored Procedures // ===================================== -

-- ------- // What is Stored Procedure? // ----------
-- 1. Suppose you want to develop application using code (java, c#, c++, .net, etc) then we should not integrate SQL query with any code because it will mess up things.
-- 2. Applications using C#, Net, Java required machine code to compile and when you do so, we have to do it all the time when ever there is change in application code and then recompile it.
-- 3. SP (STORE & ORGANIZE SQL Codes).
-- 4. SP (Faster Execution in most of the DBMS).
-- 5. Same as views it allows us to do data security. E.g., It allows us remove direct access to all the tables and allow operation like deleting, updating and inserting date and then we can decide which user can execute which stored procedure.
-- 6. We can also limit users on who can delete the data.
-- 7. Delimiter is required to pass SP as single statement and we can specify anything like ($$, //, &&, etc).
-- 8. Note: We no need to change SP delimiter is other DBMS like Microsoft SQL Server.



-- ------- // Create Stored Procedure // ----------
-- // Old Method // ---- (Use if you are not able to create with NEW Method)
USE sql_invoicing; 
DELIMITER $$ 						-- Delimiter is required to pass the SP as single statement!
CREATE PROCEDURE get_clients() 			-- Name & Passing the arguments will be specified in the ()!
BEGIN
	SELECT * FROM clients;				-- This is body of the SP and it should always end with semi colun even for single statement!							
END$$								-- End must be specified in the last!
DELIMITER ;

-- // New Method // ----
USE sql_invoicing; 
DELIMITER $$ 						-- Delimiter is required to pass the SP as single statement!
CREATE PROCEDURE get_clients() 			-- Name & Passing the arguments will be specified in the ()!
BEGIN
	SELECT * FROM clients;				-- This is body of the SP and it should always end with semi column even for single statement!							
END;

-- Call Stored Procedure.
CALL get_clients ();

-- Call SP in SQL Code/Query.
DELIMITER $$
CREATE PROCEDURE get_invoices_with_balance()
BEGIN
	SELECT *
	FROM invoices
	WHERE invoice_total - payment_total > 0;		-- We can also use VIEWS which we have done in our previous sessions!
END;

-- Call Stored Procedure.
CALL get_invoices_with_balance();



-- ------- // Create Stored Procedure Using MySQL Workbench // ----------
-- 1. Right-click on the Stored Procedure Folder from the left of the DB navigation menu.
-- 2. It will create eveythings for you, and we can directly pass the argument in the Procedure body and hit apply, it looks like below code.
CREATE DEFINER=`root`@`localhost` PROCEDURE `get_payments`()
BEGIN
	SELECT * FROM payments;
END;



-- ------- // Dropping Store Procedure (SP) // ----------
-- Deleting a SP is very simple, aslways use IF EXISTS as best practise.
DROP PROCEDURE get_payments;
-- if it is already deleted then sql will throw error, to avoid use, IF EXISTS.
DROP PROCEDURE IF EXISTS get_payments;



-- ------- // Store Procedure Parameters // ----------
-- 1. We will pass the parameter in the () braces as shown below. We will create new Procedure and pass the state character in it.
DROP PROCEDURE IF EXISTS get_clients_by_state;
DELIMITER $$
CREATE PROCEDURE get_clients_by_state
	(
		state CHAR(2)			-- VARCHAR or CHAR, since we know that our state column having only 2-char of length, so we gave CHAR(2)!
      )
BEGIN
	SELECT * FROM clients c
      WHERE c.state = state;			-- Here we are saying that match the clients table state with the state value which we passes in parameters!
END
;
-- Calling the SP Using parameter, we can't leave blank, it throw error that value can't be blank!
CALL get_clients_by_state ('CA');

-- OR (Excercise Work)
DROP PROCEDURE IF EXISTS get_invoices_by_client;
DELIMITER $$
CREATE PROCEDURE get_invoices_by_client
	(
		client_id INT					-- INT or CHAR, since we know that our client_id column having only whole numbers, so we gave INT!
      )
BEGIN
	SELECT * 
      FROM invoices i
      WHERE i.client_id = client_id;			-- Here we are saying that match the clients table client_id, with the client_id value which we passes in parameters!
END;



-- ------- // Store Procedure Parameters With Default Values // ----------
-- 1. We can specify default value in SP, most used by MSBI developers in reports.
-- 2. Suppose if we don't specify any value to the parameter then we have to say SP what value to use by default, as shown in below example.
-- Note: If we leave blank value in the parameter, then it will give error. So make sure to specify NULL to return default value.
DROP PROCEDURE IF EXISTS get_clients_by_state;
DELIMITER $$
CREATE PROCEDURE get_clients_by_state
	(
		state CHAR(2)				-- VARCHAR or CHAR, since we know that our state column having only 2-char of length, so we gave CHAR(2)!
      )
BEGIN
		IF state IS NULL THEN			-- We are saying if the state is null then, by default return the specified value in SET!
			SET state = 'CA';				-- We have to fix the state value if NULL is passed by user!
            END IF;
            
		SELECT * FROM clients c
		WHERE c.state = state;			-- Here we are saying that match the clients table state with the state value which we passes in parameters, if not use default!
END;

 -- Now when we call/run the SP which we created with default value and specify NULL then it will return us state with 'CA'.
 CALL sql_invoicing.get_clients_by_state(NULL);
 
 -- OR 1st Method (Suppose if we want to pass all the values from table, if NULL is passed by user)
DROP PROCEDURE IF EXISTS get_clients_by_state;
DELIMITER $$
CREATE PROCEDURE get_clients_by_state
	(
		state CHAR(2)				-- VARCHAR or CHAR, since we know that our state column having only 2-char of length, so we gave CHAR(2)!
      )
BEGIN
		IF state IS NULL THEN			-- We are saying if the state is null then, by default return the specified value in below line!
			SELECT * FROM clients;				-- We have to fix the all the state value if NULL is passed by user!
		ELSE
			SELECT * FROM clients c
			WHERE c.state = state;			-- Here we are saying that match the clients table state with the state value which we passes in parameters, if not use default (IF PART)!
            END IF;
            
END;

 -- Now when we call/run the SP which we created with default value and specify NULL then it will return all the state.
 CALL sql_invoicing.get_clients_by_state('CA'); OR  CALL sql_invoicing.get_clients_by_state(NULL);
 
  -- OR 2nd Method (Easy & Clean Way!)
DROP PROCEDURE IF EXISTS get_clients_by_state;
DELIMITER $$
CREATE PROCEDURE get_clients_by_state
	(
		state CHAR(2)				-- VARCHAR or CHAR, since we know that our state column having only 2-char of length, so we gave CHAR(2)!
      )
BEGIN
		SELECT * FROM clients c
		WHERE c.state = IFNULL(state, c.state);		-- Here we are saying that if first value is NULL then return c.state (all the state) if not return the state specified by user!
END;

 -- Now when we call/run the SP which we created with default value and specify NULL then it will return all the state.
 CALL sql_invoicing.get_clients_by_state('CA'); 
 -- (OR) --  
 CALL sql_invoicing.get_clients_by_state(NULL);
  
 -- OR (Excercise Work)
DROP PROCEDURE IF EXISTS get_payments;
DELIMITER $$
CREATE PROCEDURE get_payments
	(
		client_id INT,
            payment_method_id TINYINT
      )
BEGIN
	SELECT * 
      FROM payments p
      WHERE
		p.client_id = IFNULL(client_id, p.client_id) AND	              -- Here we are saying that if first value is NULL then return c.client_id (for all the clients) if not, return the client_id specified by user!
		p.payment_method = IFNULL(payment_method_id, p.payment_method);     -- Here we are saying that if first value is NULL then return p.payment_method_id (for all the clients) if not, return the payment_method specified by user!
END;
 
  -- Now when we call/run the SP which we created with default value and specify NULL then it will return all the client_id.
CALL sql_invoicing.get_payments(NULL, NULL);		-- Passing the arguments in parameter as NULL, will return everything!
CALL sql_invoicing.get_payments(1, NULL);
CALL sql_invoicing.get_payments(5, NULL);
CALL sql_invoicing.get_payments(5, 3);			-- The client_id 1 don't have any payment method with 3, so no values will be returned!
CALL sql_invoicing.get_payments(NULL, 2);




-- ------- // Store Procedure Parameters Validation Before Passing // ----------
-- 1. We can also use SP to update or delete records in a table, check the below example with proof.
-- 2. Now here we have problem when we pass negative value (-100), it will take the payments to negative value so we can always use 2nd method as well to avoid negative values.
-- Method 1 (Does take negative values)
DROP PROCEDURE IF EXISTS make_payments;
DELIMITER $$
CREATE PROCEDURE make_payments
	(
		invoice_id INT,
            payment_amount DECIMAL(9, 2),
            payment_date DATE
      )
BEGIN
	UPDATE invoices i
      SET
		i.payment_total = payment_amount,
            i.payment_date = payment_date
		WHERE 
			i.invoice_id = invoice_id;
END;
-- Now when we call/run the SP with the value to update the columns, then it looks like this below query.
CALL sql_invoicing.make_payments(2, 100, '2025-01-01');
-- Now when we check the invoices table with invoice_id 2, we will see the updated record.
SELECT * FROM invoices WHERE invoice_id = 2;
-- We have problem when we pass negative value (-100)
CALL sql_invoicing.make_payments(2, -100, '2025-01-01');
-- Now when we check the invoices table with invoice_id 2, we will see the updated record with negative value.
SELECT * FROM invoices WHERE invoice_id = 2;


-- Method 2 (Does not take negative values)
DROP PROCEDURE IF EXISTS make_payments;
DELIMITER $$
CREATE PROCEDURE make_payments
	(
		invoice_id INT,
            payment_amount DECIMAL(9, 2),
            payment_date DATE
      )
BEGIN
	IF payment_amount <= 0 THEN						-- We are passing any error/out of range check with default SQLSTATES codes, you can check on google we have list of them!
		SIGNAL SQLSTATE '22003'						-- "22003' is not any value/string, it is default error code which is already defined in SQL!
			SET MESSAGE_TEXT = 'Invalid Payment Amount';	-- It will throw the same error message, when ever we pass any negative values in the parameter arguments!
	END IF;
      
	UPDATE invoices i
      SET
		i.payment_total = payment_amount,
            i.payment_date = payment_date
		WHERE 
			i.invoice_id = invoice_id;
END;

-- We have problem when we pass negative value (-100)
CALL sql_invoicing.make_payments(2, -100, '2025-01-01');
-- When we pass negative values in arguments, it will throw Invalid Payments Amount.



-- ------- // Store Procedure Output Parameters // ----------
-- 1. Now we will how to return values to the calling program. Most of the time we should avoid using it, unless you have valid reason.
DROP PROCEDURE IF EXISTS get_unpaid_invoices_for_clients;
DELIMITER $$
CREATE PROCEDURE get_unpaid_invoices_for_clients
	(
		client_id INT,
            OUT invoices_count INT,						-- We just specified that input arguments with out as shown here!
            OUT invoices_total DECIMAL(9,2)
	)
BEGIN 
	SELECT COUNT(*), SUM(invoice_total)
      INTO invoices_count, invoices_total					-- Since we specified OUT in the passing arguments, we have to pass the values in INTO function as well!
      FROM invoices i
      WHERE i.client_id = client_id
		AND payment_total = 0;
END;
-- This will give us the total count of clients and there sum of invoices which is unpaid. See the below query when we pass argument.
CALL sql_invoicing.get_unpaid_invoices_for_clients(3);		-- Will return 2 invoices as count and sum of both will be there!
-- This will return the output in the below mentioned ways!
/* 
set @invoices_count = 0;
set @invoices_total = 0;
call sql_invoicing.get_unpaid_invoices_for_clients(3, @invoices_count, @invoices_total);
select @invoices_count, @invoices_total; */




-- ------- // Store Procedure Variables // ----------
-- 1. SET @invoices_count = 0 is how we specify varaiables in SP or SQL Query or Functions.
-- 2. It is User or Session varaiable (It clear out the varaiables, once the users exit the sessions).
-- 3. We have Local Varaiables as well and this are the varaiables we specify in SP and Functions. As soons as the SP execution finish, this will free up and don't wait for user session!
-- 4. The below will give you idea, how to declare and use variables.
DROP PROCEDURE IF EXISTS  get_risk_factor;
DELIMITER $$
CREATE PROCEDURE get_risk_factor()
BEGIN
	-- Declaring varaiables
	DECLARE risk_factor DECIMAL(9, 2) DEFAULT 0;			-- If we don't specify default value then it is NULL!
      DECLARE invoices_total DECIMAL(9, 2);
      DECLARE invoices_count INT;
      
      SELECT COUNT(*), SUM(invoice_total)
      INTO invoices_count, invoices_total					-- Calling varaiables and storing the information!
      FROM invoices;
      
      SET risk_factor = invoices_total / invoices_count * 5;
      -- risk_factor = invoices_total / invoices_count * 5! (look above on how we implemented this using varaiables)
      
      SELECT risk_factor;							-- Finally give the output for risk factor!
END;
-- Executiing the varaiables and you will see the risk factor!
call sql_invoicing.get_risk_factor();




-- ------- // Functions // ----------
-- 1. Creating your own functions and functions creation is same as SP but can only return single values. Unlike SP, functions cannot return result sets with multiple rows and columns (LIke how we saw in SP Variables).
DELIMITER $$
CREATE FUNCTION get_risk_factor_using_functions
	(
		client_id INT
      )
RETURNS INTEGER				-- This is the main difference b/w SP and Functions and this specify type to value to return like INT, TINYINT, VARCHAR etc!
-- DETERMINISTIC				      -- We need to set attributes of the functions, every mysql function must have only one attributes! 
READS SQL DATA				-- We will be having some select statement to read some data!
-- MODIFIES SQL DATA				-- We have insert, delete or modify data in a functions!

BEGIN
		-- Declaring varaiables
	DECLARE risk_factor DECIMAL(9, 2) DEFAULT 0;			-- If we don't specify default value then it is NULL!
      DECLARE invoices_total DECIMAL(9, 2);
      DECLARE invoices_count INT;
      
      SELECT COUNT(*), SUM(invoice_total)
      INTO invoices_count, invoices_total					-- Calling varaiables and storing the information!
      FROM invoices I
      WHERE i.client_id - client_id;
      
      SET risk_factor = invoices_total / invoices_count * 5;
      -- risk_factor = invoices_total / invoices_count * 5! (look above on how we implemented this using varaiables)
	RETURN risk_factor;
END;








