-- Oman Retail Sales Analysis (SQL)
-- Dataset: 120 synthetic retail orders, Sep-Nov 2026
-- Revenue per order = quantity * unit_price_omr

-- Q1: Which region brings in the most revenue?
SELECT region,
       SUM(quantity * unit_price_omr) AS revenue
FROM sales
GROUP BY region
ORDER BY revenue DESC;

-- Q2: Is revenue growing month to month?
SELECT substr(order_date, 1, 7) AS month,
       SUM(quantity * unit_price_omr) AS revenue
FROM sales
GROUP BY month
ORDER BY month;

-- Q3: What are the top 5 products by revenue?
SELECT product,
       SUM(quantity * unit_price_omr) AS revenue
FROM sales
GROUP BY product
ORDER BY revenue DESC
LIMIT 5;

-- Q4: What is the average order value in each region?
SELECT region,
       AVG(quantity * unit_price_omr) AS avg_order_value
FROM sales
GROUP BY region
ORDER BY avg_order_value DESC;

-- Q5: Which customers are repeat customers (more than one order)?
SELECT customer_id,
       COUNT(*) AS orders
FROM sales
GROUP BY customer_id
HAVING COUNT(*) > 1
ORDER BY orders DESC;

-- Q6: What share of total revenue does each category bring in?
SELECT category,
       SUM(quantity * unit_price_omr) AS revenue,
       SUM(quantity * unit_price_omr) * 100.0 /
         (SELECT SUM(quantity * unit_price_omr) FROM sales) AS share_pct
FROM sales
GROUP BY category
ORDER BY revenue DESC;
