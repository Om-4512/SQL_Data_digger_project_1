# 📊 Data Digger - Project 1 (`Data_PR1`)

Welcome to the **Data Digger** SQL Project! 🚀 This repository contains a complete relational database design, data manipulation operations (CRUD), and analytical queries for an E-Commerce / Retail Management System built using **MySQL**.

---

## 🗄️ Database Schema Overview

The database **`Data_PR1`** consists of **4 interconnected tables** designed with Primary Keys, Foreign Keys, and `ON DELETE CASCADE` constraints to maintain referential integrity:

1. 👥 **`Customers`**: Stores customer details (`CustomerID`, `Name`, `Email`, `Address`).
2. 📦 **`Orders`**: Tracks customer orders (`OrderID`, `CustomerID`, `OrderDate`, `TotalAmount`).
3. 🛍️ **`products`**: Manages product inventory and pricing (`product_ID`, `product_name`, `Price`, `Stock`).
4. 🧾 **`OrderDetails`**: Links orders with specific products and quantities (`OrderDetail_ID`, `OrderID`, `Product_ID`, `Quantity`, `Sub_Total`).

---

## 🔍 SQL Operations & Output Screenshots

Below is a step-by-step breakdown of the SQL queries executed in `Data Digger project 1.sql` along with their embedded result grids:

### 1. 👥 Customers Table Operations

* **Fetch All Customers (`SELECT * FROM Customers;`)**
  * Displays the initial 5 customers inserted into the database (Alice, om, Rishit, Shlok, and Parth).
  
  ![All Customers Output](111.png)

* **Update & Delete Records**
  * Updated **Rishit's** address (`CustomerID = 3`) to `'7 newbold st, Chennai'`.
  * Deleted **Parth** (`CustomerID = 5`) from the records.

* **Filter Specific Customer (`SELECT * FROM Customers WHERE Name = 'Alice';`)**
  * Retrieves the specific profile record for **Alice** (`CustomerID = 1`, Pune).
  
  ![Alice Customer Output](112.png)

---

### 2. 📦 Orders Table Operations

* **Fetch All Orders (`SELECT * FROM Orders;`)**
  * Displays all 5 initial orders (`101` to `105`) with dynamically generated dates using `CURDATE()` and `DATE_SUB()`.
  
  ![All Orders Output](113.png)

* **Customer-Specific Orders (`SELECT * FROM Orders WHERE CustomerID = 1;`)**
  * Filters orders placed by **Alice**, returning `OrderID 101` ($1500.00) and `OrderID 104` ($3200.00).
  
  ![Alice Orders Output](114.png)

* **Update, Delete & Recent Orders (Last 30 Days)**
  * Updated `OrderID 102` amount from `2500.00` to `2100.00`.
  * Deleted `OrderID 105` (placed 60 days ago).
  * Queried orders placed within the last 30 days (`OrderDate >= DATE_SUB(CURDATE(), INTERVAL 30 DAY)`), returning Orders `101`, `102`, and `104`.
  
  ![Recent Orders Output](115.png)

* **Order Analytics (`MAX`, `MIN`, `AVG`)**
  * Calculates key financial metrics across active orders:
    * **Highest Order:** `3200.00` 💰
    * **Lowest Order:** `800.00` 📉
    * **Average Order:** `1900.00` 📊
  
  ![Order Analytics Output](116.png)

---

### 3. 🛍️ Products Table Operations

* **Sort Products by Price (`SELECT * FROM products ORDER BY Price DESC;`)**
  * Lists all 5 products from highest to lowest price (Laptop at `55000.00` down to Mouse at `500.00`).
  
  ![Products Sorted by Price](117.png)

* **Inventory Updates & Price Range Filtering**
  * Updated **Mouse** (`product_ID = 2`) price from `500.00` to `1100.00`.
  * Set **Monitor** (`product_ID = 4`) stock to `0` and removed out-of-stock items (`DELETE FROM products WHERE Stock = 0;`).
  * Filtered mid-range products priced between `1000` and `1500` (`BETWEEN 1000 AND 1500`), returning **Mouse** (`1100.00`) and **Keyboard** (`1200.00`).
  
  ![Products Price Range Output](118.png)

* **Price Extremes (`MAX` & `MIN`)**
  * Identifies the price boundaries in the active catalog:
    * **Most Expensive:** `55000.00` (Laptop) 💎
    * **Cheapest:** `1100.00` (Mouse) 🏷️
  
  ![Most Expensive and Cheapest Products](119.png)

---

### 4. 🧾 OrderDetails & Sales Insights

* **Line-Item Breakdown (`SELECT * FROM OrderDetails WHERE OrderID = 101;`)**
  * Inspects the individual items purchased under `OrderID 101` (`OrderDetail_ID` 501 and 502).
  
  ![OrderDetails for Order 101](120.png)

* **Total Revenue Calculation (`SELECT SUM(Sub_Total) AS Total_Revenue FROM OrderDetails;`)**
  * Aggregates all order sub-totals to calculate overall gross revenue (`20699.00`). 💵
  
  ![Total Revenue Output](121.png)

* **Top-Selling Products (`GROUP BY` & `LIMIT 3`)**
  * Ranks products by total units sold (`SUM(Quantity)`) in descending order to identify the top 3 best-performing items:
    1. **Product ID 1 (Laptop):** `45` units 🏆
    2. **Product ID 5 (Headphones):** `18` units 🥈
    3. **Product ID 2 (Mouse):** `15` units 🥉
  
  ![Top 3 Best-Selling Products](122.png)

---

## 🛠️ Tech Stack & Tools Used
* **Database:** MySQL 🐬
* **IDE / Client:** MySQL Workbench 🖥️
* **Concepts Covered:** DDL (`CREATE`, `USE`), DML (`INSERT`, `UPDATE`, `DELETE`), DQL (`SELECT`, `WHERE`, `ORDER BY`, `GROUP BY`), Aggregate Functions (`SUM`, `AVG`, `MIN`, `MAX`), Date Functions (`CURDATE`, `DATE_SUB`), and Foreign Key Constraints (`ON DELETE CASCADE`).

---

## 🚀 How to Run This Project
1. Open **MySQL Workbench** or your preferred MySQL terminal.
2. Load and execute the `Data Digger project 1.sql` script.
3. Keep all output screenshots (`111.png` to `122.png`) in the same folder (or an `images/` subfolder) so they render properly on GitHub! ✨
