# 🛒 E-Commerce & Order Management SQL Project

A comprehensive relational database project built in **MySQL** to manage customers, products, orders, and order details. This project demonstrates core SQL operations including data retrieval, filtering, updating, deleting, sorting, grouping, and aggregate functions.

---

## 🗄️ Database Schema

The database consists of four primary tables:
1. **`Customers`**: Stores customer profiles (`CustomerID`, `Name`, `Email`, `Address`).
2. **`Orders`**: Tracks customer orders (`OrderID`, `CustomerID`, `OrderDate`, `TotalAmount`).
3. **`Products`**: Manages product inventory and pricing (`product_ID`, `product_name`, `Price`, `Stock`).
4. **`OrderDetails`**: Links orders to specific products and quantities (`OrderDetail_ID`, `OrderID`, `Product_ID`, `Quantity`, `Sub_Total`).

---

## 📊 SQL Queries & Output Results

Below are the executed SQL queries along with their corresponding MySQL Workbench result grids.

### 1. Customer Management (`Customers` Table)

#### **1.1 Retrieve All Customers**
```sql
SELECT * FROM Customers;
```
**Output:**
![All Customers]("![Uploading SS12.PNG.jpeg…]()
")

---

#### **1.2 Filter Specific Customer (`Name = 'Alice'`)**
```sql
SELECT * FROM Customers 
WHERE Name = 'Alice';
```
**Output:**
![Customer Alice](![Uploading SS1.png…]()
)

---

### 2. Order Management (`Orders` Table)

#### **2.1 Retrieve All Orders**
```sql
SELECT * FROM Orders;
```
**Output:**
![All Orders](113.png)

---

#### **2.2 Retrieve Orders by Specific Customer (`CustomerID = 1`)**
```sql
SELECT * FROM Orders 
WHERE CustomerID = 1;
```
**Output:**
![Orders by Customer 1](114.png)

---

#### **2.3 Orders After Update & Delete Operations**
*Updated `TotalAmount` for `OrderID = 102` to `2100.00` and deleted records where `TotalAmount < 1500`.*
```sql
UPDATE Orders SET TotalAmount = 2100.00 WHERE OrderID = 102;
DELETE FROM Orders WHERE TotalAmount < 1500;
SELECT * FROM Orders;
```
**Output:**
![Updated Orders](115.png)

---

#### **2.4 Order Amount Analytics (`MAX`, `MIN`, `AVG`)**
```sql
SELECT 
    MAX(TotalAmount) AS Highest_Order,
    MIN(TotalAmount) AS Lowest_Order,
    AVG(TotalAmount) AS Average_Order
FROM Orders;
```
**Output:**
![Order Analytics](116.png)

---

### 3. Product Inventory Management (`Products` Table)

#### **3.1 Retrieve Products Sorted by Price (Descending)**
```sql
SELECT * FROM Products 
ORDER BY Price DESC;
```
**Output:**
![Products Sorted by Price](117.png)

---

#### **3.2 Filter Products Within Price Range (`₹500` to `₹2000`)**
*Includes updated price for Mouse (`1100.00`).*
```sql
UPDATE Products SET Price = 1100.00 WHERE product_ID = 2;

SELECT * FROM Products 
WHERE Price BETWEEN 500 AND 2000;
```
**Output:**
![Products Price Range](118.png)

---

#### **3.3 Product Price Extremes (`MAX` & `MIN`)**
```sql
SELECT 
    MAX(Price) AS Most_Expensive,
    MIN(Price) AS Cheapest
FROM Products;
```
**Output:**
![Product Price Extremes](119.png)

---

### 4. Order Line Items & Sales Analytics (`OrderDetails` Table)

#### **4.1 Retrieve Order Details**
```sql
SELECT * FROM OrderDetails;
```
**Output:**
![Order Details](120.png)

---

#### **4.2 Calculate Total Revenue (`SUM`)**
```sql
SELECT SUM(Sub_Total) AS Total_Revenue 
FROM OrderDetails;
```
**Output:**
![Total Revenue](121.png)

---

#### **4.3 Top Selling Products by Quantity (`GROUP BY` & `ORDER BY`)**
```sql
SELECT 
    Product_ID, 
    SUM(Quantity) AS Total_Quantity_Ordered 
FROM OrderDetails 
GROUP BY Product_ID 
ORDER BY Total_Quantity_Ordered DESC 
LIMIT 3;
```
**Output:**
![Top Selling Products](122.png)

---

## 🛠️ Tools & Technologies Used
* **Database Management System:** MySQL
* **IDE / GUI Tool:** MySQL Workbench

## 🚀 How to Use
1. Clone this repository to your local machine.
2. Ensure all output screenshots (`111.png` through `122.png`) are placed in the root directory (or an `images/` folder with updated paths) alongside this `README.md`.
3. Import your `.sql` schema and data script into **MySQL Workbench** to replicate the results.
