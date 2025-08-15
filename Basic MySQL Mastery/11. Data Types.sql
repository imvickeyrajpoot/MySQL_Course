-- ========= // Data Type // ======== --
-- 1. We should know about all the datatype suported in MySQL to design a database.
-- We have various data types in MySQL like:
-- a) String Types, 
-- b) Numeric Types,
-- c) Date and Time Types,
-- d) Blob Types,
-- e) Spatial Types,
-- f) Integer Types,
-- g) Fixed point & floating points,
-- f) Boolean Types



-- ------------- // String Types // -----------------
-- 1. CHAR(X): Used to store fixed length of characters like: ID, Phone No, 
-- 2. VARCHAR(X): Max length it can store is 65,353 characters (~64KB), sue to store email, address and other details which is longer characters.
-- 3. MEDIUMTEXT: Max length upto 16MB to strore CSV files, json files, program file & more.
-- 4. LONGTEXT: Max length upto 4GB, store books and other larger files.
-- 5. TINYTEXT: Max length upto 255bytes, most of the time we will not use because of indexing.
-- 6. TEXT: Max length upto 64KB, most of the time we will not use because of indexing.



-- -------------- // Integer Types // --------------
-- We can also search on google for integer types. Always use the smallest datatypes for better performance.
-- 1. TINYINT: Used to store negative values to positive values (-128, 127)
-- 2. UNSIGNED TINYINT: Used to store only positive values like age (0, 255)
-- 3. SMALLINT: Takes values upto 2 bytes (-32K, 32K)
-- 4. MEDIUMINT: Takes values upto 3 bytes (-8M, 8M)
-- 5. INT: Takes values upto 4 bytes (-2B, 2B)
-- 6. BIGINT: Takes values upto 8 bytes (-9Z, 9Z)



-- ----------// Fixed point & floating points //---------------
-- It is used to store floating point numbers and we have 3 types in MySQL.
-- 1. DECIMAL (P, S) Eg; we can say DECIMAL(9, 2) which is store data like this 1234567.89 which means store 9 digit and store last 2 digit of decimal points.
-- 2. We use different names as well in place of DECIMAL (DEC, NUMERIC, FIXED) which works same as DECIMAL.
-- 3. We also have FLOAT (4 bytes) & DOUBLE (8 bytes) type this is used to store syentific calculations. Note: It do not store exact calculations.



-- ----------// Boolean Types // --------------------
-- Some time we will store TRUE or FALSE so we use boolean types.
-- BOOL & BOOLEAN is other name for TINYINT, so this goes likes this.
-- Example: 
UPDATE posts
SET is_published = TRUE; # or FALSE				-- We can also use TRUE as '1' & FALSE as '0'



-- ------------- // Enum & Set Types // -----------------
-- When we specify this ENUM then we can use either small or medium or larger in the row data.
-- We want to avoid this using of ENUM which is very complex to desing and later change in values is very expensive.
-- If you want to use this in some tables then you can create new table just to store sizes and link with the main table.
-- Most of the time it is used as lookup tables and quite often it should be in different table.
ALTER TABLE products
ADD COLUMN size ENUM ('small', 'medium', 'large') NULL AFTER unit_price;

-- Similar to ENUM, we have SET('', '', '') and we can store multiple values in it with digit/numbers.



-- ------------- // Date and Time Types // -----------------
-- We have 4 datatype to store date/time values.
-- 1. DATE: It is use to store only date.
-- 2. TIME: It store only time.
-- 3. DATETIME: Keep track of date & time when and who inserted row/data. It is 8 byte and can store upto 2038 and also more then that.
-- 4. TIMESTAMP: Keep track of time when and who inserted row/data. It is 4 byte and it can only store upto year 2038.
-- 5. YEAR: To store the year in table (4 DIGIT ONLY).



-- ------------- // Blob Types // -----------------
-- To store large amount of binary data like image, pdf, videos, word, ......etc.
-- Note: We should always avoid using of this blob types as it is used as storage and might impact a lot on SQL.
-- TINYBLOB: Stores upto 255 bytes of data.
-- BLOB: Stores upto 65KB of data.
-- MEDIUMBLOB: Stores upto 16MB of data.
-- LONGBLOB: Stores upto 4GB of data.
-- We should always use be aware of the problems comes with creating blob types like: Increases database size, Slower backups, Performance problems & also Moew code to read/write images.



-- ------------- // JSON Types // -----------------
-- It is basically lightweight format for storing and transferring data over the internet.
-- Suppose you want to store clothes/products size, color, weight & dimension properties so we can't have multile columns for that, instead we can use JSON Types.
-- Key values are always strings and it should be in "", see the dimension in below example.
USE sql_store;
UPDATE products
SET properties = '
{
	"dimension": [1, 2, 3],							
    "weight": 10,
    "manufacturer": { "name": "sony"}
}
				'
WHERE product_id = 1;

-- Different way to create JSON objects!
UPDATE products
SET properties = JSON_OBJECT(
	'weight', 10,
    'dimension', JSON_ARRAY(1, 2, 3),
    'manufacturer', JSON_OBJECT('name', 'sony')
    )
WHERE product_id = 1;

-- Now if you run this command you can see the properties specified in the properties coulmn.
SELECT * FROM sql_store.products;

-- We can get indivisual values for the JSON properties!
SELECT product_id, JSON_EXTRACT(properties, '$.weight')	AS Weight		-- JSON_EXTRACT is internal cmd, properties in the column in the table and later it is path so we specify $ to get that.
FROM products													        -- We have specified weight as 10 and we will extract now!
WHERE product_id = 1;

-- Instead of calling JSON_EXTRACT we can also use special operator like below!
SELECT product_id, properties -> '$.dimension'			-- By using coulmn pass operator to get values directly!
FROM products
WHERE product_id = 1; 

-- OR (Use of indexes inplace of getting complete dimension)
SELECT product_id, properties -> '$.dimension[0]'			-- Dimension[0 or 1 or 2] to get specific place properties!
FROM products
WHERE product_id = 1;

-- OR (Suppose you want to get indivisual properties in manufacturer properties like name)
SELECT product_id, properties -> '$.manufacturer.name' -- Here we have 2 properties in manufacturer, so we will call name by putting .!
FROM products
WHERE product_id = 1;

-- There is problem in above method when calling string properties, it returns result in double quotes, so we use one more greater then symbol after the operator!				
SELECT product_id, properties ->> '$.manufacturer.name' -- Here we have 2 properties in manufacturer, so we will call name by putting .!
FROM products
WHERE product_id = 1;

-- Use can also use JSON properties in where clause to match the properties object/conditions!
SELECT product_id, properties ->> '$.manufacturer.name'
FROM products
WHERE properties ->> '$.manufacturer.name' = 'sony';

-- We can also use functions to update JSON objects in DB!
USE sql_store;
UPDATE products
SET properties = JSON_SET(								-- Changes the value from OBJECT to SET!
	properties,
    '$.weight', 20,
    '$.age', 10
    )
WHERE product_id = 1;

-- We can also use functions to remove JSON objects in DB!
USE sql_store;
UPDATE products
SET properties = JSON_REMOVE(								-- Changes the value from SET to REMOVE!
	properties,
    '$.age'
    )
WHERE product_id = 1;

