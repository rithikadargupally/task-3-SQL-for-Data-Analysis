CREATE DATABASE superstore_db;
USE superstore_db;
SHOW TABLES;
#Query 1:
SELECT 
*from samplestore limit 10; 
#Query 2: Total Sales and Profit
SELECT
ROUND(SUM(Sales),2) AS Total_Sales,
ROUND(SUM(Profit),2) AS Total_Profit
FROM samplestore;

#Query 3: Sales by Category
SELECT
Category,
ROUND(SUM(Sales),2) AS Total_Sales
FROM samplestore
GROUP BY Category
ORDER BY Total_Sales DESC;

#Query 4: Profit by Category
SELECT
Category,
ROUND(SUM(Profit),2) AS Total_Profit
FROM samplestore
GROUP BY Category
ORDER BY Total_Profit DESC;

#Query 5: Sales by Region
SELECT
Region,
ROUND(SUM(Sales),2) AS Total_Sales
FROM samplestore
GROUP BY Region
ORDER BY Total_Sales DESC;

#Query 6: Profit by Region
SELECT
Region,
ROUND(SUM(Profit),2) AS Total_Profit
FROM samplestore
GROUP BY Region
ORDER BY Total_Profit DESC;

#Query 7: WHERE Clause
SELECT *
FROM samplestore
WHERE Region = 'West';

#Query 8: ORDER BY
SELECT *
FROM samplestore
ORDER BY Sales DESC;

#Query 9: AVG
SELECT AVG(Sales) AS Average_Sales
FROM samplestore;
#Query 10: Subquery
SELECT *
FROM samplestore
WHERE Sales >
(
SELECT AVG(Sales)
FROM samplestore
);

 #Query 11: Create View
CREATE VIEW category_profit AS
SELECT Category,
SUM(Profit) AS Total_Profit
FROM samplestore
GROUP BY Category;

# View Result
SELECT * FROM category_profit;









