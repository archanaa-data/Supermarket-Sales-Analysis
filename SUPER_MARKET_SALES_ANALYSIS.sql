--
-- ==========================================================================================
--                          SUPER MARKET SALES ANALYSIS PROJECT
-- ==========================================================================================
use superstore;

-- DATA EXPLORATON

-- Display all the records
SELECT * FROM Super_Market_Sales_Analysis;

-- Display invoice ID,branch,city,and total sales
SELECT `Invoice ID`,Branch,City,Total FROM Super_Market_Sales_Analysis;

-- Count the total number of records
SELECT COUNT(*) FROM Super_Market_Sales_Analysis

-- Display all unique product line
SELECT DISTINCT `Product line` FROM Super_Market_Sales_Analysis;

-- Display the first 10 records
SELECT * FROM Super_Market_Sales_Analysis LIMIT 10;

-- SALES AND REVENUE ANALYSIS

-- Total Revenue
SELECT 
ROUND(SUM(total),2) AS total_sales 
FROM Super_Market_Sales_Analysis;

-- Average sales
SELECT 
AVG(total) AS average_sales 
FROM Super_Market_Sales_Analysis;  

-- Highest Transaction value
SELECT
MAX(Total) AS highest_transaction
FROM Super_Market_Sales_Analysis;  

-- Lowest Transaction value
SELECT
MIN(Total) AS lowest_transaction
FROM Super_Market_Sales_Analysis;  

-- Total Quantity
SELECT 
SUM(Quantity) AS total_quantity_sold
FROM Super_Market_Sales_Analysis;  

-- BRANCH AND PRODUCT ANALYSIS

-- Unique cities in the dataset
SELECT 
COUNT(DISTINCT City) AS total_cities
FROM Super_Market_Sales_Analysis;  

-- Count of transactions
SELECT 
Branch,COUNT(*) AS total_transaction
FROM Super_Market_Sales_Analysis
GROUP BY Branch;

-- Total quantity sold for each product line
SELECT 
`Product line`,SUM(Quantity) AS total_quantity
FROM Super_Market_Sales_Analysis
GROUP BY `Product line`;

-- Average sales amount for each branch
SELECT 
Branch,ROUND(AVG(Total),2) AS average_sales
FROM Super_Market_Sales_Analysis
GROUP BY Branch;

-- Total sales amount for each customer type
SELECT `Customer type`,ROUND(SUM(Total),2) AS total_sales
FROM Super_Market_Sales_Analysis
GROUP BY `Customer type`;

-- PAYMENT AND GROSS ANALYSIS

-- Count of transaction were made using each payment
SELECT Payment,COUNT(*) AS payment_count
FROM Super_Market_Sales_Analysis
GROUP BY Payment;

-- Average gross income for each branch
SELECT 
Branch,ROUND(AVG(`Gross income`),2) AS average_gross_income
FROM Super_Market_Sales_Analysis
GROUP BY Branch;

-- The highest customer rating
SELECT
MAX(Rating) AS highest_rating
FROM Super_Market_Sales_Analysis;  

-- SORTING AND DATA QUALITY

-- Top 5 transactions by total amount
SELECT 
`Invoice ID`,Total
FROM Super_Market_Sales_Analysis
ORDER BY Total DESC
LIMIT 5;

-- Missing ratings
SELECT 
COUNT(*) AS missing_ratings
FROM Super_Market_Sales_Analysis
WHERE Rating IS NULL;
  