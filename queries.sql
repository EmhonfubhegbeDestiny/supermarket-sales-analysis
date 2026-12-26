-- What period does the data cover?
SELECT MIN(sale_date), MAX(sale_date) FROM sales;

-- What are the overall sales numbers?
SELECT COUNT(*) AS transactions,
       ROUND(SUM(total), 2) AS revenue,
       ROUND(AVG(total), 2) AS avg_sale
FROM sales;

-- Which branch makes the most money?
SELECT branch, city,
       COUNT(*) AS transactions,
       ROUND(SUM(total), 2) AS revenue
FROM sales
GROUP BY branch, city
ORDER BY revenue DESC;

-- Which product line sells best?
SELECT product_line,
       SUM(quantity) AS units_sold,
       ROUND(SUM(total), 2) AS revenue
FROM sales
GROUP BY product_line
ORDER BY revenue DESC;

-- How do sales change by hour of the day?
SELECT EXTRACT(HOUR FROM sale_time) AS hour,
       COUNT(*) AS transactions,
       ROUND(SUM(total), 2) AS revenue
FROM sales
GROUP BY hour
ORDER BY hour;

-- Do members spend more than normal customers?
SELECT customer_type,
       COUNT(*) AS transactions,
       ROUND(AVG(total), 2) AS avg_sale
FROM sales
GROUP BY customer_type;

-- What is the top product line in each branch?
WITH product_revenue AS (
    SELECT branch, product_line, SUM(total) AS revenue
    FROM sales
    GROUP BY branch, product_line
),
ranked AS (
    SELECT *,
           RANK() OVER (PARTITION BY branch ORDER BY revenue DESC) AS position
    FROM product_revenue
)
SELECT branch, product_line, ROUND(revenue, 2) AS revenue
FROM ranked
WHERE position = 1;