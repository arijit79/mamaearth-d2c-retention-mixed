-- Mamaearth D2C Retention and Channel Mix Analysis
-- Dialect: SQLite syntax shown, portable to MySQL with date functions adjusted.

-- 01_total_by_product_line
SELECT product_line, COUNT(*) AS records, ROUND(SUM(order_value_inr),2) AS total_value, ROUND(AVG(order_value_inr),2) AS avg_value FROM records GROUP BY product_line ORDER BY total_value DESC;

-- 02_flag_rate_by_product_line
SELECT product_line, ROUND(AVG(second_order_placed)*100,2) AS flag_rate_pct FROM records GROUP BY product_line ORDER BY flag_rate_pct DESC;

-- 03_total_by_acquisition_channel
SELECT acquisition_channel, COUNT(*) AS records, ROUND(SUM(order_value_inr),2) AS total_value FROM records GROUP BY acquisition_channel ORDER BY total_value DESC;

-- 04_monthly_trend
SELECT substr(date,1,7) AS month, COUNT(*) AS records, ROUND(SUM(order_value_inr),2) AS total_value, ROUND(AVG(second_order_placed)*100,2) AS flag_rate_pct FROM records GROUP BY month ORDER BY month;

-- 05_rank_product_line
SELECT product_line, ROUND(SUM(order_value_inr),2) AS total_value, RANK() OVER (ORDER BY SUM(order_value_inr) DESC) AS value_rank FROM records GROUP BY product_line;

-- 06_secondary_bands
SELECT CASE WHEN days_between_orders < 75.6 THEN 'Low' WHEN days_between_orders < 110.5 THEN 'Mid' ELSE 'High' END AS band, COUNT(*) AS records, ROUND(AVG(second_order_placed)*100,2) AS flag_rate_pct, ROUND(AVG(order_value_inr),2) AS avg_value FROM records GROUP BY band;

