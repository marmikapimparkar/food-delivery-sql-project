CREATE TABLE Delivery_Orders (
    order_id INT PRIMARY KEY,
    distance_km DECIMAL(6,2),
    weather_condition VARCHAR(20),
    traffic_level VARCHAR(10),
    time_of_day VARCHAR(15),
    vehicle_type VARCHAR(15),
    prep_time_minutes INT,
    courier_experience_years DECIMAL(3,1),
    delivery_time_minutes INT
);
### 1. Total Orders
```sql
SELECT COUNT(*) AS total_orders FROM Delivery_Orders;