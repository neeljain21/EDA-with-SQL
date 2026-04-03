USE DataWarehouseAnalytics;

-- 1. Margin analysis by subcategory
-- comparing average cost vs average selling price to see where markup is highest
SELECT
    p.subcategory,
    ROUND(AVG(CAST(p.cost AS FLOAT)), 2) AS avg_cost,
    ROUND(AVG(CAST(f.price AS FLOAT)), 2) AS avg_selling_price,
    ROUND(AVG(CAST(f.price AS FLOAT)) - AVG(CAST(p.cost AS FLOAT)), 2) AS avg_margin,
    ROUND(
        ((AVG(CAST(f.price AS FLOAT)) - AVG(CAST(p.cost AS FLOAT))) / NULLIF(AVG(CAST(p.cost AS FLOAT)), 0)) * 100,
        1
    ) AS margin_pct
FROM gold.fact_sales f
LEFT JOIN gold.dim_products p ON f.product_key = p.product_key
GROUP BY p.subcategory
ORDER BY margin_pct DESC;


-- 2. Purchase frequency distribution
-- how many customers placed 1 order vs 2 vs 3+ etc.
SELECT
    order_count,
    COUNT(customer_key) AS num_customers
FROM (
    SELECT customer_key, COUNT(DISTINCT order_number) AS order_count
    FROM gold.fact_sales
    GROUP BY customer_key
) t
GROUP BY order_count
ORDER BY order_count;


-- 3. Revenue by customer age group
-- which age brackets are driving the most sales
SELECT
    age_group,
    COUNT(DISTINCT f.customer_key) AS customers,
    SUM(f.sales_amount) AS total_revenue,
    ROUND(AVG(CAST(f.sales_amount AS FLOAT)), 0) AS avg_order_value
FROM gold.fact_sales f
LEFT JOIN (
    SELECT
        customer_key,
        CASE
            WHEN DATEDIFF(year, birthdate, GETDATE()) < 30 THEN 'Under 30'
            WHEN DATEDIFF(year, birthdate, GETDATE()) BETWEEN 30 AND 44 THEN '30-44'
            WHEN DATEDIFF(year, birthdate, GETDATE()) BETWEEN 45 AND 59 THEN '45-59'
            ELSE '60+'
        END AS age_group
    FROM gold.dim_customers
) c ON f.customer_key = c.customer_key
GROUP BY age_group
ORDER BY total_revenue DESC;
