# Online Bookstore SQL Project

## Project Overview

**Project Title**: Online Bookstore Analysis  
**Level**: Beginner  
**Database**: `online_bookstore_db`

This project demonstrates SQL skills used to design and analyze an Online Bookstore database. It includes table creation, data import, data exploration, and business analysis using SQL queries.

---

## 1. Database Setup

### Create Database

```sql
CREATE DATABASE online_bookstore_db;
```

---

## 2. Table Creation

### Books Table

```sql
CREATE TABLE Books (
    Book_ID SERIAL PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Published_Year INT,
    Price NUMERIC(10,2),
    Stock INT
);
```

### Customers Table

```sql
CREATE TABLE Customers (
    Customer_ID SERIAL PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(200),
    Country VARCHAR(200)
);
```

### Orders Table

```sql
CREATE TABLE Orders (
    Order_ID SERIAL PRIMARY KEY,
    Customer_ID INT REFERENCES Customers(Customer_ID),
    Book_ID INT REFERENCES Books(Book_ID),
    Order_Date DATE,
    Quantity INT,
    Total_Amount NUMERIC(10,2)
);
```

---

## 3. Data Import

### Import Books Data

```sql
COPY Books(Book_ID, Title, Author, Genre, Published_Year, Price, Stock)
FROM 'D:/SQL/Books.csv'
DELIMITER ','
CSV HEADER;
```

### Import Customers Data

```sql
COPY Customers(Customer_ID, Name, Email, Phone, City, Country)
FROM 'D:/SQL/Customers.csv'
DELIMITER ','
CSV HEADER;
```

### Import Orders Data

```sql
COPY Orders(Order_ID, Customer_ID, Book_ID, Order_Date, Quantity, Total_Amount)
FROM 'D:/SQL/Orders.csv'
DELIMITER ','
CSV HEADER;
```

---

## 4. Data Exploration

### View Books

```sql
SELECT * FROM Books;
```

### View Customers

```sql
SELECT * FROM Customers;
```

### View Orders

```sql
SELECT * FROM Orders;
```

---

## 5. Business Analysis Queries

### Total Sales by Genre

```sql
SELECT 
    b.Genre,
    SUM(o.Total_Amount) AS Total_Sales
FROM Orders o
JOIN Books b ON o.Book_ID = b.Book_ID
GROUP BY b.Genre
ORDER BY Total_Sales DESC;
```

### Top 5 Customers by Purchase

```sql
SELECT 
    Customer_ID,
    SUM(Total_Amount) AS Total_Spent
FROM Orders
GROUP BY Customer_ID
ORDER BY Total_Spent DESC
LIMIT 5;
```

### Best Selling Books

```sql
SELECT 
    Book_ID,
    SUM(Quantity) AS Total_Sold
FROM Orders
GROUP BY Book_ID
ORDER BY Total_Sold DESC
LIMIT 10;
```

---

## 6. Insights

- Identifies top-selling books and genres  
- Helps understand customer purchasing behavior  
- Shows revenue distribution across categories  
- Useful for inventory and sales planning  

---

## How to Use

1. Clone the repository  
2. Run database and table creation scripts  
3. Import CSV data  
4. Execute analysis queries  
5. Modify queries for deeper insights  

---

## Author
**VASVI KAUSHIK**


