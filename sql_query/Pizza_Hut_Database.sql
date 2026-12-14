/*
   PROJECT       : Pizza Hut Sales Analysis
   DOMAIN        : Sales Analytics
   DATABASE      : MySQL
   PROJECT TYPE  : SQL Data Analysis

   ----------------------------------------------------------------
   PROJECT OVERVIEW
   ----------------------------------------------------------------
   This project focuses on analyzing Pizza Hut sales data using SQL
   to identify sales trends, customer ordering patterns, product
   performance, and revenue insights.

   The analysis uses four relational datasets:
   1. Orders
   2. Order Details
   3. Pizzas
   4. Pizza Types

   ----------------------------------------------------------------
   PROJECT OBJECTIVES
   ----------------------------------------------------------------
   - Analyze overall order volume and sales revenue.
   - Identify popular pizza sizes and product categories.
   - Evaluate pizza performance based on quantity and revenue.
   - Understand hourly and daily ordering trends.
   - Calculate category-wise revenue contributions.
   - Apply advanced SQL concepts for business analysis.

   ----------------------------------------------------------------
   EXECUTION WORKFLOW
   ----------------------------------------------------------------
   1. Create the project database.
   2. Create the four database tables.
   3. Import the corresponding CSV datasets into each table.
   4. Execute the 13 business analysis queries.
   5. Review query outputs to identify meaningful business insights.

   CSV-to-table mapping:
   orders.csv        -> orders
   order_details.csv -> order_details
   pizzas.csv        -> pizzas
   pizza_types.csv   -> pizza_types

   Note:
   Database and table creation are handled through this script.
   CSV data import must be performed separately in MySQL Workbench.

   ----------------------------------------------------------------
   SQL CONCEPTS USED
   ----------------------------------------------------------------
   - SELECT, WHERE, ORDER BY and GROUP BY
   - Aggregate Functions
   - INNER JOIN
   - Subqueries
   - Window Functions
   - RANK()
   - Date and Time Functions
   - Revenue and Percentage Calculations
*/
  

CREATE DATABASE IF NOT EXISTS pizzahut_analysis;
USE pizzahut_analysis;


## SECTION 1: CREATE TABLES


-- 1. Orders table
 CREATE TABLE IF NOT EXISTS orders (
     order_id INT NOT NULL,
     order_date DATE NOT NULL,
     order_time TIME NOT NULL,
     PRIMARY KEY (order_id)
 ); 

 -- 2. Order details table
 CREATE TABLE IF NOT EXISTS order_details (
     order_details_id INT NOT NULL,
     order_id INT NOT NULL,
     pizza_id TEXT NOT NULL,
     quantity INT NOT NULL,
     PRIMARY KEY (order_details_id)
 ); 

 -- 3. Pizza types table
 CREATE TABLE IF NOT EXISTS pizza_types (
     pizza_type_id TEXT,
     name TEXT,
    category TEXT,
     ingredients TEXT
 ); 

 -- 4. Pizzas table
 CREATE TABLE IF NOT EXISTS pizzas (
     pizza_id TEXT,
     pizza_type_id TEXT,
     size TEXT,
    price DOUBLE DEFAULT NULL
); 

