-- Preview dataset
SELECT * FROM `sample - superstore` LIMIT 10;

-- Top 10 products by sales
SELECT `Product Name`, Sales
FROM `sample - superstore`
ORDER BY Sales DESC
LIMIT 10;

-- Total sales by category
SELECT Category, SUM(Sales) AS Total_Sales
FROM `sample - superstore`
GROUP BY Category;

-- Categories with sales above 100000
SELECT Category, SUM(Sales) AS Total_Sales
FROM `sample - superstore`
GROUP BY Category
HAVING SUM(Sales) > 100000;

-- January 2017 orders
SELECT *
FROM `sample - superstore`
WHERE STR_TO_DATE(`Order Date`, '%m/%d/%Y')
BETWEEN '2017-01-01' AND '2017-01-31';

-- Products containing Chair
SELECT `Product Name`
FROM `sample - superstore`
WHERE `Product Name` LIKE '%Chair%';
