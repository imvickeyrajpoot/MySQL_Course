-- ########## // Setting Up MS SQL Server Environment // ##########
-- =======// RUN THIS BELOW SCRIPT TO GET STARTED WITH OUR COURSE //

-- Drop and create the sql_invoicing database
IF DB_ID('sql_invoicing') IS NOT NULL
    DROP DATABASE sql_invoicing;
GO

CREATE DATABASE sql_invoicing;
GO

USE sql_invoicing;
GO

-- Create payment_methods table
CREATE TABLE payment_methods (
    payment_method_id SMALLINT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    name VARCHAR(50) NOT NULL
);

INSERT INTO payment_methods (name) VALUES ('Credit Card');
INSERT INTO payment_methods (name) VALUES ('Cash');
INSERT INTO payment_methods (name) VALUES ('PayPal');
INSERT INTO payment_methods (name) VALUES ('Wire Transfer');

-- Create clients table
CREATE TABLE clients (
    client_id INT NOT NULL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    address VARCHAR(50) NOT NULL,
    city VARCHAR(50) NOT NULL,
    state CHAR(2) NOT NULL,
    phone VARCHAR(50) NULL
);

INSERT INTO clients (client_id, name, address, city, state, phone) VALUES (1,'Vinte','3 Nevada Parkway','Syracuse','NY','315-252-7305');
INSERT INTO clients (client_id, name, address, city, state, phone) VALUES (2,'Myworks','34267 Glendale Parkway','Huntington','WV','304-659-1170');
INSERT INTO clients (client_id, name, address, city, state, phone) VALUES (3,'Yadel','096 Pawling Parkway','San Francisco','CA','415-144-6037');
INSERT INTO clients (client_id, name, address, city, state, phone) VALUES (4,'Kwideo','81674 Westerfield Circle','Waco','TX','254-750-0784');
INSERT INTO clients (client_id, name, address, city, state, phone) VALUES (5,'Topiclounge','0863 Farmco Road','Portland','OR','971-888-9129');

-- Create invoices table
CREATE TABLE invoices (
    invoice_id INT NOT NULL PRIMARY KEY,
    number VARCHAR(50) NOT NULL,
    client_id INT NOT NULL,
    invoice_total DECIMAL(9,2) NOT NULL,
    payment_total DECIMAL(9,2) NOT NULL DEFAULT 0.00,
    invoice_date DATE NOT NULL,
    due_date DATE NOT NULL,
    payment_date DATE NULL,
    CONSTRAINT FK_client_id FOREIGN KEY (client_id) REFERENCES clients (client_id) ON DELETE NO ACTION ON UPDATE CASCADE
);

INSERT INTO invoices (invoice_id, number, client_id, invoice_total, payment_total, invoice_date, due_date, payment_date) VALUES (1,'91-953-3396',2,101.79,0.00,'2019-03-09','2019-03-29',NULL);
INSERT INTO invoices (invoice_id, number, client_id, invoice_total, payment_total, invoice_date, due_date, payment_date) VALUES (2,'03-898-6735',5,175.32,8.18,'2019-06-11','2019-07-01','2019-02-12');
INSERT INTO invoices (invoice_id, number, client_id, invoice_total, payment_total, invoice_date, due_date, payment_date) VALUES (3,'20-228-0335',5,147.99,0.00,'2019-07-31','2019-08-20',NULL);
INSERT INTO invoices (invoice_id, number, client_id, invoice_total, payment_total, invoice_date, due_date, payment_date) VALUES (4,'56-934-0748',3,152.21,0.00,'2019-03-08','2019-03-28',NULL);
INSERT INTO invoices (invoice_id, number, client_id, invoice_total, payment_total, invoice_date, due_date, payment_date) VALUES (5,'87-052-3121',5,169.36,0.00,'2019-07-18','2019-08-07',NULL);
INSERT INTO invoices (invoice_id, number, client_id, invoice_total, payment_total, invoice_date, due_date, payment_date) VALUES (6,'75-587-6626',1,157.78,74.55,'2019-01-29','2019-02-18','2019-01-03');
INSERT INTO invoices (invoice_id, number, client_id, invoice_total, payment_total, invoice_date, due_date, payment_date) VALUES (7,'68-093-9863',3,133.87,0.00,'2019-09-04','2019-09-24',NULL);
INSERT INTO invoices (invoice_id, number, client_id, invoice_total, payment_total, invoice_date, due_date, payment_date) VALUES (8,'78-145-1093',1,189.12,0.00,'2019-05-20','2019-06-09',NULL);
INSERT INTO invoices (invoice_id, number, client_id, invoice_total, payment_total, invoice_date, due_date, payment_date) VALUES (9,'77-593-0081',5,172.17,0.00,'2019-07-09','2019-07-29',NULL);
INSERT INTO invoices (invoice_id, number, client_id, invoice_total, payment_total, invoice_date, due_date, payment_date) VALUES (10,'48-266-1517',1,159.50,0.00,'2019-06-30','2019-07-20',NULL);
INSERT INTO invoices (invoice_id, number, client_id, invoice_total, payment_total, invoice_date, due_date, payment_date) VALUES (11,'20-848-0181',3,126.15,0.03,'2019-01-07','2019-01-27','2019-01-11');
INSERT INTO invoices (invoice_id, number, client_id, invoice_total, payment_total, invoice_date, due_date, payment_date) VALUES (13,'41-666-1035',5,135.01,87.44,'2019-06-25','2019-07-15','2019-01-26');
INSERT INTO invoices (invoice_id, number, client_id, invoice_total, payment_total, invoice_date, due_date, payment_date) VALUES (15,'55-105-9605',3,167.29,80.31,'2019-11-25','2019-12-15','2019-01-15');
INSERT INTO invoices (invoice_id, number, client_id, invoice_total, payment_total, invoice_date, due_date, payment_date) VALUES (16,'10-451-8824',1,162.02,0.00,'2019-03-30','2019-04-19',NULL);
INSERT INTO invoices (invoice_id, number, client_id, invoice_total, payment_total, invoice_date, due_date, payment_date) VALUES (17,'33-615-4694',3,126.38,68.10,'2019-07-30','2019-08-19','2019-01-15');
INSERT INTO invoices (invoice_id, number, client_id, invoice_total, payment_total, invoice_date, due_date, payment_date) VALUES (18,'52-269-9803',5,180.17,42.77,'2019-05-23','2019-06-12','2019-01-08');
INSERT INTO invoices (invoice_id, number, client_id, invoice_total, payment_total, invoice_date, due_date, payment_date) VALUES (19,'83-559-4105',1,134.47,0.00,'2019-11-23','2019-12-13',NULL);

-- Create payments table
CREATE TABLE payments (
    payment_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    client_id INT NOT NULL,
    invoice_id INT NOT NULL,
    date DATE NOT NULL,
    amount DECIMAL(9,2) NOT NULL,
    payment_method SMALLINT NOT NULL,
    CONSTRAINT fk_payment_client FOREIGN KEY (client_id) REFERENCES clients (client_id) ON UPDATE CASCADE,
    CONSTRAINT fk_payment_invoice FOREIGN KEY (invoice_id) REFERENCES invoices (invoice_id), -- Removed ON UPDATE CASCADE
    CONSTRAINT fk_payment_payment_method FOREIGN KEY (payment_method) REFERENCES payment_methods (payment_method_id)
);

INSERT INTO payments (client_id, invoice_id, date, amount, payment_method) VALUES (5,2,'2019-02-12',8.18,1);
INSERT INTO payments (client_id, invoice_id, date, amount, payment_method) VALUES (1,6,'2019-01-03',74.55,1);
INSERT INTO payments (client_id, invoice_id, date, amount, payment_method) VALUES (3,11,'2019-01-11',0.03,1);
INSERT INTO payments (client_id, invoice_id, date, amount, payment_method) VALUES (5,13,'2019-01-26',87.44,1);
INSERT INTO payments (client_id, invoice_id, date, amount, payment_method) VALUES (3,15,'2019-01-15',80.31,1);
INSERT INTO payments (client_id, invoice_id, date, amount, payment_method) VALUES (3,17,'2019-01-15',68.10,1);
INSERT INTO payments (client_id, invoice_id, date, amount, payment_method) VALUES (5,18,'2019-01-08',32.77,1);
INSERT INTO payments (client_id, invoice_id, date, amount, payment_method) VALUES (5,18,'2019-01-08',10.00,2);

-- Drop and create the sql_store database
IF DB_ID('sql_store') IS NOT NULL
    DROP DATABASE sql_store;
GO

CREATE DATABASE sql_store;
GO

USE sql_store;
GO

-- Create products table
CREATE TABLE products (
    product_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    quantity_in_stock INT NOT NULL,
    unit_price DECIMAL(4,2) NOT NULL
);

INSERT INTO products (name, quantity_in_stock, unit_price) VALUES ('Foam Dinner Plate',70,1.21);
INSERT INTO products (name, quantity_in_stock, unit_price) VALUES ('Pork - Bacon,back Peameal',49,4.65);
INSERT INTO products (name, quantity_in_stock, unit_price) VALUES ('Lettuce - Romaine, Heart',38,3.35);
INSERT INTO products (name, quantity_in_stock, unit_price) VALUES ('Brocolinni - Gaylan, Chinese',90,4.53);
INSERT INTO products (name, quantity_in_stock, unit_price) VALUES ('Sauce - Ranch Dressing',94,1.63);
INSERT INTO products (name, quantity_in_stock, unit_price) VALUES ('Petit Baguette',14,2.39);
INSERT INTO products (name, quantity_in_stock, unit_price) VALUES ('Sweet Pea Sprouts',98,3.29);
INSERT INTO products (name, quantity_in_stock, unit_price) VALUES ('Island Oasis - Raspberry',26,0.74);
INSERT INTO products (name, quantity_in_stock, unit_price) VALUES ('Longan',67,2.26);
INSERT INTO products (name, quantity_in_stock, unit_price) VALUES ('Broom - Push',6,1.09);

-- Create shippers table
CREATE TABLE shippers (
    shipper_id SMALLINT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    name VARCHAR(50) NOT NULL
);

INSERT INTO shippers (name) VALUES ('Hettinger LLC');
INSERT INTO shippers (name) VALUES ('Schinner-Predovic');
INSERT INTO shippers (name) VALUES ('Satterfield LLC');
INSERT INTO shippers (name) VALUES ('Mraz, Renner and Nolan');
INSERT INTO shippers (name) VALUES ('Waters, Mayert and Prohaska');

-- Create customers table
CREATE TABLE customers (
    customer_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    birth_date DATE NULL,
    phone VARCHAR(50) NULL,
    address VARCHAR(50) NOT NULL,
    city VARCHAR(50) NOT NULL,
    state CHAR(2) NOT NULL,
    points INT NOT NULL DEFAULT 0
);

INSERT INTO customers (first_name, last_name, birth_date, phone, address, city, state, points) VALUES ('Babara','MacCaffrey','1986-03-28','781-932-9754','0 Sage Terrace','Waltham','MA',2273);
INSERT INTO customers (first_name, last_name, birth_date, phone, address, city, state, points) VALUES ('Ines','Brushfield','1986-04-13','804-427-9456','14187 Commercial Trail','Hampton','VA',947);
INSERT INTO customers (first_name, last_name, birth_date, phone, address, city, state, points) VALUES ('Freddi','Boagey','1985-02-07','719-724-7869','251 Springs Junction','Colorado Springs','CO',2967);
INSERT INTO customers (first_name, last_name, birth_date, phone, address, city, state, points) VALUES ('Ambur','Roseburgh','1974-04-14','407-231-8017','30 Arapahoe Terrace','Orlando','FL',457);
INSERT INTO customers (first_name, last_name, birth_date, phone, address, city, state, points) VALUES ('Clemmie','Betchley','1973-11-07',NULL,'5 Spohn Circle','Arlington','TX',3675);
INSERT INTO customers (first_name, last_name, birth_date, phone, address, city, state, points) VALUES ('Elka','Twiddell','1991-09-04','312-480-8498','7 Manley Drive','Chicago','IL',3073);
INSERT INTO customers (first_name, last_name, birth_date, phone, address, city, state, points) VALUES ('Ilene','Dowson','1964-08-30','615-641-4759','50 Lillian Crossing','Nashville','TN',1672);
INSERT INTO customers (first_name, last_name, birth_date, phone, address, city, state, points) VALUES ('Thacher','Naseby','1993-07-17','941-527-3977','538 Mosinee Center','Sarasota','FL',205);
INSERT INTO customers (first_name, last_name, birth_date, phone, address, city, state, points) VALUES ('Romola','Rumgay','1992-05-23','559-181-3744','3520 Ohio Trail','Visalia','CA',1486);
INSERT INTO customers (first_name, last_name, birth_date, phone, address, city, state, points) VALUES ('Levy','Mynett','1969-10-13','404-246-3370','68 Lawn Avenue','Atlanta','GA',796);

-- Create order_statuses table
CREATE TABLE order_statuses (
    order_status_id TINYINT NOT NULL PRIMARY KEY,
    name VARCHAR(50) NOT NULL
);

INSERT INTO order_statuses (order_status_id, name) VALUES (1,'Processed');
INSERT INTO order_statuses (order_status_id, name) VALUES (2,'Shipped');
INSERT INTO order_statuses (order_status_id, name) VALUES (3,'Delivered');

-- Create orders table
CREATE TABLE orders (
    order_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    status TINYINT NOT NULL DEFAULT 1,
    comments VARCHAR(2000) NULL,
    shipped_date DATE NULL,
    shipper_id SMALLINT NULL,
    CONSTRAINT fk_orders_customers FOREIGN KEY (customer_id) REFERENCES customers (customer_id) ON UPDATE CASCADE,
    CONSTRAINT fk_orders_order_statuses FOREIGN KEY (status) REFERENCES order_statuses (order_status_id) ON UPDATE CASCADE,
    CONSTRAINT fk_orders_shippers FOREIGN KEY (shipper_id) REFERENCES shippers (shipper_id) ON UPDATE CASCADE
);

INSERT INTO orders (customer_id, order_date, status, comments, shipped_date, shipper_id) VALUES (6,'2019-01-30',1,NULL,NULL,NULL);
INSERT INTO orders (customer_id, order_date, status, comments, shipped_date, shipper_id) VALUES (7,'2018-08-02',2,NULL,'2018-08-03',4);
INSERT INTO orders (customer_id, order_date, status, comments, shipped_date, shipper_id) VALUES (8,'2017-12-01',1,NULL,NULL,NULL);
INSERT INTO orders (customer_id, order_date, status, comments, shipped_date, shipper_id) VALUES (2,'2017-01-22',1,NULL,NULL,NULL);
INSERT INTO orders (customer_id, order_date, status, comments, shipped_date, shipper_id) VALUES (5,'2017-08-25',2,'','2017-08-26',3);
INSERT INTO orders (customer_id, order_date, status, comments, shipped_date, shipper_id) VALUES (10,'2018-11-18',1,'Aliquam erat volutpat. In congue.',NULL,NULL);
INSERT INTO orders (customer_id, order_date, status, comments, shipped_date, shipper_id) VALUES (2,'2018-09-22',2,NULL,'2018-09-23',4);
INSERT INTO orders (customer_id, order_date, status, comments, shipped_date, shipper_id) VALUES (5,'2018-06-08',1,'Mauris enim leo, rhoncus sed, vestibulum sit amet, cursus id, turpis.',NULL,NULL);
INSERT INTO orders (customer_id, order_date, status, comments, shipped_date, shipper_id) VALUES (10,'2017-07-05',2,'Nulla mollis molestie lorem. Quisque ut erat.','2017-07-06',1);
INSERT INTO orders (customer_id, order_date, status, comments, shipped_date, shipper_id) VALUES (6,'2018-04-22',2,NULL,'2018-04-23',2);

-- Create order_items table
CREATE TABLE order_items (
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(4,2) NOT NULL,
    PRIMARY KEY (order_id, product_id),
    CONSTRAINT fk_order_items_orders FOREIGN KEY (order_id) REFERENCES orders (order_id) ON UPDATE CASCADE,
    CONSTRAINT fk_order_items_products FOREIGN KEY (product_id) REFERENCES products (product_id) ON UPDATE CASCADE
);

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1,4,4,3.74);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (2,1,2,9.10);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (2,4,4,1.66);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (2,6,2,2.94);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (3,3,10,9.12);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (4,3,7,6.99);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (4,10,7,6.40);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (5,2,3,9.89);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (6,1,4,8.65);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (6,2,4,3.28);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (6,3,4,7.46);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (6,5,1,3.45);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (7,3,7,9.17);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (8,5,2,6.94);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (8,8,2,8.59);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (9,6,5,7.28);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (10,1,10,6.01);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (10,9,9,4.28);

-- Create order_item_notes table
CREATE TABLE order_item_notes (
    note_id INT NOT NULL PRIMARY KEY,
    order_Id INT NOT NULL,
    product_id INT NOT NULL,
    note VARCHAR(255) NOT NULL
);

INSERT INTO order_item_notes (note_id, order_Id, product_id, note) VALUES (1,1,2,'first note');
INSERT INTO order_item_notes (note_id, order_Id, product_id, note) VALUES (2,1,2,'second note');

-- Drop and create the sql_hr database
IF DB_ID('sql_hr') IS NOT NULL
    DROP DATABASE sql_hr;
GO

CREATE DATABASE sql_hr;
GO

USE sql_hr;
GO

-- Create offices table
CREATE TABLE offices (
    office_id INT NOT NULL PRIMARY KEY,
    address VARCHAR(50) NOT NULL,
    city VARCHAR(50) NOT NULL,
    state VARCHAR(50) NOT NULL
);

INSERT INTO offices (office_id, address, city, state) VALUES (1,'03 Reinke Trail','Cincinnati','OH');
INSERT INTO offices (office_id, address, city, state) VALUES (2,'5507 Becker Terrace','New York City','NY');
INSERT INTO offices (office_id, address, city, state) VALUES (3,'54 Northland Court','Richmond','VA');
INSERT INTO offices (office_id, address, city, state) VALUES (4,'08 South Crossing','Cincinnati','OH');
INSERT INTO offices (office_id, address, city, state) VALUES (5,'553 Maple Drive','Minneapolis','MN');
INSERT INTO offices (office_id, address, city, state) VALUES (6,'23 North Plaza','Aurora','CO');
INSERT INTO offices (office_id, address, city, state) VALUES (7,'9658 Wayridge Court','Boise','ID');
INSERT INTO offices (office_id, address, city, state) VALUES (8,'9 Grayhawk Trail','New York City','NY');
INSERT INTO offices (office_id, address, city, state) VALUES (9,'16862 Westend Hill','Knoxville','TN');
INSERT INTO offices (office_id, address, city, state) VALUES (10,'4 Bluestem Parkway','Savannah','GA');

-- Create employees table
CREATE TABLE employees (
    employee_id INT NOT NULL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    job_title VARCHAR(50) NOT NULL,
    salary INT NOT NULL,
    reports_to INT NULL,
    office_id INT NOT NULL,
    CONSTRAINT fk_employees_offices FOREIGN KEY (office_id) REFERENCES offices (office_id) ON UPDATE CASCADE,
    CONSTRAINT fk_employees_managers FOREIGN KEY (reports_to) REFERENCES employees (employee_id)
);

INSERT INTO employees (employee_id, first_name, last_name, job_title, salary, reports_to, office_id) VALUES (37270,'Yovonnda','Magrannell','Executive Secretary',63996,NULL,10);
INSERT INTO employees (employee_id, first_name, last_name, job_title, salary, reports_to, office_id) VALUES (33391,'Darcy','Nortunen','Account Executive',62871,37270,1);
INSERT INTO employees (employee_id, first_name, last_name, job_title, salary, reports_to, office_id) VALUES (37851,'Sayer','Matterson','Statistician III',98926,37270,1);
INSERT INTO employees (employee_id, first_name, last_name, job_title, salary, reports_to, office_id) VALUES (40448,'Mindy','Crissil','Staff Scientist',94860,37270,1);
INSERT INTO employees (employee_id, first_name, last_name, job_title, salary, reports_to, office_id) VALUES (56274,'Keriann','Alloisi','VP Marketing',110150,37270,1);
INSERT INTO employees (employee_id, first_name, last_name, job_title, salary, reports_to, office_id) VALUES (63196,'Alaster','Scutchin','Assistant Professor',32179,37270,2);
INSERT INTO employees (employee_id, first_name, last_name, job_title, salary, reports_to, office_id) VALUES (67009,'North','de Clerc','VP Product Management',114257,37270,2);
INSERT INTO employees (employee_id, first_name, last_name, job_title, salary, reports_to, office_id) VALUES (67370,'Elladine','Rising','Social Worker',96767,37270,2);
INSERT INTO employees (employee_id, first_name, last_name, job_title, salary, reports_to, office_id) VALUES (68249,'Nisse','Voysey','Financial Advisor',52832,37270,2);
INSERT INTO employees (employee_id, first_name, last_name, job_title, salary, reports_to, office_id) VALUES (72540,'Guthrey','Iacopetti','Office Assistant I',117690,37270,3);
INSERT INTO employees (employee_id, first_name, last_name, job_title, salary, reports_to, office_id) VALUES (72913,'Kass','Hefferan','Computer Systems Analyst IV',96401,37270,3);
INSERT INTO employees (employee_id, first_name, last_name, job_title, salary, reports_to, office_id) VALUES (75900,'Virge','Goodrum','Information Systems Manager',54578,37270,3);
INSERT INTO employees (employee_id, first_name, last_name, job_title, salary, reports_to, office_id) VALUES (76196,'Mirilla','Janowski','Cost Accountant',119241,37270,3);
INSERT INTO employees (employee_id, first_name, last_name, job_title, salary, reports_to, office_id) VALUES (80529,'Lynde','Aronson','Junior Executive',77182,37270,4);
INSERT INTO employees (employee_id, first_name, last_name, job_title, salary, reports_to, office_id) VALUES (80679,'Mildrid','Sokale','Geologist II',67987,37270,4);
INSERT INTO employees (employee_id, first_name, last_name, job_title, salary, reports_to, office_id) VALUES (84791,'Hazel','Tarbert','General Manager',93760,37270,4);
INSERT INTO employees (employee_id, first_name, last_name, job_title, salary, reports_to, office_id) VALUES (95213,'Cole','Kesterton','Pharmacist',86119,37270,4);
INSERT INTO employees (employee_id, first_name, last_name, job_title, salary, reports_to, office_id) VALUES (96513,'Theresa','Binney','Food Chemist',47354,37270,5);
INSERT INTO employees (employee_id, first_name, last_name, job_title, salary, reports_to, office_id) VALUES (98374,'Estrellita','Daleman','Staff Accountant IV',70187,37270,5);
INSERT INTO employees (employee_id, first_name, last_name, job_title, salary, reports_to, office_id) VALUES (115357,'Ivy','Fearey','Structural Engineer',92710,37270,5);

-- Drop and create the sql_inventory database
IF DB_ID('sql_inventory') IS NOT NULL
    DROP DATABASE sql_inventory;
GO

CREATE DATABASE sql_inventory;
GO

USE sql_inventory;
GO

-- Create products table
CREATE TABLE products (
    product_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    quantity_in_stock INT NOT NULL,
    unit_price DECIMAL(4,2) NOT NULL
);

INSERT INTO products (name, quantity_in_stock, unit_price) VALUES ('Foam Dinner Plate',70,1.21);
INSERT INTO products (name, quantity_in_stock, unit_price) VALUES ('Pork - Bacon,back Peameal',49,4.65);
INSERT INTO products (name, quantity_in_stock, unit_price) VALUES ('Lettuce - Romaine, Heart',38,3.35);
INSERT INTO products (name, quantity_in_stock, unit_price) VALUES ('Brocolinni - Gaylan, Chinese',90,4.53);
INSERT INTO products (name, quantity_in_stock, unit_price) VALUES ('Sauce - Ranch Dressing',94,1.63);
INSERT INTO products (name, quantity_in_stock, unit_price) VALUES ('Petit Baguette',14,2.39);
INSERT INTO products (name, quantity_in_stock, unit_price) VALUES ('Sweet Pea Sprouts',98,3.29);
INSERT INTO products (name, quantity_in_stock, unit_price) VALUES ('Island Oasis - Raspberry',26,0.74);
INSERT INTO products (name, quantity_in_stock, unit_price) VALUES ('Longan',67,2.26);
INSERT INTO products (name, quantity_in_stock, unit_price) VALUES ('Broom - Push',6,1.09);

-- =======// END OF THE SCRIPT // ===========
-- =======// END OF THE SCRIPT // ===========
/*
Key Changes With Respect To MySQL Syntax:
Database Creation and Selection: Used IF DB_ID to check if the database exists before dropping it.

Table Creation: Removed ENGINE and DEFAULT CHARSET options. Replaced AUTO_INCREMENT with IDENTITY(1,1).

Data Types: Changed TINYINT to SMALLINT where necessary.

String Literals: Used single quotes for string literals and removed backticks.

Foreign Key and Index Syntax: Adjusted the syntax for defining foreign keys and indexes.

This script should now run correctly in MS SQL Server.