# Retail Sales & Profit Analysis

This is my first data analyst project. I took a retail sales dataset, cleaned it, loaded it into SQL Server, and used it to find out which regions, products and customers bring in the most sales and profit. I also built a Power BI dashboard from it.

## About the data
- 8,399 order lines and 21 columns
- Orders from January 2009 to December 2012
- Columns include order and ship dates, sales, profit, discount, shipping cost, region, customer segment and product details

## Tools I used
- Excel for the first cleaning and checks
- SQL Server (SSMS) for validation and analysis
- Power BI for the dashboard

## Data cleaning
1. **Dates.** My Date_Check column showed 932 rows where the ship date came before the order date. When I compared the clean table with the raw sheet, I found that Excel had swapped the day and month in some cells. The real number of wrong rows was 3,996, because rows where both dates were swapped looked fine. I fixed all of them and now every ship date is on or after its order date.
2. **Duplicates.** I checked three ways and found none.
3. **Missing values.** 63 blanks in Product Base Margin. I left them as NULL instead of filling zeros, so averages stay correct.
4. **Spelling and text.** Fixed "Prarie" and "Saskachewan" and removed broken characters from product names.

## What I found
- Total sales are about 14.92 million and total profit about 1.52 million (around 10% margin), from 5,496 orders.
- West has the highest sales (about 3.6M), but Ontario earns more profit.
- Technology gives nearly 58% of the profit. Furniture sells a lot but has only a 2.3% margin, and Tables and Bookcases lose money.
- Corporate customers give the most profit (about 39%).
- Sales are highest in December and January and lowest in June.
- About half of the order lines (4,264) have a negative profit, so discounts and shipping cost need a look.
<img width="938" height="535" alt="image" src="https://github.com/user-attachments/assets/dbb7ad8e-f28d-4932-9619-64c159e549ba" />


## Folder structure
reatail_sales_profit_analysis
├── raw_data/
│   └──Project-01 Retail Sales & Profit Analysis raw data.xlsx
├── cleaned_data/
│   ├── RetailSales_Clean.xlsx
│   └── RetailSales_Clean.csv
├── sql/
│   ├── table_dates_correction.sql
│   ├── analysis_business_analysis.sql
│   └──check_db.sql
├── dashboard/
│   ├── RetailSales_and_profit_analysis_dashboard.pbix
│   └── RetailSales_and_profit_analysis_dashboard.pdf
├── documentation/
│    ├── Insights_Summary.md



## How to use
1. Create a table in SQL Server and import the cleaned CSV.
2. Run the queries in `2_Analysis` from top to bottom. The checks at the start should show 8,399 rows and 0 rows with a wrong date.
3. Open the dashboard file in Power BI Desktop.

## What I learned
Checking the data properly matters. The date check said "Valid" on thousands of wrong rows, and I only found the real problem by comparing with the raw data. 
I also learned how to move data from Excel to SQL Server and fix import errors.

