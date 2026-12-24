-- ============================================
-- PROJECT: E-Commerce Sales Data Analysis
-- DATABASE: ecommerce_sales_db
-- TOOL: MySQL Workbench
-- ANALYSIS: SQL Business Analysis
-- ============================================

USE ecommerce_sales_db;


-- ============================================
-- ANALYSIS 1: Overall Business Performance
-- ============================================

SELECT
    SUM(Sales) AS Total_Revenue,
    AVG(Sales) AS Average_Sales,
    MAX(Sales) AS Highest_Sale,
    MIN(Sales) AS Lowest_Sale
FROM ecommerce_sales;


-- ============================================
-- ANALYSIS 2: Category-wise Sales Performance
-- ============================================

SELECT
    Category,
    SUM(Sales) AS Total_Revenue,
    SUM(Quantity) AS Total_Quantity,
    AVG(Unit_Price) AS Average_Price
FROM ecommerce_sales
GROUP BY Category
ORDER BY Total_Revenue DESC;


-- ============================================
-- ANALYSIS 3: Monthly Revenue Analysis
-- ============================================

SELECT
    MONTH(Order_Date) AS Month_Number,
    MONTHNAME(Order_Date) AS Month_Name,
    SUM(Sales) AS Total_Revenue,
    COUNT(DISTINCT Order_ID) AS Total_Orders
FROM ecommerce_sales
GROUP BY
    MONTH(Order_Date),
    MONTHNAME(Order_Date)
ORDER BY Month_Number;


-- ============================================
-- ANALYSIS 4: Region-wise Sales Performance
-- ============================================

SELECT
    Region,
    SUM(Sales) AS Total_Revenue,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    SUM(Quantity) AS Total_Quantity
FROM ecommerce_sales
GROUP BY Region
ORDER BY Total_Revenue DESC;


-- ============================================
-- ANALYSIS 5: Top 10 Best-Selling Products
-- ============================================

SELECT
    Product,
    SUM(Sales) AS Total_Revenue,
    SUM(Quantity) AS Total_Quantity
FROM ecommerce_sales
GROUP BY Product
ORDER BY Total_Revenue DESC
LIMIT 10;


-- ============================================
-- ANALYSIS 6: Top 10 Highest-Spending Customers
-- ============================================

SELECT
    Customer_ID,
    Customer_Name,
    SUM(Sales) AS Total_Spending,
    COUNT(DISTINCT Order_ID) AS Total_Orders
FROM ecommerce_sales
GROUP BY
    Customer_ID,
    Customer_Name
ORDER BY SUM(Sales) DESC
LIMIT 10;


-- ============================================
-- ANALYSIS 7: Payment Method Analysis
-- ============================================

SELECT
    Payment_Method,
    SUM(Sales) AS Total_Revenue,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    SUM(Quantity) AS Total_Quantity
FROM ecommerce_sales
GROUP BY Payment_Method
ORDER BY Total_Revenue DESC;


-- ============================================
-- ANALYSIS 8: Top 10 Products by Quantity
-- ============================================

SELECT
    Product,
    SUM(Quantity) AS Total_Quantity,
    SUM(Sales) AS Total_Revenue
FROM ecommerce_sales
GROUP BY Product
ORDER BY Total_Quantity DESC
LIMIT 10;


-- ============================================
-- ANALYSIS 9: Average Order Value (AOV)
-- ============================================

SELECT
    SUM(Sales) / COUNT(DISTINCT Order_ID) AS Average_Order_Value
FROM ecommerce_sales;


-- ============================================
-- ANALYSIS 10: Customer Purchase Frequency
-- ============================================

SELECT
    Customer_ID,
    Customer_Name,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    SUM(Sales) AS Total_Spending
FROM ecommerce_sales
GROUP BY
    Customer_ID,
    Customer_Name
ORDER BY Total_Orders DESC
LIMIT 10;


-- ============================================
-- ANALYSIS 11: Category-wise Revenue Contribution
-- ============================================

SELECT
    Category,
    SUM(Sales) AS Category_Revenue,
    ROUND(
        SUM(Sales) * 100.0 / (SELECT SUM(Sales) FROM ecommerce_sales),
        2
    ) AS Revenue_Percentage
FROM ecommerce_sales
GROUP BY Category
ORDER BY Revenue_Percentage DESC;


-- ============================================
-- ANALYSIS 12: Weekday-wise Sales Performance
-- ============================================

SELECT
    DAYNAME(Order_Date) AS Weekday,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    SUM(Sales) AS Total_Revenue,
    SUM(Quantity) AS Total_Quantity
FROM ecommerce_sales
GROUP BY DAYNAME(Order_Date)
ORDER BY FIELD(
    DAYNAME(Order_Date),
    'Monday', 'Tuesday', 'Wednesday',
    'Thursday', 'Friday', 'Saturday', 'Sunday'
);


-- ============================================
-- ANALYSIS 13: Quarterly Sales Analysis
-- ============================================

SELECT
    QUARTER(Order_Date) AS Quarter_Number,
    SUM(Sales) AS Total_Revenue,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    SUM(Quantity) AS Total_Quantity
FROM ecommerce_sales
GROUP BY QUARTER(Order_Date)
ORDER BY Quarter_Number;


-- ============================================
-- ANALYSIS 14: Low-Performing Products
-- ============================================

SELECT
    Product,
    SUM(Sales) AS Total_Revenue,
    SUM(Quantity) AS Total_Quantity
FROM ecommerce_sales
GROUP BY Product
ORDER BY Total_Revenue ASC
LIMIT 10;


-- ============================================
-- ANALYSIS 15: Filtering Categories Using HAVING
-- ============================================

SELECT
    Category,
    SUM(Sales) AS Total_Revenue
FROM ecommerce_sales
GROUP BY Category
HAVING SUM(Sales) > 8000000
ORDER BY Total_Revenue DESC;


-- ============================================
-- ANALYSIS 16: Order Value Classification
-- Using CASE WHEN
-- ============================================

SELECT
    Order_Category,
    COUNT(*) AS Total_Orders
FROM (
    SELECT
        Order_ID,
        SUM(Sales) AS Order_Value,
        CASE
            WHEN SUM(Sales) <= 1000 THEN 'Low'
            WHEN SUM(Sales) <= 2000 THEN 'Medium-Low'
            WHEN SUM(Sales) <= 3000 THEN 'Medium'
            WHEN SUM(Sales) <= 5000 THEN 'High'
            ELSE 'Very High'
        END AS Order_Category
    FROM ecommerce_sales
    GROUP BY Order_ID
) AS Order_Summary
GROUP BY Order_Category
ORDER BY Total_Orders DESC;


-- ============================================
-- ANALYSIS 17: Customer Analysis Using CTE
-- ============================================

WITH Customer_Sales AS (
    SELECT
        Customer_ID,
        Customer_Name,
        SUM(Sales) AS Total_Spending
    FROM ecommerce_sales
    GROUP BY
        Customer_ID,
        Customer_Name
)
SELECT
    Customer_ID,
    Customer_Name,
    Total_Spending
FROM Customer_Sales
ORDER BY Total_Spending DESC
LIMIT 10;


-- ============================================
-- ANALYSIS 18: Product Ranking Using RANK()
-- ============================================

SELECT
    Product,
    Total_Revenue,
    RANK() OVER (
        ORDER BY Total_Revenue DESC
    ) AS Revenue_Rank
FROM (
    SELECT
        Product,
        SUM(Sales) AS Total_Revenue
    FROM ecommerce_sales
    GROUP BY Product
) AS Product_Sales;


-- ============================================
-- ANALYSIS 19: Customer Ranking Using DENSE_RANK()
-- ============================================

SELECT
    Customer_ID,
    Customer_Name,
    Total_Spending,
    DENSE_RANK() OVER (
        ORDER BY Total_Spending DESC
    ) AS Customer_Rank
FROM (
    SELECT
        Customer_ID,
        Customer_Name,
        SUM(Sales) AS Total_Spending
    FROM ecommerce_sales
    GROUP BY Customer_ID, Customer_Name
) AS Customer_Summary;


-- ============================================
-- ANALYSIS 20: Customer Ranking Using ROW_NUMBER()
-- ============================================

SELECT
    Customer_ID,
    Customer_Name,
    Total_Spending,
    ROW_NUMBER() OVER (
        ORDER BY Total_Spending DESC
    ) AS Customer_Row_Number
FROM (
    SELECT
        Customer_ID,
        Customer_Name,
        SUM(Sales) AS Total_Spending
    FROM ecommerce_sales
    GROUP BY Customer_ID, Customer_Name
) AS Customer_Summary
ORDER BY Customer_Row_Number
LIMIT 10;