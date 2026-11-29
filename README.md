# SQL Database Assignment

## Overview

This repository documents SQL query results for a sample database containing customer, order, product, and order-detail records. It includes the result data in readable Markdown tables. 
## Contents

- [Customer records](#customer-records)
- [Order records](#order-records)
- [Product records](#product-records)
- [Order details](#order-details)
- [Summary results](#summary-results)
- [Screenshots](#screenshots)

## Customer records

### All customers

| Customer ID | Name | Email | Address |
|---:|---|---|---|
| 1 | Alice | alice123@gmail.com | 107 High st, Pune |
| 2 | om | om1995@gmail.com | 3 strelly Rd, Surat |
| 3 | Rishit | rishit121@gmail.com | 7 newbold st, Chennai |
| 4 | Shlok | shlok289@gmail.com | 14 Flamesteed Rd, Delhi |

### Customer query result

| Customer ID | Name | Email | Address |
|---:|---|---|---|
| 1 | Alice | alice123@gmail.com | 107 High st, Pune |

## Order records

### All orders

| Order ID | Customer ID | Order date | Total amount |
|---:|---:|---|---:|
| 101 | 1 | 2026-11-26 | 1500.00 |
| 102 | 2 | 2026-11-16 | 2100.00 |
| 103 | 3 | 2026-10-17 | 800.00 |
| 104 | 1 | 2026-11-21 | 3200.00 |

### Orders for customer 1

| Order ID | Customer ID | Order date | Total amount |
|---:|---:|---|---:|
| 101 | 1 | 2026-11-26 | 1500.00 |
| 104 | 1 | 2026-11-21 | 3200.00 |

### Selected orders

| Order ID | Customer ID | Order date | Total amount |
|---:|---:|---|---:|
| 101 | 1 | 2026-11-26 | 1500.00 |
| 102 | 2 | 2026-11-16 | 2100.00 |
| 104 | 1 | 2026-11-21 | 3200.00 |

## Product records

### Inventory

| Product ID | Product name | Price | Stock |
|---:|---|---:|---:|
| 1 | Laptop | 55000.00 | 10 |
| 4 | ,Monitor | 15000.00 | 0 |
| 5 | Headphones | 1999.00 | 20 |
| 3 | Keyboard | 1200.00 | 30 |
| 2 | Mouse | 1100.00 | 50 |

### Products in stock

| Product ID | Product name | Price | Stock |
|---:|---|---:|---:|
| 2 | Mouse | 1100.00 | 50 |
| 3 | Keyboard | 1200.00 | 30 |
| 5 | Headphones | 1999.00 | 20 |

## Order details

| Order detail ID | Order ID | Product ID | Quantity | Subtotal |
|---:|---:|---:|---:|---:|
| 501 | 101 | 2 | 5 | 2100.00 |
| 502 | 101 | 3 | 7 | 1100.00 |

## Summary results

### Order amounts

| Highest order | Lowest order | Average order |
|---:|---:|---:|
| 3200.00 | 800.00 | 1900.000000 |

### Product prices

| Most expensive | Cheapest |
|---:|---:|
| 55000.00 | 1100.00 |

### Total revenue

| Total revenue |
|---:|
| 20699.00 |

### Quantity ordered by product

| Product ID | Total quantity ordered |
|---:|---:|
| 1 | 45 |
| 5 | 18 |
| 2 | 15 |



---

*Note: Table values and labels are transcribed from the supplied screenshots. The product name `,Monitor` is preserved as shown in the source image.*
