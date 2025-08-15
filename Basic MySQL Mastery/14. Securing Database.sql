-- =====================// Securing Databases //======================
-- Given access and permissions to users and also creation.alter


-- ---------// Create New User //---------------------
CREATE USER john@127.0.0.1 ;		-- It can connect from the same machine but not different apart from SQL is installed!
CREATE USER john@localhost; 		-- It can connect from the same machine but not different apart from SQL is installed!
CREATE USER john@ktt.in;			-- User can connect from any domain joined machine which should be part of ktt.in!
CREATE USER john@'%.ktt.in';		-- User can connect from any joined & child domain machine which should be part of ktt.in!
CREATE USER john;					-- User can connect from any where!

CREATE USER john IDENTIFIED BY 'Password123#';



-- ---------// View User //------------------
SELECT * FROM mysql.user;			-- Give list of users with hosts details!




-- ---------// Drop User //------------------
-- Create user first!
CREATE USER john@kingfishertechtips.local IDENTIFIED BY 'Password123#';
-- Drop user now!
DROP USER john@kingfishertechtips.local;




-- ---------// Set/Reset Password //------------------
SET PASSWORD FOR john = 'All23241!';			-- This is for particular user!
SET PASSWORD = 'All23241!';						-- This is will change fro currently logged in user!




-- ---------// Granting Privilages //------------------
-- EX 1: We want to allow some permissions for web/desktop application.
CREATE USER just_app IDENTIFIED BY "PASS316!@";

GRANT SELECT, INSERT, UPDATE, DELETE, EXECUTE
ON sql_store.*										-- Put table name after '.' to give access to particular table! (*) means all the table!
TO just_app;


-- EX 2: Admins (Full or Entire MySQL or Particular Database.
CREATE USER SQL_Store_Admin IDENTIFIED BY 'pASS231@';
GRANT ALL
ON sql_store.*										-- Put table name after '.' to give access to particular table! (*) means all the table!
TO  SQL_Store_Admin;

-- Full permissions with no restrictions on MySQL!
CREATE USER Full_Admin IDENTIFIED BY 'pASS231@';
GRANT ALL
ON *.*										-- Put '.' and '.' to give access for MySQL with no restrictions!
TO Full_Admin;




-- ---------// View Privilages //------------------
SHOW GRANTS FOR vickey;						-- Permissions for user vickey!
SHOW GRANTS;								-- Permissions fro current logged in user!




-- ---------// Revoking Privilages //------------------
-- Lets give access to create view for just_app!
GRANT CREATE VIEW
ON sql_store.*
TO just_app;

-- Lets revoke the access which we granted to create views!
REVOKE CREATE VIEW
ON sql_store.*
FROM just_app;

