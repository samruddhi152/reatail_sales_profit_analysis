/* ---------- PART 4: STEP 2 - KPIs ---------- */

USE RetailSalesDB
GO

--Total Sales
SELECT
    SUM(Sales) AS Total_Sales         -- about 14.92 million
FROM dbo.RetailSales;

--Total profit
SELECT 
    SUM(Profit) AS Total_Profit        -- about 1.52 million
FROM dbo.RetailSales; 

--Total Orders
SELECT 
    COUNT(DISTINCT Order_ID) AS Total_Orders
FROM  dbo.RetailSales;

--Average Discount
SELECT
    AVG(Discount) AS Avg_Discount
FROM dbo.RetailSales;

--Total Shipping Cost
SELECT
    SUM(Shipping_Cost) AS Total_Cost
FROM dbo.RetailSales;

--second way of doing faster in one go
SELECT
    SUM(Sales)                 AS Total_Sales,          -- about 14.92 million
    SUM(Profit)                AS Total_Profit,         -- about 1.52 million
    COUNT(DISTINCT Order_ID)   AS Total_Orders,         -- unique orders, not rows
    AVG(Discount)              AS Average_Discount,     -- about 0.05 (5%)
    SUM(Shipping_Cost)         AS Total_Shipping_Cost
FROM dbo.RetailSales;


/* ---------- PART 5: STEP 3 - BUSINESS ANALYSIS ---------- */

-- 1. Sales by Region (highest first)
SELECT Region, 
SUM(Sales) AS Total_Sales, 
SUM(Profit) AS Total_Profit
FROM dbo.RetailSales
GROUP BY Region
ORDER BY Total_Sales DESC;

-- 2. Sales and profit by Product Category
SELECT Product_Category, 
SUM(Sales) AS Total_Sales, 
SUM(Profit) AS Total_Profit
FROM dbo.RetailSales
GROUP BY Product_Category
ORDER BY Total_Profit DESC;


-- 3. Top 10 Products by Sales
SELECT TOP 10 Product_Name, SUM(Sales) AS Total_Sales
FROM dbo.RetailSales
GROUP BY Product_Name
ORDER BY Total_Sales DESC;

-- 4. Profit by Customer Segment
SELECT Customer_Segment, 
SUM(Profit) AS Total_Profit, 
SUM(Sales) AS Total_Sales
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