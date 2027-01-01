-- Q1. Question 1 : Use Github Copilot to create a table SalesData whose columns are CustomerID, Name, Age, City, 
--                  PurchaseAmount, PurchaseDate and then ask to insert 10,000 rows of random data.



CREATE DATABASE SalesAssessment;

USE SalesAssessment;

CREATE TABLE SalesData (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    Name VARCHAR(100),
    Age INT,
    City VARCHAR(100),
    PurchaseAmount DECIMAL(10,2),
    PurchaseDate DATE
);

DECLARE @i INT = 1;

WHILE @i <= 10000
BEGIN
    INSERT INTO SalesData
    (
        Name,
        Age,
        City,
        PurchaseAmount,
        PurchaseDate
    )
    VALUES
    (
        'Customer_' + CAST(@i AS VARCHAR(10)),

        18 + ABS(CHECKSUM(NEWID()) % 48),

        CASE ABS(CHECKSUM(NEWID()) % 5)
            WHEN 0 THEN 'Delhi'
            WHEN 1 THEN 'Mumbai'
            WHEN 2 THEN 'Bangalore'
            WHEN 3 THEN 'Chennai'
            ELSE 'Kolkata'
        END,

        CAST(
            100 + ABS(CHECKSUM(NEWID()) % 49901)
            AS DECIMAL(10,2)
        ),

        DATEADD(
            DAY,
            ABS(CHECKSUM(NEWID()) % 2556),
            '2020-01-01'
        )
    );

    SET @i = @i + 1;
END;

-- Verify the Records --

SELECT COUNT(*) AS TotalRecords
FROM SalesData;

--Display the first 10 records--

SELECT TOP 10 *
FROM SalesData
ORDER BY CustomerID;


-- Table Structure --

EXEC sp_help 'SalesData';

-- Final Interpretation --

/*The SalesData table contains six columns representing customer details and purchase information. 
Using GitHub Copilot, SQL queries were generated to create the table and insert 10,000 randomly generated records. 
The COUNT(*) query verifies the total number of records, while SELECT TOP 10 displays sample customer data.*/

-- Conclusion --

/*The objective is achieved when the queries execute successfully and the table contains exactly 10,000 records.
GitHub Copilot assists in generating SQL code, making database creation and random data insertion easier.*/


--Question 2 : Use Copilot to:
--Find total sales per city
--Top 5 cities by revenue

USE SalesAssessment;
GO

SELECT
    City,
    SUM(PurchaseAmount) AS Total_Sales
FROM dbo.SalesData
WHERE City IS NOT NULL
GROUP BY City
ORDER BY Total_Sales DESC;


-- Code Explanation --
-- USE SalesAssessment selects your existing database.
-- SELECT City retrieves city names.
-- SUM(PurchaseAmount) calculates total sales for each city.
-- FROM dbo.SalesData uses your existing table.
-- WHERE City IS NOT NULL excludes missing city names.
-- GROUP BY City groups purchases by city.
-- ORDER BY Total_Sales DESC sorts cities by highest sales.


SELECT TOP (5)
    City,
    SUM(PurchaseAmount) AS Total_Revenue
FROM dbo.SalesData
WHERE City IS NOT NULL
GROUP BY City
ORDER BY Total_Revenue DESC;


-- Code Explanation --
-- SELECT TOP (5) retrieves five cities.
-- SUM(PurchaseAmount) calculates total revenue.
-- GROUP BY City groups purchases by city.
-- ORDER BY Total_Revenue DESC ranks cities from highest to lowest revenue.

-- Interpretation -- 

-- Part A: Total Sales per City
-- The query calculates the total purchase amount for each city and displays the cities in descending order of total sales.

-- Part B: Top 5 Cities by Revenue
-- The query identifies the five cities generating the highest revenue, helping determine which cities contribute most to overall sales.

-- Final Conclusion --

-- Using SQL Server Management Studio, total sales are calculated for each city using SUM(PurchaseAmount), and the top five revenue-generating cities are identified using TOP (5).
-- The actual highest-performing city and revenue figures must be determined from your query results.
-- Important: These queries match the SalesData table structure shown in your screenshot. They assume that the table exists and contains your imported records.
-- You do not need to create your database or table again.


-- Question 3  : Ask Copilot:
-- Find customers with purchases above average


SELECT
    CustomerID,
    Name,
    City,
    PurchaseAmount
FROM dbo.SalesData
WHERE PurchaseAmount >
    (
        SELECT AVG(PurchaseAmount)
        FROM dbo.SalesData
    )
ORDER BY PurchaseAmount DESC;

-- Code Explanation --

-- USE SalesAssessment selects your existing database.
-- SELECT retrieves customer ID, name, city and purchase amount.
-- FROM dbo.SalesData accesses your existing sales table.
-- AVG(PurchaseAmount) calculates the average purchase amount.
-- WHERE PurchaseAmount > filters customers whose purchases exceed the average.
-- ORDER BY PurchaseAmount DESC displays customers from highest to lowest purchase amount.

-- Interpretation --

-- The SQL query uses a subquery to calculate the average purchase amount across all records.
-- It then identifies customers whose individual purchase amounts are higher than this average.
-- The results help identify customers who make higher-value purchases.

-- Final Conclusion --

-- The SQL analysis identifies customers with above-average purchase amounts using the AVG() function and a subquery.
-- This helps the business recognize customers who contribute higher purchase values compared with the overall average.
-- The SQL code is designed for your existing SalesAssessment database and SalesData table, so you do not need to create them again.


