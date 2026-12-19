# Retail Sales & Business Analytics

## Project Overview

This project focuses on designing a relational retail sales database and using SQL Server to analyse sales performance, customer purchasing behaviour, product revenue and business activity.

The project simulates a retail business environment where data is used to generate meaningful insights that can support business decision-making.

## Objectives

- Design and implement a relational database.
- Create relationships between customers, products, orders and order details.
- Insert and manage sample retail transaction data.
- Use SQL queries to analyse sales and revenue.
- Identify customer purchasing patterns.
- Perform basic data quality checks.
- Apply data integrity constraints.

## Technologies Used

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- SQL

## Database Design

The database consists of four related tables:

| Table | Description |
|---|---|
| Customers | Stores customer information. |
| Products | Stores product details, categories and prices. |
| Orders | Records customer orders and order dates. |
| OrderDetails | Stores individual products, quantities and transaction prices for each order. |

### Entity Relationship Diagram (ERD)

The diagram below illustrates the structure of the Retail Sales Database, showing the four tables,
their attributes, primary keys, foreign keys, and relationships.

![Retail Sales Database ERD](Documentation/Database-ERD.png)

### Database Relationships

- Customers → Orders: One-to-Many
- Orders → OrderDetails: One-to-Many
- Products → OrderDetails: One-to-Many

Primary keys and foreign keys are used to maintain relationships and referential integrity.

## Business Analysis

The project includes SQL queries for:

1. Displaying product information and prices.
2. Generating a detailed sales overview.
3. Calculating total revenue.
4. Analysing revenue by product.
5. Analysing revenue by customer.
6. Analysing revenue by city.
7. Reviewing monthly sales performance.
8. Identifying best-selling products by quantity.
9. Analysing revenue by product category.
10. Identifying customers who have not placed orders.

## Data Quality and Validation

Data quality measures include:

- Identifying customers without recorded orders using LEFT JOIN and IS NULL.
- Applying CHECK constraints to prevent invalid quantities and negative prices.
- Validating record counts across all four database tables.

## Sample Dataset

The project uses synthetic sample data consisting of:

- 5 customers
- 5 products
- 5 orders
- 6 order detail records

The sample transactions are dated December 2026.

## Key Business Findings

Based on the sample dataset:

- Total recorded revenue: R17,350.00.
- Electronics generated the highest category revenue.
- Laptop sales generated the highest revenue by individual product.
- Mouse was the best-selling product by quantity.
- Polokwane generated the highest recorded revenue by customer city.
- One registered customer had no recorded orders.

These findings apply only to the sample dataset and should not be interpreted as actual retail market trends.

## Project Structure
## Project Structure

```text
Retail-Sales-and-Business-Analytics/
│
├── README.md
│
├── SQL/
│   └── RetailSalesDB.sql
│
├── Documentation/
│   └── Database-ERD.png
│
├── .gitattributes
└── .gitignore

## How to Run the Project

1. Install Microsoft SQL Server and SQL Server Management Studio.
2. Open the SQL script in SSMS.
3. Execute the database creation and table creation statements.
4. Execute the sample data insertion statements.
5. Run the analytical queries to explore the results.

Note: The script is intended for an initial setup. It should not be executed repeatedly against an already populated database without resetting or preparing the database first.

## Project Purpose

This project was developed as part of my practical learning journey in SQL, database development and data analytics, with a broader interest in building skills towards a career in Data Engineering.