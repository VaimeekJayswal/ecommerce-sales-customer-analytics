# E-Commerce Sales & Customer Analytics

End-to-end e-commerce analytics project built with **Oracle SQL and Power BI**.  
The project models a transactional e-commerce system, generates realistic synthetic sales data, performs advanced SQL analysis, and presents business insights through an interactive Power BI dashboard.

## Tech Stack

- Oracle SQL / PL/SQL
- Power BI
- DAX
- Power Query
- Git / GitHub

## Project Overview

The Oracle database contains a normalized relational model covering:

- Customers
- Categories
- Products
- Orders
- Order Items
- Payments
- Shipments

The dataset includes **600 customers, 120 products, 2,800 orders, and thousands of order-item transactions** across multiple years.

The generated data includes customer purchasing patterns, seasonal sales variation, product popularity, discounts, payment failures, cancellations, returns, and shipment performance.

## SQL & Analytics

The project demonstrates:

- Primary and foreign keys
- Constraints and indexes
- Multi-table JOINs
- CTEs and subqueries
- CASE expressions
- Aggregations
- Analytical/window functions
- `RANK()`
- `DENSE_RANK()`
- `LAG()`
- Running totals and moving averages
- Month-over-month revenue analysis
- Customer and product ranking
- Revenue and profitability analysis
- Payment and fulfillment analysis
- Data-quality validation

Dedicated reporting views were created in Oracle for Power BI to separate the analytics layer from the transactional schema.

## Power BI Dashboard

The Power BI model connects directly to the Oracle reporting views and includes a dedicated Calendar dimension and DAX measures.

Dashboard pages:

1. **Executive Overview**
   - Revenue
   - Orders
   - Average Order Value
   - Customers
   - Units Sold
   - Gross Profit
   - MoM Revenue Growth

2. **Customer Analytics**
   - Purchasing customers
   - Repeat customers
   - Repeat customer rate
   - Revenue by geography
   - Top customers

3. **Product Performance**
   - Revenue and gross profit
   - Category performance
   - Top products
   - Units sold

4. **Payments & Fulfillment**
   - Payment success rate
   - On-time delivery rate
   - Average delivery time
   - Returns and cancellations
   - Carrier performance

## Dashboard Preview

![Executive Overview](Screenshots/executive_overview.png)

Additional dashboards are available in the [`Screenshots`](Screenshots/) folder.

## Project Structure

```text
ecommerce-sales-customer-analytics/
├── sql/
│   ├── 01_schema.sql
│   ├── 02_indexes.sql
│   ├── 03_seed_data.sql
│   ├── 04_core_views.sql
│   ├── 05-11_analysis.sql
│   ├── 12_performance_checks.sql
│   ├── 13_powerbi_views.sql
│   └── 14_validation.sql
├── powerbi/
│   ├── ecommerce_sales_customer_analytics.pbix
│   ├── measures.dax
│   └── power_query_*.m
├── Screenshots/
└── run_all.sql
