create database zepto;
use zepto;
select * from zepto;

-- 1. Retrieve all items with Low Fat
SELECT * FROM zepto
WHERE `ï»¿Item Fat Content` = 'Low Fat';

--- 2) find all outlets located in ** tier3** ? 
SELECT *
FROM zepto
WHERE `outlet location type` = 'Tier 3';

--- 3) list all unique ' item type' ?

SELECT DISTINCT `item type`
FROM zepto;


--- 4) find the total sales for each ' outlet type ' ?

SELECT `outlet type`, 
       SUM(sales) AS total_sales
FROM zepto
GROUP BY `outlet type`
ORDER BY total_sales DESC;

--- 5) find the average rating of products in each ' item type' ?

SELECT `item type`, 
       AVG(rating) AS avg_rating
FROM zepto
GROUP BY `item type`
ORDER BY avg_rating DESC;

--- 6) show the top 5 items with highest sales ?

SELECT item_type, 
       SUM(sales) AS total_sales
FROM zepto
GROUP BY item_type
ORDER BY total_sales DESC
LIMIT 5;
--- 7) find the outlet with the ** highest average sales ** ?
SELECT outlet_identifier, 
       AVG(sales) AS avg_sales
FROM zepto
GROUP BY outlet_identifier
ORDER BY avg_sales DESC
LIMIT 1;
--- 8) find the average sales per year of establishment ?
SELECT outlet_establishment_year, 
       AVG(sales) AS avg_sales
FROM zepto
GROUP BY outlet_establishment_year
ORDER BY outlet_establishment_year;
--- 9) compare sales between ** small, medium, and high outlet sizes** ?
SELECT outlet_size, 
       SUM(sales) AS total_sales
FROM zepto
GROUP BY outlet_size
ORDER BY total_sales DESC;
-- 10) find the 'item type ' has the ** maximum total sales ** ?
SELECT item_type, 
       SUM(sales) AS total_sales
FROM zepto
GROUP BY item_type
ORDER BY total_sales DESC;
LIMIT 1
