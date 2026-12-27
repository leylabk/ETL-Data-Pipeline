# ETL Data Pipeline

## Project Overview

I developed a data pipeline for **Gans, an e-scooter sharing startup**, as part of a business case study.

The business goal was to build a data foundation to support future scooter demand analysis. Factors such as population, weather conditions, and tourist activity can influence where and when people use e-scooters.

To support this goal, I designed and implemented a data pipeline that collects information from multiple sources, integrates and transforms the data, stores it in a relational MySQL database, and automates recurring data updates using Google Cloud Platform (GCP).

## Data Pipeline

The project combines three main components:

1. **Data Collection:** Web scraping with Python and BeautifulSoup to collect city information, coordinates and population data from Wikipedia. External APIs provide airport information, flight arrivals, and weather forecasts.
2. **Data Integration & Storage:** A relational MySQL database with five interconnected tables. City records serve as reference data to connect population, airport, flight, and weather information.
3. **Cloud Automation:** Google Cloud Run Functions, triggered daily by Cloud Scheduler at 12:00 PM (Europe/Berlin), retrieve flight and weather data from external APIs, transform the results using Pandas, and store the updates in MySQL.

## ETL Workflow

- **Extract:** Collect city and population data through web scraping and retrieve airport, flight, and weather information through external APIs.
- **Transform:** Process and structure the collected data using Python and Pandas.
- **Load:** Store the data in the corresponding MySQL tables, with city records providing the reference for related datasets.

Flight arrivals can also serve as an indicator of travel and tourist activity, while weather forecasts and population data provide additional context for future scooter demand analysis.

## Database Structure

| Table | Data |
|---|---|
| `cities` | City names, countries, and coordinates |
| `population` | City population figures |
| `cities_airport` | City-to-airport relationships |
| `flights` | Flight arrival information |
| `weather` | Weather forecast data |

Primary and foreign keys define relationships between the tables.

## Technologies

- **Programming & Data Processing:** Python, Pandas, BeautifulSoup, Requests, SQLAlchemy
- **Database:** MySQL
- **APIs:** AeroDataBox (RapidAPI), OpenWeather
- **Cloud & Automation:** Google Cloud Platform, Cloud Run Functions, Cloud Scheduler

## Project Files

| File | Description |
|---|---|
| `City_Data_Collection_and_Airport_Association.ipynb` | Web scraping, city and population data collection, and airport association. |
| `GCP_Cloud_Run_Flight_Weather_Pipeline.ipynb` | Automated flight and weather data ingestion using GCP. |
| `MySQL_Database_Schema.sql` | Database creation and table relationships. |

## Database Schema & Implementation

[View MySQL Database Schema (PDF)](images/gans_schema.pdf)

## Cloud Infrastructure & Automation

- [Cloud Scheduler – Scheduled Pipeline Execution](images/Cloud_Scheduler.png)
- [Cloud Run – Weather Data Ingestion Function](images/Cloud_Run_Function_Weather.png)

## Data Storage

- [Weather Forecast Data Stored in MySQL](images/Data_in_MySQL.png)
- [Flights Data Stored in MySQL](images/Data_in_MySQL_flights.png)

## Project Story

For more context on the business case, development process, and lessons learned:

[Data Pipelines on the Cloud: Learning to Build the Data Before Analyzing It – Medium](https://medium.com/@leylabakacak/data-pipelines-on-the-cloud-learning-to-build-the-data-before-analyzing-it-d58e9c65a1ad)
