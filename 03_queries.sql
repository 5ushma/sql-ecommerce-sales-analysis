SELECT *
FROM ecommerce_sales
LIMIT 10;


-- Count total transactions
SELECT COUNT(*) AS total_transactions
FROM ecommerce_sales;


-- Distinct categories
SELECT DISTINCT "Category"
FROM ecommerce_sales;


-- Filter Sports purchases
SELECT *
FROM ecommerce_sales
WHERE "Category" = 'Sports';


-- Top 10 highest purchases
SELECT
"User_ID",
"Category",
"Final_Price(Rs.)"
FROM ecommerce_sales
ORDER BY "Final_Price(Rs.)" DESC
LIMIT 10;


-- Aggregations

-- Total revenue
SELECT SUM("Final_Price(Rs.)") AS total_revenue
FROM ecommerce_sales;


-- Average purchase price
SELECT AVG("Final_Price(Rs.)") AS average_price
FROM ecommerce_sales;


-- Min and Max purchase price
SELECT
MIN("Final_Price(Rs.)") AS min_price,
MAX("Final_Price(Rs.)") AS max_price
FROM ecommerce_sales;


-- Revenue by category
SELECT
"Category",
SUM("Final_Price(Rs.)") AS revenue
FROM ecommerce_sales
GROUP BY "Category"
ORDER BY revenue DESC;


-- Transactions per payment method
SELECT
"Payment_Method",
COUNT(*) AS transactions
FROM ecommerce_sales
GROUP BY "Payment_Method"
ORDER BY transactions DESC;


-- CASE WHEN example
SELECT
"User_ID",
"Final_Price(Rs.)",

CASE
WHEN "Final_Price(Rs.)" < 100 THEN 'Low'
WHEN "Final_Price(Rs.)" BETWEEN 100 AND 300 THEN 'Medium'
ELSE 'High'
END AS purchase_type

FROM ecommerce_sales;


-- Window Function Example
SELECT
"Category",
"User_ID",
"Final_Price(Rs.)",

ROW_NUMBER() OVER (
PARTITION BY "Category"
ORDER BY "Final_Price(Rs.)" DESC
) AS category_rank

FROM ecommerce_sales;