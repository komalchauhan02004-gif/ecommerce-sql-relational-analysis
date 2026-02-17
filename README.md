# E-commerce SQL Relational Analysis

## Overview
This project demonstrates core SQL concepts using PostgreSQL through
a small e-commerce style relational database.  
The focus is on understanding table relationships, joins, aggregation,
and data analysis using clean and structured SQL queries.

## Database Schema
The project consists of the following tables:

- customers  
- orders  
- products  
- order_items  

Relationships:
- One customer can place multiple orders
- One order can contain multiple products
- Many-to-many relationship between orders and products is handled using the order_items table

## Concepts Covered
- Relational database design
- Primary and Foreign Keys
- INNER JOIN across multiple tables
- Aggregate functions (SUM, COUNT)
- GROUP BY and HAVING clauses
- Identifying duplicate records using grouping logic

## Sample Queries Implemented
- Customer-wise order details
- Order-wise product quantities
- Total quantity ordered by each customer
- Product-wise total quantity sold
- Identifying orders where the same product was ordered multiple times

## Tools & Technologies
- PostgreSQL
- pgAdmin
- SQL

## Purpose
This project focuses on building a strong SQL foundation and
demonstrates practical problem-solving using relational data.
It is intended for learning, practice, and interview preparation.

## How to Use
1. Open the `ecommerce_analysis..sql` file
2. Execute the queries in PostgreSQL using pgAdmin
3. Review table creation, data insertion, and analytical queries
