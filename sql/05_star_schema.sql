-- Fact Table
CREATE TABLE Delivery_Fact (
    order_id INT PRIMARY KEY,
    distance_km DECIMAL(6,2),
    prep_time_minutes INT,
    courier_experience_years DECIMAL(3,1),
    delivery_time_minutes INT,
    weather_id INT,
    traffic_id INT,
    time_id INT,
    vehicle_id INT,
    courier_id INT,
    FOREIGN KEY (weather_id) REFERENCES Weather_Dim(weather_id),
    FOREIGN KEY (traffic_id) REFERENCES Traffic_Dim(traffic_id),
    FOREIGN KEY (time_id) REFERENCES Time_Dim(time_id),
    FOREIGN KEY (vehicle_id) REFERENCES Vehicle_Dim(vehicle_id),
    FOREIGN KEY (courier_id) REFERENCES Courier_Dim(courier_id)
);

-- Dimension Tables

CREATE TABLE Weather_Dim (
    weather_id SERIAL PRIMARY KEY,
    weather_condition VARCHAR(20)
);

CREATE TABLE Traffic_Dim (
    traffic_id SERIAL PRIMARY KEY,
    traffic_level VARCHAR(10)
);

CREATE TABLE Time_Dim (
    time_id SERIAL PRIMARY KEY,
    time_of_day VARCHAR(15)
);

CREATE TABLE Vehicle_Dim (
    vehicle_id SERIAL PRIMARY KEY,
    vehicle_type VARCHAR(15)
);

CREATE TABLE Courier_Dim (
    courier_id SERIAL PRIMARY KEY,
    experience_years DECIMAL(3,1),
    experience_category VARCHAR(20)
);
