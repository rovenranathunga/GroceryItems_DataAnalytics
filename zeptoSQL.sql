drop table if exists zepto;

create table zepto(
sku_id SERIAL PRIMARY KEY,
category VARCHAR(150) NOT NULL,
name VARCHAR(150) NOT NULL,
mrp NUMERIC(8,2),
discountPercent Numeric(5,2),
availableQuantity INTEGER,
discountedSellingPrice NUMERIC(8,2),
wesightInGms INTEGER,
outOfStock BOOLEAN,
quantity INTEGER

);

--Data Exploration
SELECT COUNT(*)
FROM zepto;

--sample data
SELECT * FROM zepto
LIMIT 10;

--null values
SELECT * FROM zepto
WHERE name is NULL
OR
category IS NULL
OR
mrp IS NULL
OR
discountPercent IS NULL
OR 
discountedSellingPrice IS NULL
OR
weightInGms IS NULL
OR
availableQuantity IS NULL
OR
outOfStock IS NULL
OR
quantity IS NULL;

--Different Product categories
SELECT DISTINCT category
FROM zepto
ORDER BY category;

--products in stock vs out stock
SELECT outOfStock, COUNT(sku_id)
FROM zepto
GROUP BY outOfStock;

--products names present multiple times
SELECT  name, COUNT(sku_id) as "Number of SKUs"
FROM zepto
GROUP BY name
HAVING count(sku_id) > 1
ORDER BY count(sku_id) DESC;

--data cleaning
SELECT *
FROM zepto
WHERE mrp = 0  OR discountedsellingprice = 0;

---
DELETE FROM zepto
WHERE mrp = 0;

--Convert Paise to rupees
UPDATE zepto
SET mrp = mrp/100.0
discountedsellingprice = discountedsellingprice/100.0

SELECT mrp, discountedsellingprice FROM zepto;

--Q1. Find the top 10 best value prodcuts based on the discount percentage

SELECT DISTINCT name, mrp, discountpercent
FROM zepto
ORDER BY discountpercent DESC
LIMIT 10;

--Q2. What are the prodcuts with High MRP but out of stock
SELECT DISTINCT name,mrp
FROM zepto
WHERE outofstock = TRUE and mrp > 300
ORDER BY mrp DESC;

--Q3. Calculate Estimate revenue for each category
SELECT category,
SUM(discountedsellingprice * availablequantity) AS total_revenue
FROM zepto
GROUP BY category
ORDER BY total_revenue;

--Q4.Find all products where MRP is greater than 1500 and discount is less than 10%.
SELECT DISTINCT name,mrp, discountpercent
FROM zepto
WHERE mrp > 500 AND discountpercent < 10
ORDER BY mrp DESC, discountpercent DESC;

--Q5. Identify top 5 categories offering highest average discount percentage
SELECT category,
ROUND(AVG(discountpercent),2) AS avg_discount
FROM zepto
GROUP BY category
ORDER BY avg_discount DESC
LIMIT 5;

--Q6.Find the price per gram for products above 100g and sort by best value.
SELECT DISTINCT name, weightingms, discountedsellingprice,
ROUND(discountedsellingprice/weightingms,2) AS price_per_gram
FROM zepto
WHERE weightingms >= 100
ORDER BY price_per_gram;


