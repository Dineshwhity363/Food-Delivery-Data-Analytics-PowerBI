# Food Delivery Data Analytics – Power BI Dashboard

An end-to-end data analytics project on food delivery orders. I cleaned the data with Excel, Python (Pandas) and Power Query, analyzed it with Oracle SQL, and built a 3-page interactive Power BI dashboard with 20+ DAX measures.

## Business Problem

A food delivery company wants to answer these questions:
- How many orders are delivered and how many are cancelled?
- How much revenue comes from delivered orders?
- Which restaurants, cities and cuisines perform best?
- How fast are deliveries, and which delivery partners are slow?

## Tools Used

| Tool | Used For |
|---|---|
| Excel | Data checking and cleaning |
| Python (Pandas) | Data cleaning and transformation |
| Oracle SQL | Querying and analyzing the data |
| Power Query | Data transformation (ETL) |
| Power BI + DAX | Data model, KPIs and dashboard |

## Dataset

5 tables: `customers`, `restaurants`, `orders`, `delivery`, `payments`

- 10,000 orders
- 2,000 customers
- 100 restaurants
- Order dates: 1 Jan 2025 to 31 Dec 2025

## Dashboard Pages

### 1. Executive Overview
KPIs: Total Orders, Delivered Revenue, Average Order Value, Delivery Ratio, Cancellation Ratio, Cancelled Orders. Charts: Monthly Delivered Revenue, Order Status Distribution, Top 5 Restaurants by Delivered Revenue.

![Executive Overview](Screenshots/01_Executive_Overview.png)

### 2. Customer & Restaurant Analysis
KPIs: Total Unique Customers, Total Unique Restaurants, Average Restaurant Rating, Orders per Customer. Charts: Customers by City, Restaurants by Cuisine, Top Customers by Number of Orders.

![Customer and Restaurant Analysis](Screenshots/02_Customer_Restaurant_Analysis.png)

### 3. Delivery Performance
KPIs: Total Orders, Delivered Orders, Average Delivery Time, Delivery Ratio. Charts: Delivery Count by Delivery Time, Top 10 Slowest Delivery Partners, Monthly Average Delivery Time.

![Delivery Performance](Screenshots/03_Delivery_Performance.png)

## Key Insights

- Delivered revenue is ₹5.73M with an average order value of ₹660.69.
- 86.68% of orders are delivered and 9.54% (954 orders) are cancelled.
- Urban Hub 051 is the top restaurant by delivered revenue (about ₹75K).
- Kolkata has the most customers (267) and South Indian has the most restaurants (15).
- Average delivery time is 51.78 minutes. March is the slowest month (53.5 min) and May is the fastest (50.1 min).
- DP031 is the slowest delivery partner with about 60 minutes on average.

## SQL Queries

The file `SQL/food_delivery_queries.sql` has queries on joins, aggregate functions, GROUP BY, CASE statements and KPI calculations, such as Delivered Revenue, Average Order Value and orders by status.

## Project Structure

```
Food-Delivery-Data-Analytics-PowerBI
├── README.md
├── Food_Delivery_Data_Analytics.pbix
├── Data-CSV
├── Cleaned_CSV_Files
├── PYTHON-Pandas
│   └── Food_Delivery_Data_Analytics.ipynb
├── SQL
│   └── food_delivery_queries.sql
└── Screenshots
    ├── 01_Executive_Overview.png
    ├── 02_Customer_Restaurant_Analysis.png
    └── 03_Delivery_Performance.png
```

## How to Use

1. Download the repository.
2. Open `Food_Delivery_Data_Analytics.pbix` in Power BI Desktop.
3. If Power BI asks for the data source, point it to the CSV files in the `Data-CSV` folder.

## Author

**Dineshkumar T**

- LinkedIn: [linkedin.com/in/dineshkumar-t-353a79128](https://www.linkedin.com/in/dineshkumar-t-353a79128)
- GitHub: [github.com/Dineshwhity363](https://github.com/Dineshwhity363)
