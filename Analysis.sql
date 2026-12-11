-- Superstore Sales Analysis

-- Total Sales
SELECT SUM(Sales) AS Total_Sales FROM superstore_cleaned;

-- Sales by Region
SELECT Region, SUM(Sales) AS Total_Sales FROM superstore_cleaned
GROUP BY Region ORDER BY Total_Sales DESC;

-- Sales by Category
SELECT Category, SUM(Sales) AS Total_Sales FROM superstore_cleaned
GROUP BY Category ORDER BY Total_Sales DESC;

-- Sales by Year
SELECT YEAR(Order_Date) AS Year, SUM(Sales) AS Total_Sales FROM superstore_cleaned
GROUP BY YEAR(Order_Date) ORDER BY Year;
