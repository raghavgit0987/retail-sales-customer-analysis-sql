Retail Sales & Customer Behavior Analysis (SQL Server)


Project Overview

An end-to-end SQL data cleaning, relational database modeling, and exploratory data analysis project built in Microsoft SQL Server (SSMS). Using a retail point-of-sale dataset across three relational tables (customer, transactions, and prod_cat_info), this project uncovers key insights into sales channels, customer demographics, return patterns, and category-level revenue performance.

Database Schema & Data Preparation

• Relational Modeling: Configured primary keys (customer_Id, composite key (prod_cat_code, prod_sub_cat_code)) and foreign key constraints linking transactions to dimension tables in a star-schema structure.
• Data Cleaning & Type Standardization: Converted raw dd-mm-yyyy string dates (DOB and tran_date) into standard SQL DATE types, standardized numeric identifiers (BIGINT for transaction_id, INT for codes/quantities, FLOAT for financial metrics), and handled missing values as true NULLs.

Key Business Questions Answered

• Channel Performance: Identified the highest-volume and highest-revenue sales channels (e-Shop, Flagship store, MBR, TeleShop).
• Customer Demographics: Analyzed customer distribution across gender and top-performing city codes, as well as repeat-purchaser retention (>10 non-return transactions).
• Product & Category Revenue: Evaluated net total revenue, average order value against overall benchmarks, and top-performing categories (Books, Electronics, Clothing).
• Returns & Time-Window Analysis: Separated positive sales from negative return transactions to calculate sub-category sales/return shares, recent 30-day revenue for the 25–35 age cohort, and 3-month return trends.

Tools & SQL Concepts Used

• Database: Microsoft SQL Server / SQL Server Management Studio (SSMS)
• Techniques: Multi-table INNER JOINs (including composite keys), Common Table Expressions (CTEs), subqueries, CASE WHEN conditional aggregations, date functions (DATEDIFF, DATEADD, CONVERT), GROUP BY / HAVING, and schema constraints (PRIMARY KEY, FOREIGN KEY).

Repository Structure

• SQL CS2.sql — Complete SQL script covering data type standardization, key constraints, data validation, and all 20 business analysis queries.
• ERD_Diagram.png — Database relationship diagram showing table keys and cardinality.
