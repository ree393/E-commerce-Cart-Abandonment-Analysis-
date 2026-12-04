CREATE DATABASE cart_project;
USE cart_project;
SELECT COUNT(*) FROM session_funnel;
SELECT SUM(Browse), SUM(Added_To_Cart), SUM(Reached_Checkout), SUM(Purchased) FROM session_funnel;
SELECT * FROM session_funnel LIMIT 5;
SELECT
  COUNT(*) AS sessions,
  SUM(Added_To_Cart) AS carts,
  SUM(Reached_Checkout) AS checkouts,
  SUM(Purchased) AS purchases,
  ROUND(100.0 * SUM(Added_To_Cart) / COUNT(*), 1) AS browse_to_cart_pct,
  ROUND(100.0 * SUM(Reached_Checkout) / SUM(Added_To_Cart), 1) AS cart_to_checkout_pct,
  ROUND(100.0 * SUM(Purchased) / SUM(Reached_Checkout), 1) AS checkout_to_purchase_pct,
  ROUND(100.0 * (SUM(Added_To_Cart) - SUM(Purchased)) / SUM(Added_To_Cart), 1) AS cart_abandonment_pct
FROM session_funnel;

SELECT
  Channel,
  COUNT(*) AS sessions,
  SUM(Purchased) AS purchases,
  ROUND(100.0 * SUM(Purchased) / COUNT(*), 1) AS conversion_pct,
  ROUND(100.0 * (SUM(Added_To_Cart) - SUM(Purchased)) / SUM(Added_To_Cart), 1) AS cart_abandon_pct,
  ROUND(SUM(Revenue) / SUM(Purchased), 0) AS avg_order_value
FROM session_funnel
GROUP BY Channel
ORDER BY conversion_pct DESC;

SELECT
  Product_Category,
  SUM(Purchased) AS orders,
  ROUND(SUM(Revenue), 0) AS total_revenue,
  ROUND(SUM(Revenue) / SUM(Purchased), 0) AS avg_order_value,
  ROUND(100.0 * SUM(Revenue) / (SELECT SUM(Revenue) FROM session_funnel), 1) AS revenue_share_pct
FROM session_funnel
GROUP BY Product_Category
ORDER BY total_revenue DESC;

SELECT
  Day_Of_Week,
  COUNT(*) AS sessions,
  SUM(Purchased) AS purchases,
  ROUND(100.0 * SUM(Purchased) / COUNT(*), 1) AS conversion_pct
FROM session_funnel
GROUP BY Day_Of_Week
ORDER BY FIELD(Day_Of_Week, 'Monday','Tuesday','Wednesday','Thursday','Friday','Saturday','Sunday');


SELECT
  Product_Category,
  SUM(Added_To_Cart) - SUM(Purchased) AS abandoned_carts,
  ROUND(SUM(Revenue) / SUM(Purchased), 0) AS avg_order_value,
  ROUND((SUM(Added_To_Cart) - SUM(Purchased)) * (SUM(Revenue) / SUM(Purchased)), 0) AS revenue_at_risk
FROM session_funnel
GROUP BY Product_Category
ORDER BY revenue_at_risk DESC;