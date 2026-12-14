# Pizza Hut Sales Analysis

## Project Overview
This project analyzes Pizza Hut sales data using MySQL to explore order patterns, product performance, sales trends, and revenue.

## Project Objectives
- Analyze total orders and sales revenue.
- Identify the most popular pizza sizes and types.
- Analyze category-wise pizza sales.
- Understand hourly and daily ordering patterns.
- Evaluate revenue contribution by pizza category.
- Identify top-performing pizzas based on revenue.

## Dataset
The project uses four CSV datasets:

| File | Description |
|---|---|
| orders.csv | Order dates and times |
| order_details.csv | Pizza items and quantities in each order |
| pizzas.csv | Pizza sizes and prices |
| pizza_types.csv | Pizza names, categories, and ingredients |

## Database Structure
Four tables are used:
- orders
- order_details
- pizzas
- pizza_types

## SQL Analysis
The project includes 13 business analysis questions covering:

1. Total number of orders
2. Total sales revenue
3. Highest-priced pizza
4. Most common pizza size
5. Top 5 most ordered pizza types
6. Category-wise pizza quantities
7. Hourly order distribution
8. Category-wise pizza type distribution
9. Average pizzas ordered per day
10. Top 3 pizzas by revenue
11. Category-wise revenue contribution
12. Cumulative revenue over time
13. Top 3 pizzas by revenue within each category

## SQL Concepts Used
- SELECT, WHERE, ORDER BY, GROUP BY
- Aggregate Functions
- INNER JOIN
- Subqueries
- Window Functions
- RANK()
- Date and Time Functions
- Revenue and Percentage Calculations

## Project Structure
```text
Pizza-Hut-Sales-Analysis/
├── Raw_data/
│   ├── orders.csv
│   ├── order_details.csv
│   ├── pizzas.csv
│   └── pizza_types.csv
└── sql_query/
    ├── Pizza_Hut_Database.sql
    └── query.sql
```

## Tools Used
- MySQL
- MySQL Workbench
- SQL

