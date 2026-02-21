# Order Management System – SQL Server

# Objective
Design and implement a basic Order Management System using SQL Server.

This project includes database schema creation, sample data insertion, and analytical SQL queries.

---

# Database Schema

# Tables Created

1. **Customers**
   - CustomerId (Primary Key)
   - FullName
   - Email
   - Phone
   - CreatedDate

2. **Products**
   - ProductId (Primary Key)
   - ProductName
   - Price
   - Stock

3. **Orders**
   - OrderId (Primary Key)
   - CustomerId (Foreign Key)
   - OrderDate
   - Status

4. **OrderItems**
   - OrderItemId (Primary Key)
   - OrderId (Foreign Key)
   - ProductId (Foreign Key)
   - Quantity

5. **Payments**
   - PaymentId (Primary Key)
   - OrderId (Foreign Key)
   - PaymentDate
   - Amount
   - PaymentMethod

---

## 🔗 Relationships

- One Customer → Many Orders
- One Order → Many Products (via OrderItems)
- One Product → Many Orders
- One Order → One Payment

Foreign keys are used to maintain referential integrity.

---

## SQL Queries Implemented

### Top 3 Customers with Highest Orders
Returns the top three customers based on number of orders placed.

### Orders Placed in Last 30 Days
Retrieves recent orders using DATEADD and GETDATE functions.

### Total Revenue per Product
Calculates revenue generated per product using JOIN and SUM aggregation.

---

## Tools Used

- SQL Server 2022 Developer Edition
- SQL Server Management Studio (SSMS)

---

## Project Structure
