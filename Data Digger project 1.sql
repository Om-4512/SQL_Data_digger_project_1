CREATE DATABASE Data_PR1;
USE Data_PR1;


CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY ,
    Name VARCHAR(50) ,
    Email VARCHAR(100) ,
    Address VARCHAR(150)
);
INSERT INTO Customers (CustomerId, Name, Email, Address) VALUES
(1,'Alice', 'alice123@gmail.com', '107 High st, Pune'),
(2,'om', 'om1995@gmail.com', ' 3 strelly Rd , Surat'),
(3,'Rishit', 'rishit121@gmail.com', '289 beachdale Rd, Mumbai'),
(4,'Shlok', 'shlok289@gmail.com', '14 Flamesteed Rd, Delhi'),
(5,'Parth', 'parth454@gmail.com', '272 Radford Rd, Banglore');


SELECT * FROM Customers;
UPDATE Customers SET Address = '7 newbold st, Chennai' WHERE CustomerID = 3;
DELETE FROM Customers WHERE CustomerID = 5;

SELECT * FROM Customers WHERE Name = 'Alice';


CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE NOT NULL,
    TotalAmount DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID) ON DELETE CASCADE
);

INSERT INTO Orders (OrderId,CustomerID, OrderDate, TotalAmount) VALUES
(101,1, CURDATE(), 1500.00),
(102,2, DATE_SUB(CURDATE(), INTERVAL 10 DAY), 2500.00),
(103,3, DATE_SUB(CURDATE(), INTERVAL 40 DAY), 800.00),
(104,1, DATE_SUB(CURDATE(), INTERVAL 5 DAY), 3200.00),
(105,4, DATE_SUB(CURDATE(), INTERVAL 60 DAY), 1200.00);

select * from Orders;

SELECT * FROM Orders WHERE CustomerID = 1;

UPDATE Orders SET TotalAmount = 2100.00 WHERE OrderID = 102;

DELETE FROM Orders WHERE OrderID = 105;

SELECT * FROM Orders WHERE OrderDate >= DATE_SUB(CURDATE(), INTERVAL 30 DAY);

SELECT MAX(TotalAmount) AS Highest_Order, MIN(TotalAmount) AS Lowest_Order, AVG(TotalAmount) AS Average_Order FROM Orders;

CREATE TABLE products (
    product_ID INT PRIMARY KEY ,
    product_name VARCHAR(100) NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    Stock INT NOT NULL
);


INSERT INTO products (product_ID,product_name, Price, Stock) VALUES
(1,'Laptop', 55000.00, 10),
(2,'Mouse', 500.00, 50),
(3,'Keyboard', 1200.00, 30),
(4,',Monitor', 15000.00, 15),
(5,'Headphones', 1999.00, 20);


SELECT * FROM products ORDER BY Price DESC;

UPDATE products SET Price = 1100.00 WHERE product_ID = 2;

update products set Stock = 0 where product_id= 4;

DELETE FROM products WHERE Stock = 0;

SELECT * FROM products WHERE Price BETWEEN 1000 AND 1500;

SELECT MAX(Price) AS Most_Expensive, MIN(Price) AS Cheapest FROM products;

CREATE TABLE OrderDetails (
    OrderDetail_ID INT PRIMARY KEY ,
    OrderID INT,
    Product_ID INT,
    Quantity INT NOT NULL,
    Sub_Total DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID) ON DELETE CASCADE,
    FOREIGN KEY (Product_ID) REFERENCES Products(Product_ID) ON DELETE CASCADE
);

INSERT INTO OrderDetails (OrderDetail_ID, OrderID, Product_ID, Quantity, Sub_Total) VALUES
(501,101, 2, 5, 2100.00),
(502,101, 3, 7, 1100.00),
(503,102, 1, 45, 4500.00),
(504,103, 5, 18, 6999.00),
(505,104, 2, 10, 6000.00);

SELECT * FROM OrderDetails WHERE OrderID = 101;

SELECT SUM(Sub_Total) AS Total_Revenue FROM OrderDetails;

SELECT Product_ID, SUM(Quantity) AS Total_Quantity_Ordered
FROM OrderDetails
GROUP BY Product_ID
ORDER BY Total_Quantity_Ordered DESC
LIMIT 3;



