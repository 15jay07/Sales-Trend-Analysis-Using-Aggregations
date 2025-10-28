-- -----------------------------------------------------
-- DATA ANALYST INTERNSHIP - TASK 6
-- SALES TREND ANALYSIS USING AGGREGATIONS
-- -----------------------------------------------------
-- Author  : Jay Shankar Giri
-- Database: superstore_db
-- Tools   : MySQL Workbench
-- -----------------------------------------------------
-- Objective:
-- Analyze monthly revenue and order volume using SQL
-- -----------------------------------------------------

CREATE DATABASE IF NOT EXISTS superstore_db;
USE superstore_db;

SELECT COUNT(*) AS Total_Rows FROM superstore;
SELECT * FROM superstore LIMIT 5;

ALTER TABLE superstore
ADD COLUMN Order_Date DATE;

UPDATE superstore
SET Order_Date = STR_TO_DATE(`order date`, '%m/%d/%Y')
WHERE Order_Date IS NULL;

SELECT `order dates`, Order_Date
FROM superstore
LIMIT 10;




SELECT
    YEAR(Order_Date) AS Year,
    MONTH(Order_Date) AS Month_Number,
    MONTHNAME(Order_Date) AS Month_Name,
    ROUND(SUM(`Sales`), 2) AS Total_Revenue,
    COUNT(DISTINCT `Order ID`) AS Order_Volume
FROM superstore
WHERE Order_Date IS NOT NULL
GROUP BY
    YEAR(Order_Date),
    MONTH(Order_Date),
    MONTHNAME(Order_Date)
ORDER BY
    YEAR(Order_Date),
    MONTH(Order_Date);







SELECT
    MONTHNAME(Order_Date) AS Month,
    ROUND(SUM(`Sales`), 2) AS Total_Revenue,
    COUNT(DISTINCT `Order ID`) AS Order_Volume
FROM superstore
WHERE YEAR(Order_Date) = 2016
GROUP BY
    MONTH(Order_Date),
    MONTHNAME(Order_Date)
ORDER BY
    MONTH(Order_Date);
