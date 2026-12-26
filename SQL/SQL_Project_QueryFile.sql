--- Create Database
CREATE DATABASE OnlineBookstore;

--- Switch to the database
use Onlinebookstore;

--- Create Tables
drop table if exists Books;
create table Books (
Book_ID serial primary key,
Title varchar(100),
Author varchar(100),
Genre varchar(50),
Published_Year int,
Price numeric(10,2),
Stock int
);

drop table if exists customers;
create table Customers (
Customer_ID serial primary key,
Name varchar(100),
Email varchar(100),
Phone varchar(15),
City varchar(50),
Country varchar(150)
);

Drop table if exists orders;
create table Orders (
Order_ID serial primary key,
Customer_ID int references Customers(Customer_ID),
Book_ID int references Book(Book_ID),
Order_Date date,
Quantity int,
Total_Amount numeric(10, 2)
);

Select * from Books;
Select * from Customers;
Select * from Orders;

-- Import Data into Books Table
-- Import Books
LOAD DATA LOCAL INFILE 'C:/SQL/Books.csv'
INTO TABLE Books
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(Book_ID, Title, Author, Genre, Published_Year, Price, Stock);

SET GLOBAL local_infile = 1;
SHOW GLOBAL VARIABLES LIKE 'local_infile';

-- Import Data into Books Table
-- Import Books
LOAD DATA LOCAL INFILE 'C:/SQL/Books.csv'
INTO TABLE Books
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(Book_ID, Title, Author, Genre, Published_Year, Price, Stock);
select * from Books;


-- Import Data into Customers Table
-- Import Customers
LOAD DATA LOCAL INFILE 'C:/SQL/Customers (1).csv'
INTO TABLE Customers
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(Customer_ID, Name, Email, Phone, City, Country);

SELECT * FROM Customers;


-- Import Data into Orders Table
-- Import Orders
LOAD DATA LOCAL INFILE 'C:/SQL/Orders (2).csv'
INTO TABLE Orders
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(Order_ID, Customer_ID, Book_ID, Order_Date, Quantity, Total_Amount);

SHOW WARNINGS;

SELECT COUNT(*) FROM Orders;
select * from Orders;

--- Basic 
-- 1) Retrieve all books in the "Fiction" genre:
select * from Books
where genre='Fiction';

-- 2) Find Books Published after the year 1950:
select * from Books
where Published_year>1950;

-- 3) List all customers from the canada:
select * from Customers
where Country='Canada';

-- 4) Show orders placed in Novenber 2023:
select * from Orders
where order_date between '2023-11-1' and '2023-11-30';

-- 5) Retrieve the total stock of books available:
select sum(stock) as Total_Stock
from Books;

-- 6) Find the details of the most expensive book:
select * from Books 
order by Price desc 
limit 1;

-- 7) show all customers who ordered more than 1 quantity of a book:
select * from orders
where quantity > 1;


-- 8) Retrieve all orders where the total amount exceeds $20:
select * from Orders
where total_amount>20;

-- 9) List all genres available in the Books table:
select distinct genre from Books;

-- 10) Find the book with the lowest stock:
select * from Books 
order by stock 
limit 1;

-- 11) Calculate the total revenue generated from all orders:
select sum(total_amount) as revenue
from Orders;

--- Advance:

-- 1) Retrieve the total number of books sold for each genre:
SELECT
    b.Genre,
    SUM(o.Quantity) AS Total_Books_Sold
FROM Orders o
JOIN Books b
    ON o.Book_ID = b.Book_ID
GROUP BY b.Genre
ORDER BY Total_Books_Sold DESC;


-- 2) Find the average price of books in the "Fantasy" genre:
select avg(price) as Average_Price
From Books
where Genre = 'Fantasy';


-- 3) List customers who have placed at least 2 orders:
SELECT o.customer_id, c.name, COUNT(o.Order_id) AS ORDER_COUNT
FROM orders o
JOIN customers c ON o.customer_id=c.customer_id
GROUP BY o.customer_id, c.name
HAVING COUNT(Order_id) >=2;

-- 4) Find the most frequently ordered book:
SELECT o.Book_id, b.title, COUNT(o.order_id) AS ORDER_COUNT
FROM orders o
JOIN books b on o.book_id=b.book_id
GROUP BY o.book_id, b.title
ORDER BY ORDER_COUNT DESC LIMIT 1;


-- 5) Show the top 3 most expensive books of 'Fantasy' Genre :
select * from books
where genre = 'Fantasy'
order by price desc limit 3;


-- 6) Retrieve the total quantity of books sold by each author:
select b.author, sum(o.quantity) as Total_Books_Sold
From orders o 
join books b on o.book_id=b.book_id
group by b.Author;


-- 7) List the cities where customers who spent over $30 are located:
select distinct c.city, total_amount
from orders o
join customers  c on o.customer_id=c.customer_id
where o.total_amount > 30;


-- 8) Find the customer who spent the most on orders:
SELECT c.customer_id, c.name, SUM(o.total_amount) AS Total_Spent
FROM orders o
JOIN customers c ON o.customer_id=c.customer_id
GROUP BY c.customer_id, c.name
ORDER BY Total_spent Desc LIMIT 1;


-- 9) Calculate the stock remaining after fulfilling all orders:
SELECT b.book_id, b.title, b.stock, COALESCE(SUM(o.quantity),0) AS Order_quantity,  
	b.stock- COALESCE(SUM(o.quantity),0) AS Remaining_Quantity
FROM books b
LEFT JOIN orders o ON b.book_id=o.book_id
GROUP BY b.book_id ORDER BY b.book_id;