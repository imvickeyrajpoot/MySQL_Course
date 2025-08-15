-- =====================// Designing Databases //======================
-- In this article we will see how to design and develop a database from scratch. Also we will see some methodolofies in this on what and how to follow.
-- We will see how to design Customer with Order, Products, Invoices table which will give more idea about the issue.


-- -----------// Data Modelling //----------------
-- It the process where we will decide the requirements for data we want to store and it includes 4 steps:
-- 1) Understand the requirements: Understand the requirement from stake holders, admins and also users about what they want and how they want ot use it.
-- 2) Build a Conceptual Model: It is like a visual representation of the model to check with admins and stake holders to confirm that is the requirements.
-- 3) Build a Logical Model: It is support to conceptual model where we just build table structure without any relation so that we can confirm this is the table model we are looking for and if any changes required.
-- 4) Build a Physical Model: It is the main step in order to support the Logical Model by defining data types, relation, default values, null values, SP, views, triggers, ..... and so on.


-- -----------// Conceptual Model //---------------- 
-- Consider we are going to use our SQL in a website to upload videos for student so we have to design database accordingly.
-- Represents the entities and their relationships like we can use ER (Entity Relationship) and UML. Both are similar but we will use mostly ER Diagram and we will see going forwards.
-- We can use Microsoft Visio, draw.io, lucidcharts and more similar to this.
-- So we will have Student attributes, for more check MySQL Eraser_Flow for ER-Diagram.


-- -----------// Logical Model //----------------
-- Check Erase_io for more details


-- -----------// Physical Model //----------------
-- We have to create new physical model, to do in MySQL Workbench click on File >> New Model.
-- By default the mydb model will be present and if you want you can change it.
-- At the top you can see new EE Diagram, double-click on that to get to create the physical model.


-- -----------// Primary Keys //----------------
-- It uniqly identifies data in a table.


-- -----------// Foreign Keys & Composite Key. //----------------
-- It is refered from the parent primary key column.
-- When we specify two different table primary key reffering the child table then we can set those 2 primary key as primary key for the child table and this is called composite key.


-- -----------// Foreign Keys Constraints //----------------
-- When we use Foreign Keys in child table and suppose if you delete some data in the main table so what this foreign key table data should do.
-- We can set this values to CASCADE, so whenever there is update in primary table with respect to primary key, it should automatically deleted.


-- -----------// Normalization //----------------
-- Is process of reviewing the design and ensuring that it follows a few pre-defined roles which prevent us from data duplication.
-- We have 7 of them and each rules assums that you ahve applied the previous rules.
-- 99% of the application we have to apply only this 3 NF and we really no need to worry about the other NF.


-- ----------// 1 NF // -----------------
-- Each cell in a row should have Single value and we cannot have repeated columns.


-- ----------// Create & Dropping Database // -----------------
-- It is very simple and easy to do.
-- Creating database.
CREATE DATABASE sql_store2;
CREATE DATABASE IF NOT EXISTS sql_store2;

-- Dropping database.
DROP DATABASE sql_store2;
DROP DATABASE IF EXISTS sql_store2;



-- ----------// Creating Table // -----------------
-- We will use most of the coulmns and primary and other MySQL functions to design our database.
-- Primary key with auto increment.
-- Not null so that we don't have any null values.
-- Default to have one constant value in we don't specify anything, Note: If you just put DEFAULT then it will take as NULL and points can't be null.
-- UNIQUE to have distinct email address with no duplication.
CREATE DATABASE IF NOT EXISTS sql_store2;
USE sql_store2;
DROP TABLE IF EXISTS customers;					-- First approach if you already have table name!
CREATE TABLE IF NOT EXISTS customers							-- Second approach if you already have table name!
(
	customer_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    points INT NOT NULL DEFAULT 0,
    email VARCHAR(255) NOT NULL UNIQUE
);



-- ----------// Alter/Modify Table // -----------------
-- We fogot to add the last name for customers so we will alter tghe table now.
-- I have specified AFTER first_name so that the column should be alligned next to first_name, if you don't specify then it will put at last.
-- Column is optinal but you can 
ALTER TABLE customers
	ADD last_name VARCHAR(50) NOT NULL AFTER first_name,
    ADD city	  VARCHAR(50) NOT NULL,							-- Adding new column!
    MODIFY COLUMN first_name VARCHAR(55) DEFAULT '',			-- Modifying existing column with default value present in it!
    DROP points;												-- Droping/deleting column to modify the table!
    
    
    
 
-- ----------// Creating Relationships In Table // -----------------
-- It is simple if you have seen the physical model ER design.
-- Each term is discussed over there why and how this relationships works.
CREATE DATABASE IF NOT EXISTS sql_store2;
USE sql_store2;
DROP TABLE IF EXISTS orders;
CREATE TABLE orders
(
	order_id 	INT PRIMARY KEY,
    customer_id INT NOT NULL,
    FOREIGN KEY fk_orders_customers (customer_id)		-- We are saying to create relation from customers table which we created in the above query!
		REFERENCES customers (customer_id)
        ON UPDATE CASCADE
        ON DELETE NO ACTION
);




-- ----------// Altering Primary and Foreign Key Constraints // -----------------
-- Now suppose we forgot to add the Primary or Foreign key so how to add it again for existing tables.
ALTER TABLE orders
	ADD PRIMARY KEY (order_id),							-- We can add primary key if you have not specified earlier!
    DROP PRIMARY KEY,									-- We can drop primary key without specifying the column name!

	DROP FOREIGN KEY fk_orders_customers,				-- In order to alter the relationships we have to delete the existing one and create new one with changes required!
    ADD FOREIGN KEY fk_orders_customers (customer_id)
		REFERENCES customers (customer_id)
        ON UPDATE CASCADE
        ON DELETE NO ACTION;




-- ----------// Character Sets and Collation // -----------------
-- Character Sets: When we store any character like 'abc' in MySQL, to its numeric representation and we have various of them.
-- By default MySQL use UTF-8 Unicode which support all the languages, if want to see the list run this command.
SHOW  CHARSET;

-- Collation will give you how the data will be treated in MySQL.
-- The collation for UTF-8 Unicode is "utf8_general_ci" means it is case insensitive means if you specify 'M' or 'm' it treats same.
-- The have 'maxlen' as well, which means it take 3 bytes to store each character.
-- Most of the time we should not worry about this, if you want to increase DB performance then it might be helpfull.
-- Suppose if we use data types as CHAR(10) then MySQL will reserve (10*3 = 30 bytes) of space no matter you store it ot not.
-- Also if we have million record in the table then MySQL will consume (30 bytes*10,00000M(1M) = 30M).


-- Lets see how can we change character set from visual (ER Model) or by using SQL codes.
-- There are two ways (while creating db or altering it).
CREATE DATABASE db_name 
	CHARACTER SET latin1;
    
ALTER DATABASE db_name 
	CHARACTER SET latin1;
    
-- We can also do it for indivisual tables like below while creating or altering the table.
CREATE TABLE table_one
(					
		-- All the columns and data types specified here!
)
 CHARACTER SET latin1;
 
 ALTER TABLE table_one
 CHARACTER SET latin1;
 
-- We can also do it for indivisual column in table while creating or altering it.
CREATE TABLE IF NOT EXISTS customers							
(
	customer_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) CHARACTER SET latin1 NOT NULL,			-- We have specified for a particular column!
    points INT NOT NULL DEFAULT 0,
    email VARCHAR(255) NOT NULL UNIQUE
);




-- ----------// Storage Engines // -----------------
-- This storage determines how the data is stored and what are the features of it. 
-- All lists of storage engine will be shown by running this below command.
SHOW ENGINES;

-- Most of the time we use only 2 of them are (MyISAM & InnoDB).
-- InnoDB is most popular and it supports all the features like ACID properties which we saw already.

-- We set this storage level at table level, lets see how it works (ER schema and using SQL as well).
ALTER TABLE customer
ENGINE = InnoDB;

