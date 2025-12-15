# 📊 Task 3 – SQL for Data Analysis

## 🎯 Objective
The objective of this task is to practice SQL for data analysis by working with a structured e-commerce dataset. The task focuses on writing SQL queries using joins, aggregate functions, subqueries, views, and query optimization techniques.

---

## 🗂️ Dataset Used
A sample **E-commerce SQL Database** containing the following tables:

- **users** – customer details  
- **products** – product information  
- **orders** – order-level data  
- **order_items** – product-level order details  

The dataset represents a real-world online shopping scenario.

---

## 🛠️ Tools Used
- MySQL / SQLite / PostgreSQL  
- MySQL Workbench / DB Browser for SQLite  
- GitHub (for submission)

---

## 🏗️ Database Schema
Tables created using SQL:

- users(user_id, name, email, phone)
- products(product_id, product_name, category, price)
- orders(order_id, user_id, order_date, total_amount, order_status)
- order_items(item_id, order_id, product_id, quantity, price)

---

## ✅ Tasks Performed

### 1️⃣ Data Creation
- Created database and tables using `CREATE TABLE`
- Inserted sample data using `INSERT INTO`

### 2️⃣ SQL Queries
The following SQL concepts were implemented:

- SELECT, WHERE, ORDER BY  
- INNER JOIN, LEFT JOIN  
- GROUP BY and HAVING  
- Aggregate functions: `SUM()`, `AVG()`  
- Subqueries  
- Views for analysis  
- Handling NULL values using `COALESCE()`

### 3️⃣ Sample Queries
- Total spending per user  
- Average Revenue Per User (ARPU)  
- Users spending above average  
- Order and product analysis using JOINs  

### 4️⃣ Views
- Created analytical views such as **high_value_customers** for repeated analysis.

### 5️⃣ Query Optimization
- Created indexes on frequently used columns
- Avoided `SELECT *`
- Applied filters using `WHERE` clause
- Improved query readability and performance

---

## 📸 Screenshots
Screenshots of query outputs are added inside the `screenshots/` folder, including:
- Join query outputs  
- Aggregate query outputs  
- View results  

---

## 📁 Project Structure
