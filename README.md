# NYC TLC Trip Intelligence Dashboard

An end-to-end **Business Intelligence project** built using NYC Taxi & Limousine Commission (TLC) trip data.

The project transforms millions of raw taxi records into a **SQL Server Star Schema Data Warehouse** and an interactive **Power BI dashboard** for analyzing revenue, demand, trips, payments, and locations.

## Dashboard

<div align="center">

<img width="1513" height="881" alt="NYC TLC Desktop Dashboard" src="https://github.com/user-attachments/assets/d2907a4b-19d8-44bc-aaa7-425b8fa673d1" />

<br><br>

<img width="541" height="920" alt="NYC TLC Mobile Dashboard" src="https://github.com/user-attachments/assets/51b79ab0-a93a-41ac-9d26-d2742a646acf" />

</div>

## Architecture

```text
Raw TLC Data
     │
     ▼
Staging Tables
     │
     │ T-SQL ETL
     ▼
SQL Server Data Warehouse
     │
     ▼
Star Schema
     │
     ▼
Power BI
     │
     ▼
Interactive Dashboard
```

## Star Schema

The warehouse separates business dimensions from measurable trip data.

### Fact

* `FactTaxiTrips`

  * Trip distance
  * Trip duration
  * Fare
  * Tips
  * Tolls
  * Total amount
  * Speed
  * Foreign keys to dimensions

### Dimensions

* `DimDate` — Date and time attributes
* `DimLocation` — Borough, zone, and service zone
* `DimVendor` — Taxi technology providers
* `DimRateCode` — Fare/rate types
* `DimPaymentType` — Payment methods

## Key Dashboard Insights

* **$352.75M** total revenue
* **~8.66M** trips analyzed
* **$31.82** average fare
* Credit cards generated **86.55%** of transaction value
* Manhattan generated the highest revenue
* JFK trips produced high average fares through flat-rate pricing
* Demand was lowest around **4–5 AM**
* Evening hours showed the strongest trip demand

## Technology Stack

| Layer         | Technology           |
| ------------- | -------------------- |
| Database      | Microsoft SQL Server |
| Data Modeling | Star Schema          |
| Analytics     | Power BI             |
| Calculations  | DAX                  |
| Data Source   | NYC TLC Trip Records |
| Geography     | TLC Taxi Zone Lookup |

## How to Run

### 1. Set Up SQL Server

Create a database:

```sql
CREATE DATABASE StarSchemaTaxiDB;
```

Import the TLC trip data and `taxi_zone_lookup.csv` into staging tables.

### 2. Build the Warehouse

Run:

```text
build tables.sql
populate tables.sql
```

These scripts create and populate the Star Schema.

### 3. Open Power BI

In Power BI Desktop:

1. Select **Get Data → SQL Server**
2. Connect to `StarSchemaTaxiDB`
3. Load the fact and dimension tables
4. Verify the relationships
5. Open the dashboard and explore the data
