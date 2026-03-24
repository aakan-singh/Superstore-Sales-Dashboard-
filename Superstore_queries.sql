-- Superstore Sales Analysis
-- Author: Akanksha Singh

-- Query 1: Category wise Sales
SELECT Category, 
       ROUND(SUM(Sales),2) as Total_Sales
FROM sales
GROUP BY Category
ORDER BY Total_Sales DESC;

-- Query 2: Loss making Products
SELECT Sub_Category,
       ROUND(SUM(Profit),2) as Total_Profit
FROM sales
GROUP BY Sub_Category
ORDER BY Total_Profit ASC
LIMIT 5;

-- Query 3: Region wise Performance
SELECT Region,
       ROUND(SUM(Sales),2) as Total_Sales,
       ROUND(SUM(Profit),2) as Total_Profit,
       ROUND(SUM(Profit)/SUM(Sales)*100,2) as Profit_Margin_Percent
FROM sales
GROUP BY Region
ORDER BY Total_Profit DESC;

-- Query 4: Segment wise Profit
SELECT Segment,
       ROUND(SUM(Sales),2) as Total_Sales,
       ROUND(SUM(Profit),2) as Total_Profit
FROM sales
GROUP BY Segment
ORDER BY Total_Profit DESC;