-- ==========================================
-- E-commerce Sales Analysis - PostgreSQL
-- ==========================================

-- 1. Create Table Schema
CREATE TABLE ecommerce_sales (
    Order_ID VARCHAR(20) PRIMARY KEY,
    Customer_ID VARCHAR(20),
    Order_Date DATE,
    Product VARCHAR(100),
    Category VARCHAR(50),
    Region VARCHAR(50),
    Sales DECIMAL(10, 2),
    Quantity INT,
    Profit DECIMAL(10, 2),
    Discount DECIMAL(3, 2),
    Payment_Mode VARCHAR(50)
);

-- Note: Import the CSV dataset using your SQL Client or the COPY command below.
-- COPY ecommerce_sales FROM '/path/to/ecommerce_sales_data.csv' DELIMITER ',' CSV HEADER;

-- ==========================================
-- ADVANCED SQL QUERIES
-- ==========================================

-- 2. Top 10 products by revenue
SELECT Product, Category, SUM(Sales) as Total_Revenue
FROM ecommerce_sales
GROUP BY Product, Category
ORDER BY Total_Revenue DESC
LIMIT 10;

-- 3. Monthly sales trend (Using EXTRACT and Window Functions)
SELECT 
    TO_CHAR(Order_Date, 'YYYY-MM') as Sales_Month,
    SUM(Sales) as Monthly_Revenue,
    SUM(SUM(Sales)) OVER (ORDER BY TO_CHAR(Order_Date, 'YYYY-MM')) AS Cumulative_Revenue
FROM ecommerce_sales
GROUP BY TO_CHAR(Order_Date, 'YYYY-MM')
ORDER BY Sales_Month;

-- 4. Region-wise performance (Revenue & Profit Margin)
SELECT 
    Region, 
    SUM(Sales) as Total_Sales, 
    SUM(Profit) as Total_Profit,
    ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) as Profit_Margin_Pct
FROM ecommerce_sales
GROUP BY Region
ORDER BY Profit_Margin_Pct DESC;

-- 5. Customer segmentation (High/Medium/Low value using CTEs and Case Statements)
WITH CustomerValue AS (
    SELECT 
        Customer_ID, 
        SUM(Sales) as Total_Spent
    FROM ecommerce_sales
    GROUP BY Customer_ID
)
SELECT 
    Customer_ID,
    Total_Spent,
    CASE 
        WHEN Total_Spent >= 3000 THEN 'High Value'
        WHEN Total_Spent >= 1000 THEN 'Medium Value'
        ELSE 'Low Value'
    END as Segment
FROM CustomerValue
ORDER BY Total_Spent DESC;

-- 6. Profit margin analysis by Category (Using Window Functions for percentages)
SELECT 
    Category,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) AS Margin_Pct,
    ROUND(SUM(Profit) / SUM(SUM(Profit)) OVER () * 100, 2) as Pct_Of_Total_Profit
FROM ecommerce_sales
GROUP BY Category
ORDER BY Total_Profit DESC;

-- 7. Repeat vs New Customers Profile (Using CTE to find first order date)
WITH CustomerFirstVisit AS (
    SELECT 
        Customer_ID,
        MIN(Order_Date) as First_Purchase_Date
    FROM ecommerce_sales
    GROUP BY Customer_ID
)
SELECT 
    DATE_TRUNC('month', e.Order_Date)::DATE as Order_Month,
    COUNT(DISTINCT CASE WHEN e.Order_Date = v.First_Purchase_Date THEN e.Customer_ID END) as New_Customers,
    COUNT(DISTINCT CASE WHEN e.Order_Date > v.First_Purchase_Date THEN e.Customer_ID END) as Repeat_Customers
FROM ecommerce_sales e
JOIN CustomerFirstVisit v ON e.Customer_ID = v.Customer_ID
GROUP BY DATE_TRUNC('month', e.Order_Date)::DATE
ORDER BY Order_Month;
