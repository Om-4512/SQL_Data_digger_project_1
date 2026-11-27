# SQL Database Query Results

Screenshots of the database query results, transcribed into Markdown tables for quick reference.

## Customers

| CustomerID | Name | Email | Address |
|---:|---|---|---|
| 1 | Alice | alice123@gmail.com | 107 High st, Pune |
| 2 | om | om1995@gmail.com | 3 strelly Rd, Surat |
| 3 | Rishit | rishit121@gmail.com | 7 newbold st, Chennai |
| 4 | Shlok | shlok289@gmail.com | 14 Flamesteed Rd, Delhi |

![Customer records](images/Screenshot%202026-11-27%20115200.png)

### Customer query result

| CustomerID | Name | Email | Address |
|---:|---|---|---|
| 1 | Alice | alice123@gmail.com | 107 High st, Pune |

![Customer query](images/Screenshot%202026-11-28%20003526.png)

## Orders

| OrderID | CustomerID | OrderDate | TotalAmount |
|---:|---:|---|---:|
| 101 | 1 | 2026-11-26 | 1500.00 |
| 102 | 2 | 2026-11-16 | 2100.00 |
| 103 | 3 | 2026-10-17 | 800.00 |
| 104 | 1 | 2026-11-21 | 3200.00 |

![All orders](images/Screenshot%202026-11-28%20003550.png)

### Orders for CustomerID 1

| OrderID | CustomerID | OrderDate | TotalAmount |
|---:|---:|---|---:|
| 101 | 1 | 2026-11-26 | 1500.00 |
| 104 | 1 | 2026-11-21 | 3200.00 |

![Orders for customer 1](images/Screenshot%202026-11-28%20003604.png)

### Selected orders

| OrderID | CustomerID | OrderDate | TotalAmount |
|---:|---:|---|---:|
| 101 | 1 | 2026-11-26 | 1500.00 |
| 102 | 2 | 2026-11-16 | 2100.00 |
| 104 | 1 | 2026-11-21 | 3200.00 |

![Selected orders](images/Screenshot%202026-11-28%20003622.png)

### Order amount summary

| Highest_Order | Lowest_Order | Average_Order |
|---:|---:|---:|
| 3200.00 | 800.00 | 1900.000000 |

![Order amount summary](images/Screenshot%202026-11-28%20003649.png)

## Products

| product_ID | product_name | Price | Stock |
|---:|---|---:|---:|
| 1 | Laptop | 55000.00 | 10 |
| 4 | ,Monitor | 15000.00 | 0 |
| 5 | Headphones | 1999.00 | 20 |
| 3 | Keyboard | 1200.00 | 30 |
| 2 | Mouse | 1100.00 | 50 |

![Product inventory](images/Screenshot%202026-11-28%20003714.png)

### Products in stock

| product_ID | product_name | Price | Stock |
|---:|---|---:|---:|
| 2 | Mouse | 1100.00 | 50 |
| 3 | Keyboard | 1200.00 | 30 |
| 5 | Headphones | 1999.00 | 20 |

![Products in stock](images/Screenshot%202026-11-28%20003731.png)

### Product price summary

| Most_Expensive | Cheapest |
|---:|---:|
| 55000.00 | 1100.00 |

![Product price summary](images/Screenshot%202026-11-28%20003748.png)

## Order details

| OrderDetail_ID | OrderID | Product_ID | Quantity | Sub_Total |
|---:|---:|---:|---:|---:|
| 501 | 101 | 2 | 5 | 2100.00 |
| 502 | 101 | 3 | 7 | 1100.00 |

![Order detail records](images/Screenshot%202026-11-28%20003804.png)

## Revenue

| Total_Revenue |
|---:|
| 20699.00 |

![Total revenue](images/Screenshot%202026-11-28%20003818.png)

## Quantity ordered by product

| Product_ID | Total_Quantity_Ordered |
|---:|---:|
| 1 | 45 |
| 5 | 18 |
| 2 | 15 |

![Quantity ordered by product](images/Screenshot%202026-11-28%20003835.png)
