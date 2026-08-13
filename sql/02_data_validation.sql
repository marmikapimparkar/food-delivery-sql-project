-- Total number of orders
SELECT COUNT(*) AS total_orders FROM Delivery_Orders;

-- Average delivery time
SELECT ROUND(AVG(delivery_time_minutes),2) AS avg_delivery_time FROM Delivery_Orders;

-- Orders grouped by vehicle type
SELECT vehicle_type, COUNT(*) AS order_count
FROM Delivery_Orders
GROUP BY vehicle_type
ORDER BY order_count DESC;

-- Average distance covered
SELECT ROUND(AVG(distance_km),2) AS avg_distance FROM Delivery_Orders;
