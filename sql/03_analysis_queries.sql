-- Weather impact on delivery time
SELECT weather_condition, ROUND(AVG(delivery_time_minutes),2) AS avg_delivery_time
FROM Delivery_Orders
GROUP BY weather_condition
ORDER BY avg_delivery_time DESC;

-- Traffic effect on delivery time
SELECT traffic_level, ROUND(AVG(delivery_time_minutes),2) AS avg_delivery_time
FROM Delivery_Orders
GROUP BY traffic_level
ORDER BY avg_delivery_time DESC;

-- Courier experience vs delivery time
SELECT courier_experience_years, ROUND(AVG(delivery_time_minutes),2) AS avg_delivery_time
FROM Delivery_Orders
GROUP BY courier_experience_years
ORDER BY courier_experience_years;

-- Delivery time by time of day
SELECT time_of_day, ROUND(AVG(delivery_time_minutes),2) AS avg_delivery_time
FROM Delivery_Orders
GROUP BY time_of_day
ORDER BY avg_delivery_time DESC;
