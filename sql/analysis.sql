-- Each named query can be run independently in SQLite 3.25+ or MySQL 8+ (with date adaptations).
-- Revenue is net of discounts; refunded orders contribute zero. One row per order line.
-- name: monthly_revenue
WITH monthly AS (
  SELECT substr(order_date,1,7) AS month,
         ROUND(SUM(quantity*unit_price*(1-discount)),2) AS revenue,
         COUNT(DISTINCT order_id) AS orders
  FROM sales WHERE status='Completed' GROUP BY substr(order_date,1,7)
)
SELECT month,revenue,orders,LAG(revenue) OVER(ORDER BY month) AS prior_revenue,
 ROUND(100.0*(revenue-LAG(revenue) OVER(ORDER BY month))/NULLIF(LAG(revenue) OVER(ORDER BY month),0),2) AS mom_pct
FROM monthly ORDER BY month;
-- name: category_rank
WITH totals AS (
 SELECT region, category, ROUND(SUM(quantity*unit_price*(1-discount)),2) AS revenue
 FROM sales WHERE status='Completed' GROUP BY region,category
)
SELECT *,DENSE_RANK() OVER(PARTITION BY region ORDER BY revenue DESC) AS revenue_rank
FROM totals ORDER BY region,revenue_rank,category;
-- name: customer_repeat
WITH customer_orders AS (
 SELECT customer_id,COUNT(DISTINCT order_id) AS orders
 FROM sales WHERE status='Completed' GROUP BY customer_id
)
SELECT COUNT(*) AS active_customers,SUM(CASE WHEN orders>1 THEN 1 ELSE 0 END) AS repeat_customers,
 ROUND(100.0*SUM(CASE WHEN orders>1 THEN 1 ELSE 0 END)/NULLIF(COUNT(*),0),2) AS repeat_rate_pct
FROM customer_orders;
-- name: category_profit
SELECT category,ROUND(SUM(quantity*unit_price*(1-discount)),2) AS revenue,
 ROUND(SUM(quantity*(unit_price*(1-discount)-unit_cost)),2) AS gross_profit,
 ROUND(100.0*SUM(quantity*(unit_price*(1-discount)-unit_cost))/NULLIF(SUM(quantity*unit_price*(1-discount)),0),2) AS margin_pct
FROM sales WHERE status='Completed' GROUP BY category ORDER BY gross_profit DESC;
-- name: regional_aov
SELECT region,COUNT(DISTINCT order_id) AS orders,ROUND(SUM(quantity*unit_price*(1-discount)),2) AS revenue,
 ROUND(SUM(quantity*unit_price*(1-discount))/NULLIF(COUNT(DISTINCT order_id),0),2) AS avg_order_value
FROM sales WHERE status='Completed' GROUP BY region ORDER BY revenue DESC;
