-- MySQL Database Schema
-- Creates the gans database and its tables:
-- cities, population, weather, cities_airport, and flights.
-- Defines primary keys and foreign key relationships.

-- Drop the database if it already exists
DROP DATABASE IF EXISTS gans;        

-- Create and select the database
CREATE DATABASE gans;
USE gans;

-- 1. Cities Table
-- Stores city names, countries, and geographic coordinates.
CREATE TABLE cities (
    city_id INT AUTO_INCREMENT,                   
    city VARCHAR(255) NOT NULL,  
    country VARCHAR(255) NOT NULL,
    latitude FLOAT NOT NULL,
    longitude FLOAT NOT NULL,
    PRIMARY KEY (city_id, city)                   
);


-- 2. Population Table
-- Stores population figures and their retrieval dates.
CREATE TABLE population (
    city_id INT NOT NULL,
    population INT NOT NULL,                        
    timestamp_population DATE NOT NULL,               
    PRIMARY KEY (city_id, timestamp_population),      
    FOREIGN KEY (city_id) REFERENCES cities(city_id)  
);


-- 3. Weather Table
-- Stores weather forecasts and related measurements for each city.
CREATE TABLE weather (
  weather_entry_id INT AUTO_INCREMENT NOT NULL,
  city_id INT NOT NULL,
  forecast_time DATETIME NOT NULL,
  temperature FLOAT,
  forecast VARCHAR(55),
  rain_in_last_3h FLOAT,
  wind_speed FLOAT,
  data_retrieved_at DATETIME(6) NOT NULL,
  PRIMARY Key (weather_entry_id),
  FOREIGN KEY (city_id) REFERENCES cities(city_id) 
);


-- 4. Cities_Airport Table
-- Links cities to their associated airports using ICAO codes.
CREATE TABLE cities_airport (
  city_id INT NOT NULL,
  icao VARCHAR(55) NOT NULL,
  PRIMARY Key (icao),
  FOREIGN KEY (city_id) REFERENCES cities(city_id) 
);


-- 5. Flights Table
-- Stores flight information for registered arrival airports.
CREATE TABLE flights (
    flight_id INT AUTO_INCREMENT,
    arrival_icao VARCHAR(55),                        
    departure_icao VARCHAR(55), 
    scheduled_arrival_time VARCHAR(55),  
    flight_number VARCHAR(55),
    data_retrieved_at DATE NOT NULL,
    PRIMARY KEY (flight_id),     
    FOREIGN KEY (arrival_icao) REFERENCES cities_airport(icao)  
);