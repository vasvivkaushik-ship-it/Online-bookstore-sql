```sql
-- =========================================
-- SQL Analysis Queries – GitHub Ready
-- =========================================

-- 1) Retrieve all books in Fiction Genre
SELECT * 
FROM Books
WHERE genre = 'Fiction';

-- 2) Find books published after the year 1950
SELECT * 
FROM Books
WHERE published_year > 1950;

-- 3) List all customers from Canada
SELECT * 
FROM Customers
WHERE country = 'Canada';

-- 4) Show orders placed in November 2023
SELECT * 
FROM Orders
WHERE order_date BETWEEN '2023-11-01' AND '2023-11-30';

-- 5) Retrieve the total stocks of books available
SELECT SUM(stock) AS Total_stock
FROM Books;

-- 6) Find the details of the most expensive book
SELECT * 
FROM Books
ORDER BY price DESC
LIMIT 1;

-- 7) Show all customers who ordered more than 1 quantity of a book
SELECT * 
FROM Orders
WHERE quantity > 1;

-- 8) Show all orders where total amount exceeds $20
SELECT * 
FROM Orders
WHERE total_amount > 20;

-- 9) List all genres available in books table
SELECT DISTINCT genre
FROM Books;

-- 10) Find the book with the lowest stock
SELECT * 
FROM Books
ORDER BY stock ASC
LIMIT 1;

-- 11) Calculate the total revenue generated from all orders
SELECT SUM(total_amount) AS Total_revenue
FROM Orders;

-- 12) Retrieve total number of books sold for each genre
SELECT b.genre, SUM(o.quantity) AS Total_quantity_genre
FROM Books b
INNER JOIN Orders o 
    ON b.book_id = o.book_id
GROUP BY b.genre;

-- 13) Find the average price of books in Fantasy genre
SELECT AVG(price) AS average_price
FROM Books
WHERE genre = 'Fantasy';

-- 14) List customers who have placed at least 2 orders
SELECT customer_id, COUNT(order_id) AS orders_count
FROM Orders
GROUP BY customer_id
HAVING COUNT(order_id) >= 2;

-- 15) Find the most frequently ordered book
SELECT book_id, COUNT(order_id) AS order_total
FROM Orders
GROUP BY book_id
ORDER BY order_total DESC
LIMIT 1;

-- 16) Show 3 most expensive books from Fantasy genre
SELECT title, price
FROM Books
WHERE genre = 'Fantasy'
ORDER BY price DESC
LIMIT 3;

-- 17) Retrieve the total quantity of books sold by each author
SELECT b.author, SUM(o.quantity) AS stock_sold
FROM Books b
INNER JOIN Orders o
    ON b.book_id = o.book_id
GROUP BY b.author;

-- 18) List the cities where customers who spent over $30 are located
SELECT DISTINCT c.city, o.total_amount
FROM Customers c
INNER JOIN Orders o
    ON c.customer_id = o.customer_id
WHERE o.total_amount > 30;

-- 19) Find the customer who spent the most on orders
SELECT c.name, c.customer_id, SUM(o.total_amount) AS total_spent
FROM Customers c
INNER JOIN Orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
ORDER BY total_spent DESC
LIMIT 1;

-- 20) Calculate the stock remaining after fulfilling all orders
SELECT b.book_id, b.title, b.stock,
       COALESCE(SUM(o.quantity), 0) AS order_quantity,
       b.stock - COALESCE(SUM(o.quantity), 0) AS remaining_stock
FROM Books b
LEFT JOIN Orders o
    ON b.book_id = o.book_id
GROUP BY b.book_id, b.title, b.stock
ORDER BY b.book_id;
