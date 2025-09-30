SELECT
  YEAR(order_date) AS year,
  LPAD(MONTH(order_date),2,'0') AS month,
  SUM(COALESCE(amount,0)) AS monthly_revenue,
  COUNT(DISTINCT order_id) AS order_volume
FROM orders
GROUP BY YEAR(order_date), LPAD(MONTH(order_date),2,'0')
ORDER BY YEAR(order_date), LPAD(MONTH(order_date),2,'0');