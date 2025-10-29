-- Step 1: Create database and table
CREATE DATABASE IF NOT EXISTS RetailSalesDB;
USE RetailSalesDB;

CREATE TABLE IF NOT EXISTS retail_sales (
    id INT AUTO_INCREMENT PRIMARY KEY,
    Date DATE,
    Region VARCHAR(50),
    Manager VARCHAR(50),
    Product VARCHAR(50),
    Quantity INT,
    UnitCost DECIMAL(10,2),
    UnitPrice DECIMAL(10,2)
);

-- Step 2: Load data (update file path)
-- Enable local file loading before this step:
-- SET GLOBAL local_infile = 1;

LOAD DATA LOCAL INFILE 'C:/Users/YourName/Downloads/sales_data.csv'
INTO TABLE retail_sales
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(Date, Region, Manager, Product, Quantity, UnitCost, UnitPrice);

-- Step 3: Data Cleaning

-- 3.1 Remove duplicates (using primary key for safety)
DELETE FROM retail_sales
WHERE id NOT IN (
    SELECT MIN(id)
    FROM (
        SELECT MIN(id) AS id
        FROM retail_sales
        GROUP BY Date, Region, Manager, Product, Quantity, UnitCost, UnitPrice
    ) AS t
);

-- 3.2 Replace NULL or blank values
UPDATE retail_sales
SET Region = 'Unknown'
WHERE Region IS NULL OR TRIM(Region) = '';

UPDATE retail_sales
SET Manager = 'Unknown'
WHERE Manager IS NULL OR TRIM(Manager) = '';

-- 3.3 Remove invalid data
DELETE FROM retail_sales
WHERE Quantity <= 0 OR UnitPrice <= 0 OR UnitCost < 0;

-- Step 4: Add Derived Columns
ALTER TABLE retail_sales
ADD COLUMN IF NOT EXISTS TotalRevenue DECIMAL(12,2);

ALTER TABLE retail_sales
ADD COLUMN IF NOT EXISTS Profit DECIMAL(12,2);

UPDATE retail_sales
SET TotalRevenue = Quantity * UnitPrice,
    Profit = Quantity * (UnitPrice - UnitCost);

-- Step 5: Analysis Queries

-- 5.1 Total Revenue
SELECT ROUND(SUM(TotalRevenue), 2) AS Total_Revenue
FROM retail_sales;

-- 5.2 Monthly Sales Trend
SELECT 
    DATE_FORMAT(Date, '%Y-%m') AS Month,
    ROUND(SUM(TotalRevenue), 2) AS Monthly_Sales
FROM retail_sales
GROUP BY Month
ORDER BY Month;

-- 5.3 Region-wise Revenue
SELECT 
    Region, 
    ROUND(SUM(TotalRevenue), 2) AS Region_Revenue
FROM retail_sales
GROUP BY Region
ORDER BY Region_Revenue DESC;

-- 5.4 Top 5 Products by Revenue
SELECT 
    Product, 
    ROUND(SUM(TotalRevenue), 2) AS Product_Revenue
FROM retail_sales
GROUP BY Product
ORDER BY Product_Revenue DESC
LIMIT 5;

-- 5.5 Manager-wise Profit
SELECT 
    Manager, 
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM retail_sales
GROUP BY Manager
ORDER BY Total_Profit DESC;
