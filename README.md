# 📊 Customer Orders Exploratory Data Analysis (SQL)

## 📌 Project Overview
This project is an **Exploratory Data Analysis (EDA)** performed using **pure SQL** on a relational database designed to simulate a real-world customer and order system.

The goal of the analysis is to understand:
- Customer demographics
- Signup trends
- Order behavior
- Product performance
- Revenue distribution

The project focuses on translating **business questions into SQL queries** and extracting meaningful insights from structured data.

---

## 🗂 Database Schema
The database consists of four related tables:

- **customers** – customer demographic and signup information  
- **products** – product details and pricing  
- **orders** – customer orders over time  
- **order_items** – products included in each order  

Relationships are enforced using **primary keys and foreign keys** to maintain data integrity.

---

## 📦 Dataset
- The dataset used in this project is **synthetically generated**
- Created directly using SQL `CREATE TABLE` and `INSERT` statements
- Designed to mimic a realistic transactional database for learning and analysis purposes

---

## 🔍 Business Questions Answered
Some of the key business questions explored include:

- How many customers do we have by country?
- Which country has the highest number of customers?
- How many customers signed up in specific months?
- What is the gender distribution of customers?
- Which customers have placed the most orders?
- Which countries generate the most orders?
- What products generate the highest revenue?
- What is the most recent order date for each customer?

---

## 🛠 SQL Concepts Used
- Table creation & relational modeling  
- INNER JOIN & LEFT JOIN  
- Aggregations (`COUNT`, `SUM`, `MAX`)  
- `GROUP BY` & `HAVING`  
- Date functions (`MONTH`, `YEAR`, `DAYNAME`)  
- Subqueries  
- Common Table Expressions (CTEs)  

---

## 📈 Sample Insights
- Certain countries contribute more significantly to total orders
- Electronics products generate the highest overall revenue
- A small group of customers account for a higher number of orders
- Customer signups show monthly variation over time

*(Detailed results can be found in the SQL queries and screenshots provided.)*

---

## 📸 Query Result Samples
![query](EDA_ANALYSIS_SQL/images/fisrt.png)


## 📸 Query Result Samples
![query](EDA_ANALYSIS_SQL/images/sec.png)


## 📸 Query Result Samples
![query](EDA_ANALYSIS_SQL/images/third.png)


## 📸 Query Result Samples
![query](EDA_ANALYSIS_SQL/images/ft.png)


## 📸 Query Result Samples
![query](EDA_ANALYSIS_SQL/images/fifth.png)


## 📸 Query Result Samples
![query](EDA_ANALYSIS_SQL/images/sixth.png)


## 📸 Query Result Samples
![query](EDA_ANALYSIS_SQL/images/seven.png)


---

## 🧰 Tools & Technologies
- **SQL (MySQL dialect)**
- Git & GitHub

---

## 🚀 What I Learned
- How to design and work with a relational database
- Writing clean, readable, and business-focused SQL queries
- Performing EDA directly in SQL without relying on external tools
- Structuring SQL projects for GitHub and portfolio presentation

---

## 📂 Project Structure
