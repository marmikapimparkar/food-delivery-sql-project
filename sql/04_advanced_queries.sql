-- Delivery time by distance ranges
SELECT 
    CASE 
        WHEN distance_km <= 5 THEN '0-5 km'
        WHEN distance_km <= 10 THEN '6-10 km'
        WHEN distance_km <= 15 THEN '11-15 km'
        ELSE '16+ km'
    END AS distance_range,
    ROUND(AVG(delivery_time_minutes),2) AS avg_delivery_time
FROM Delivery_Orders
GROUP BY distance_range
ORDER BY distance_range;

-- Best vehicle per weather condition
SELECT weather_condition, vehicle_type, ROUND(AVG(delivery_time_minutes),2) AS avg_delivery_time
FROM Delivery_Orders
GROUP BY weather_condition, vehicle_type
ORDER BY weather_condition, avg_delivery_time ASC;

-- Outlier detection (very long deliveries)
SELECT order_id, distance_km, delivery_time_minutes, vehicle_type, weather_condition
FROM Delivery_Orders
WHERE delivery_time_minutes > 120
ORDER BY delivery_time_minutes DESC;

-- Prep time vs delivery time correlation
SELECT prep_time_minutes, ROUND(AVG(delivery_time_minutes),2) AS avg_delivery_time
FROM Delivery_Orders
GROUP BY prep_time_minutes
ORDER BY prep_time_minutes;
