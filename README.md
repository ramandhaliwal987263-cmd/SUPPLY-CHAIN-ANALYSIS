# 🚚 Supply Chain Analytics & ETL Pipeline

An end-to-end **Supply Chain Analytics and ETL Pipeline** built using **Python, Pandas, SQL, MySQL, and Power BI** to transform raw supply-chain data into meaningful business insights.

The project focuses on **data cleaning, transformation, validation, SQL-based analysis, and interactive business intelligence dashboards** for analyzing inventory, logistics, orders, and operational performance.

---

## 📌 Project Overview

Supply-chain operations generate large amounts of data across orders, products, inventory, warehouses, suppliers, and deliveries.

This project builds a complete analytics pipeline that:

* Cleans and prepares raw supply-chain data
* Performs data transformation and validation
* Loads processed data into MySQL
* Uses SQL for business and operational analysis
* Calculates important supply-chain KPIs
* Identifies inventory and logistics issues
* Creates interactive Power BI dashboards
* Provides insights to support data-driven decision making

---

## 🏗️ Project Architecture

```text
                    RAW DATA
                       │
                       ▼
              ┌─────────────────┐
              │ Python / Pandas │
              │                 │
              │ Data Cleaning   │
              │ Transformation  │
              │ Validation      │
              └────────┬────────┘
                       │
                       ▼
                 ┌───────────┐
                 │   MySQL   │
                 │ Database  │
                 └─────┬─────┘
                       │
                       ▼
                ┌──────────────┐
                │ SQL Analysis │
                │              │
                │ Orders       │
                │ Inventory    │
                │ Logistics    │
                │ Suppliers    │
                └──────┬───────┘
                       │
                       ▼
                ┌──────────────┐
                │   Power BI   │
                │   Dashboard  │
                └──────┬───────┘
                       │
                       ▼
              BUSINESS INSIGHTS
```

---

# 🛠️ Technologies Used

| Technology           | Purpose                                 |
| -------------------- | --------------------------------------- |
| **Python**           | Data processing and ETL                 |
| **Pandas**           | Data cleaning and transformation        |
| **NumPy**            | Numerical operations                    |
| **MySQL**            | Database storage and SQL analysis       |
| **SQL**              | Business and operational analysis       |
| **Power BI**         | Interactive dashboards                  |
| **Excel**            | Data inspection and supporting analysis |
| **Jupyter Notebook** | Data exploration                        |
| **Git & GitHub**     | Version control and project management  |

---

# 🔄 ETL Pipeline

## 1. Extract

Raw supply-chain data is loaded into Python using Pandas.

```python
import pandas as pd

df = pd.read_csv("supply_chain.csv")

print(df.head())
print(df.shape)
```

---

## 2. Transform

The raw data is cleaned and transformed.

Major transformation activities include:

* Handling missing values
* Removing duplicate records
* Correcting data types
* Standardizing categorical values
* Converting date columns
* Creating calculated fields
* Validating numerical values
* Preparing data for database loading

Example:

```python
df['order_date'] = pd.to_datetime(df['order_date'])

df['revenue'] = (
    df['quantity'] *
    df['unit_price']
)
```

---

## 3. Validate

Data-quality checks are performed before loading the data into MySQL.

Examples:

* Missing-value checks
* Duplicate checks
* Invalid date checks
* Negative quantity checks
* Invalid price checks
* Referential consistency checks

---

## 4. Load

The cleaned dataset is loaded into MySQL for structured storage and analysis.

```text
Python / Pandas
       ↓
Clean Dataset
       ↓
MySQL Database
       ↓
SQL Analysis
```

---

# 🗄️ Database Analysis

SQL is used to analyze different aspects of supply-chain performance.

## 📦 Order Analysis

The project analyzes:

* Total orders
* Orders by status
* Cancelled orders
* Cancellation rate
* Monthly order trends
* Order performance

Example KPI:

```sql
SELECT
    COUNT(DISTINCT order_id) AS total_orders
FROM supply_chain;
```

---

# 💰 Revenue Analysis

Revenue is analyzed across:

* Products
* Categories
* Regions
* Warehouses
* Time periods

Example:

```sql
SELECT
    category,
    SUM(quantity * unit_price) AS revenue
FROM supply_chain
GROUP BY category
ORDER BY revenue DESC;
```

---

# 📦 Inventory Analysis

Inventory analysis focuses on:

* Total inventory value
* Stock levels
* Reorder requirements
* Warehouse inventory
* Products requiring restocking

Example:

```sql
SELECT
    product_id,
    product_name,
    warehouse,
    stock_quantity,
    reorder_level
FROM inventory
WHERE stock_quantity < reorder_level;
```

This helps identify products that may be at risk of stockouts.

---

# 🚚 Logistics Analysis

Logistics performance is analyzed using:

* Average delivery time
* On-time delivery percentage
* Late delivery percentage
* Delivery status
* Warehouse delivery performance
* Supplier delivery performance

Example:

```sql
SELECT
    ROUND(
        AVG(
            DATEDIFF(
                delivery_date,
                shipping_date
            )
        ),
        2
    ) AS avg_delivery_days
FROM supply_chain;
```

---

# 🏭 Warehouse Analysis

Warehouse-level performance is compared using:

* Order volume
* Revenue
* On-time delivery rate
* Late delivery rate
* Average delivery time

This helps identify warehouses that may be causing operational delays.

---

# 🤝 Supplier Analysis

Supplier performance is evaluated based on:

* Number of orders
* Revenue generated
* Average delivery time
* Delivery performance

This allows suppliers to be compared based on operational efficiency.

---

# 🌎 Regional Analysis

The project analyzes:

* Orders by region
* Revenue by region
* Regional performance

This helps identify high-performing and under-performing regions.

---

# 📊 Key KPIs

The Power BI dashboard focuses on important operational KPIs such as:

* **Total Orders**
* **Total Revenue**
* **Total Products**
* **Total Customers**
* **Total Quantity Sold**
* **Average Order Value**
* **Inventory Value**
* **On-Time Delivery %**
* **Late Delivery %**
* **Cancellation Rate**
* **Average Delivery Time**

---

# 📈 Power BI Dashboard

The processed data is connected to Power BI to create an interactive dashboard.

### Dashboard Components

**KPI Cards**

* Total Revenue
* Total Orders
* Average Order Value
* On-Time Delivery %
* Inventory Value

**Charts**

* Monthly Revenue Trend
* Monthly Order Trend
* Revenue by Category
* Revenue by Region
* Warehouse Performance
* Supplier Performance
* Delivery Status

**Filters**

* Date
* Region
* Warehouse
* Category
* Supplier
* Product

---

# 🧠 Advanced SQL Analysis

The project also uses advanced SQL techniques including:

* Common Table Expressions (CTEs)
* Window Functions
* `RANK()`
* `LAG()`
* Conditional Aggregation
* Subqueries
* Date Functions
* `CASE WHEN`
* Aggregations

Example:

```sql
SELECT
    product_id,
    product_name,
    SUM(quantity * unit_price) AS revenue,

    RANK() OVER (
        ORDER BY
        SUM(quantity * unit_price) DESC
    ) AS revenue_rank

FROM supply_chain

GROUP BY
    product_id,
    product_name;
```

---

# 📁 Project Structure

```text
Supply-Chain-Analytics/
│
├── data/
│   ├── raw/
│   │   └── supply_chain.csv
│   │
│   └── processed/
│       └── cleaned_supply_chain.csv
│
├── notebooks/
│   └── supply_chain_eda.ipynb
│
├── python/
│   └── etl_pipeline.py
│
├── sql/
│   └── supply_chain_analysis.sql
│
├── powerbi/
│   └── supply_chain_dashboard.pbix
│
├── screenshots/
│   └── dashboard.png
│
├── README.md
│
└── requirements.txt
```

---

# 🔍 Business Questions Answered

The project answers questions such as:

1. What is the total revenue generated?
2. How many orders were placed?
3. Which products generate the most revenue?
4. Which categories perform best?
5. Which regions generate the highest revenue?
6. What is the monthly revenue trend?
7. What percentage of orders are cancelled?
8. What percentage of deliveries are late?
9. What is the average delivery time?
10. Which warehouse has the best delivery performance?
11. Which warehouse has the highest late-delivery rate?
12. Which suppliers have the best delivery performance?
13. Which products need immediate restocking?
14. Which products have the highest inventory value?
15. How is revenue changing month over month?

---

# 💡 Business Insights

The analysis is designed to identify actionable operational insights such as:

* High-performing products and categories
* High-revenue regions
* Warehouses with delivery issues
* Suppliers with longer delivery times
* Products approaching stockout levels
* Trends in order volume and revenue
* Areas where logistics performance can be improved

---

# 🎯 Project Outcome

This project demonstrates an end-to-end analytics workflow:

```text
Raw Data
   ↓
Data Cleaning
   ↓
Data Transformation
   ↓
Data Validation
   ↓
MySQL
   ↓
SQL Analysis
   ↓
KPI Calculation
   ↓
Power BI
   ↓
Business Insights
```

It demonstrates practical skills in:

* **ETL**
* **Data Cleaning**
* **Data Transformation**
* **Data Validation**
* **SQL**
* **MySQL**
* **Python**
* **Pandas**
* **Exploratory Data Analysis**
* **Data Modeling**
* **Power BI**
* **Business Intelligence**

---

# 🚀 Future Improvements

Potential extensions include:

* Automating the ETL pipeline
* Adding real-time supply-chain data
* Implementing predictive demand forecasting
* Building inventory forecasting models
* Adding supplier risk scoring
* Creating automated Power BI refreshes
* Deploying the pipeline to the cloud

---

# 👩‍💻 Author

**Ramandeep Kaur**

B.Tech — Chemical Engineering
Dr. B. R. Ambedkar National Institute of Technology, Jalandhar

**Skills:** Python • SQL • MySQL • Pandas • Power BI • Tableau • Excel • ETL • Data Analytics

---

## ⭐ Project Summary

**Supply Chain Analytics & ETL Pipeline** is an end-to-end data analytics project that transforms raw supply-chain data into structured information, performs SQL-based operational analysis, and presents business insights through interactive Power BI dashboards.
