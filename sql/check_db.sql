/* ---------- PART 3: DATA VALIDATION CHECKS ---------- */


-- Total rows, expected 8399
SELECT COUNT(*) as total_rows FROM dbo.RetailSales;

-- Ship date earlier than order date, expected 0 
SELECT COUNT(*) as wrong_dates
FROM dbo.RetailSales
WHERE ShipDate < Order_Date;  

-- Date range
SELECT MIN(Order_Date) as first_order, MAX(Order_Date) as last_order
FROM dbo.RetailSales;    

-- Duplicate Row IDs, expected 0 rows
SELECT Row_ID, COUNT(*) AS times
FROM dbo.RetailSales
GROUP BY Row_ID
HAVING COUNT(*) > 1;

-- Missing values in Product Base Margin, expected 63
SELECT COUNT(*) AS missing_margin
FROM dbo.RetailSales
WHERE ProductBase_Margin IS NULL;


/* ---------- PART 4: STEP 2 - KPIs ---------- */

SELECT
    SUM(Sales)                 AS Total_Sales,          -- about 14.92 million
    SUM(Profit)                AS Total_Profit,         -- about 1.52 million
    COUNT(DISTINCT Order_ID)   AS Total_Orders,         -- unique orders, not rows
    AVG(Discount)              AS Average_Discount,     -- about 0.05 (5%)
    SUM(Shipping_Cost)         AS Total_Shipping_Cost
FROM dbo.RetailSales;


/* ---------- PART 5: STEP 3 - BUSINESS ANALYSIS ---------- */

-- 1. Sales by Region (highest first)
SELECT Region, SUM(Sales) AS Total_Sales, SUM(Profit) AS Total_Profit
FROM dbo.RetailSales
GROUP BY Region
ORDER BY Total_Sales DESC;

-- 2. Sales and profit by Product Category
SELECT Product_Category, SUM(Sales) AS Total_Sales, SUM(Profit) AS Total_Profit
FROM dbo.RetailSales
GROUP BY Product_Category
ORDER BY Total_Profit DESC;


-- Step 1: Preview the names that will change (run this first)
SELECT DISTINCT Product_Name
FROM dbo.RetailSales
WHERE Product_Name LIKE '%  %'; 

-- Step 2: Update the names
UPDATE dbo.RetailSales
SET Product_Name = REPLACE(Product_Name, '  ', ', ')
WHERE Product_Name LIKE '%  %';

-- Step 3: Check the fix worked, expected result is 0 rows
SELECT DISTINCT Product_Name
FROM dbo.RetailSales
WHERE Product_Name LIKE '%  %';

-- 3. Top 10 Products by Sales
SELECT TOP 10 Product_Name, SUM(Sales) AS Total_Sales
FROM dbo.RetailSales
GROUP BY Product_Name
ORDER BY Total_Sales DESC;

-- 4. Profit by Customer Segment
SELECT Customer_Segment, SUM(Profit) AS Total_Profit, SUM(Sales) AS Total_Sales
FROM dbo.RetailSales
GROUP BY Customer_Segment
ORDER BY Total_Profit DESC;

-- 5. Sales by Order Priority
SELECT Order_Priority, SUM(Sales) AS Total_Sales
FROM dbo.RetailSales
GROUP BY Order_Priority
ORDER BY Total_Sales DESC;

-- 6. Monthly Sales Trend (using Order Date)
SELECT YEAR(Order_Date)  AS Order_Year,
       MONTH(Order_Date) AS Order_Month,
       SUM(Sales)        AS Total_Sales
FROM dbo.RetailSales
GROUP BY YEAR(Order_Date), MONTH(Order_Date)
ORDER BY Order_Year, Order_Month;