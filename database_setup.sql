CREATE TABLE Books (
    Book_ID SERIAL PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Published_Year INT,
    Price NUMERIC(10, 2),
    Stock INT
);
CREATE TABLE Customers (
    Customer_ID SERIAL PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(200),
    Country VARCHAR(200)
);
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Customers;
CREATE TABLE Orders (
    Order_ID SERIAL PRIMARY KEY,
    Customer_ID INT REFERENCES Customers(Customer_ID),
    Book_ID INT REFERENCES Books(Book_ID),
    Order_Date DATE,
    Quantity INT,
    Total_Amount NUMERIC(10,2)
);
SELECT*FROM Books;
SELECT*FROM Customers;
SELECT*FROM Orders;

--Import data into Books Table
COPY BOOKS(Book_ID, Title, Author,Genre,Published_Year,Price,Stock)
FROM 'D:\SQL\Books.csv'
CSV HEADER;

--Import data into Customers table
COPY Customers(Customer_ID,Name,Email,Phone,City,Country)
FROM 'D:\SQL\Customers.csv'
CSV HEADER;

--Import data into Orders table
COPY Orders(Order_ID,Customer_ID,Book_ID,Order_Date,Quantity,Total_Amount)
FROM 'D:\SQL\Orders.csv'
CSV HEADER;
