use RetailSalesDB
go

/* ---------- PART 1: CREATE THE TABLE ---------- */


-- Remove the old table if it exists, so we start clean
drop TABLE IF EXISTS dbo.RetailSales;

-- Create the table with the data type for each column
CREATE TABLE dbo.RetailSales (
    Row_ID              INT NOT NULL PRIMARY KEY,
    Order_ID            NVARCHAR(50),
    Order_Date         DATE,
    Order_Priority      NVARCHAR(30),
    Order_Quantity      INT,
    Sales               DECIMAL(18,4),
    Discount            DECIMAL(9,4),
    Ship_Mode           NVARCHAR(50),
    Profit              DECIMAL(18,2),
    Unit_Price          DECIMAL(18,2),
    Shipping_Cost       DECIMAL(18,2),
    Customer_Name       NVARCHAR(150),
    Province            NVARCHAR(100),
    Region              NVARCHAR(50),
    Customer_Segment    NVARCHAR(50),
    Product_Category    NVARCHAR(100),
    Product_SubCategory NVARCHAR(100),
    Product_Name        NVARCHAR(255),
    Product_Container   NVARCHAR(100),
    ProductBase_Margin  DECIMAL(9,4) NULL,
    ShipDate          DATE
);



/* ---------- PART 2: IMPORT DATES AS TEXT, THEN CONVERT ---------- */


-- Make the date columns text, so the import wizard cannot fail on date format
ALTER TABLE dbo.RetailSales ALTER COLUMN Order_Date NVARCHAR(30);
ALTER TABLE dbo.RetailSales ALTER COLUMN ShipDate NVARCHAR(30);


--select top 5 to check the dates
SELECT TOP 5 Order_Date, ShipDate FROM dbo.RetailSales;

-- Find the date format: the column with 0 bad rows is the right style
-- 101 = month/day/year, 103 = day/month/year, 23 = yyyy-mm-dd
SELECT
  SUM(CASE WHEN TRY_CONVERT(date, Order_Date, 101) IS NULL THEN 1 ELSE 0 END) AS bad_101,
  SUM(CASE WHEN TRY_CONVERT(date, Order_Date, 103) IS NULL THEN 1 ELSE 0 END) AS bad_103,
  SUM(CASE WHEN TRY_CONVERT(date, Order_Date, 23)  IS NULL THEN 1 ELSE 0 END) AS bad_23
FROM dbo.RetailSales;

-- My data was day first, so style 103 had 0 bad rows. Convert both dates to yyyy-mm-dd
UPDATE dbo.RetailSales
SET Order_Date = CONVERT(char(10), TRY_CONVERT(date, Order_Date, 103), 23),
    ShipDate   = CONVERT(char(10), TRY_CONVERT(date, ShipDate, 103), 23);

-- Safety check: must return 0 before the next step
SELECT COUNT(*) AS null_dates
FROM dbo.RetailSales
WHERE Order_Date IS NULL OR ShipDate IS NULL;

-- Change the columns back to the real DATE type
ALTER TABLE dbo.RetailSales ALTER COLUMN Order_Date DATE;
ALTER TABLE dbo.RetailSales ALTER COLUMN ShipDate DATE;


