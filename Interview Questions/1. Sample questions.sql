-- 1. Find duplicate records in the 'emp' table?
SELECT 
    employee_id,
    first_name,
    COUNT(*) AS duplicate_count
FROM emp.employees
GROUP BY employee_id, first_name
HAVING COUNT(*) > 1;


-- 2. Find the 2nd, 3rd,...., Nth Highest Salary?
-- 1st Way! (2nd highest salary)
-- (Works in most SQL databases)
SELECT 
    MAX(salary) AS SecondHighestSalary
FROM emp.employees
WHERE salary < (SELECT MAX(salary) 
FROM emp.employees);

--2nd Way! (MySQL/PostgreSQL)
SELECT 
    DISTINCT salary
FROM emp.employees
ORDER BY salary DESC
LIMIT 1 OFFSET 1;

--3rd Way! (SQL Server)
SELECT salary
FROM (
    SELECT salary,
        ROW_NUMBER() OVER (ORDER BY salary DESC) AS row_num
    FROM emp.employees
) AS ranked
WHERE row_num = 7;  -- or 3, 5, 7, N!


-- 3. Get Total Sales by Product?
SELECT
    p.name,
    SUM(s.quantity * s.price) AS Total_Sales
FROM practice.Sales s
    JOIN practice.Product p
    ON s.product_id = p.product_id
GROUP BY p.name
ORDER BY Total_Sales DESC;


-- 4. Find the top 3 products with the highest sales?
SELECT TOP 3
    p.name,
    SUM(s.quantity * s.price) AS Total_Sales
FROM practice.Sales s
    JOIN practice.Product p
    ON s.product_id = p.product_id
GROUP BY p.name
ORDER BY Total_Sales DESC;


-- 5. Find the top 3 products with the highest sales in each category?
WITH RankedProducts AS (
    SELECT
        p.category,
        p.name,
        SUM(s.quantity * s.price) AS Total_Sales,
        ROW_NUMBER() OVER (PARTITION BY p.category ORDER BY SUM(s.quantity * s.price) DESC) AS rank
    FROM practice.Sales s
        JOIN practice.Product p
        ON s.product_id = p.product_id
    GROUP BY p.category, p.name
)
SELECT
    category,
    name,
    Total_Sales
FROM RankedProducts
WHERE rank <= 3
ORDER BY category, Total_Sales DESC;
    