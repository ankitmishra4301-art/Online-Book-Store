-- create database
create database onlinebookstores;

-- swtich to the database
use onlinebookstores;

-- create table
create table books(
book_id int primary key,
title varchar(100),
author varchar(100),
genre varchar(100),
published_year int,
price Decimal(10,2),
stock int
);

create table customers(
customer_id int primary key,
name varchar(100),
email varchar(100),
phone varchar(100),
city varchar(100),
country varchar(100)
);

create table orders(
order_id int primary key,
customer_id int,
book_id int,
order_date date,
quantity int,
total_amount decimal(10,2),
constraint fk foreign key (customer_id) references customers(customer_id),
constraint fk1 foreign key(book_id) references books(book_id)
);


select * from books;
select * from customers
select * from orders

-- basic level;
--1) Retrieve all books in the Fiction genre

select*from books
where genre = 'fiction';
select COUNT(*)  from books
where genre = 'fiction';

-- 2) find books published after the year 1950;
select*from books
where published_year > 1950
order by published_year;

--3) list all customers from the canada

select * from customers
where country = 'canada'

--4) show orders placed in November 2023

select *from orders
where order_date between '2023-11-01' and '2023-11-30'

--5) Retrieve the total stock of books available

select SUM(stock) as total_stock
from books;

--6) find the details of the most expensive book

select top 1 * 
from books 
order by price desc;

--7) show all customers who ordered more than 1 quantity of a book

select * from orders
where quantity > 1;

--8) Retrieve all orders where the total amount exceeds $20  

select * from orders
where total_amount > 20;

--9) List all genres available in the Books table 

select distinct genre
from books;

--10) Find the book with the lowest stock

select top 1 *
from books
order by stock desc

--11) Calculate the total revenue generated from all orders

select SUM(total_amount) as revenue
from orders;

-- # Intermediate level

--1) Find the average price of books in the Fantasy genre

select AVG(price) as Average_Price
from books
where genre = 'fantasy';

--2) show the top 3 most expensive books of fantasy genre

select top 3*
from books
where genre = 'fantasy'
order by price desc;

--3) Retrieve the total number of books sold for each genre

SELECT b.Genre, SUM(o.Quantity) AS Total_Books_sold 
FROM Orders o 
JOIN Books b  
ON o.book_id = b.book_id 
GROUP BY b.Genre; 

--4) Retrieve the total quantity of books sold by each author

SELECT b.author, SUM(o.quantity) AS Total_Books_Sold 
FROM orders o 
JOIN books b  
ON o.book_id=b.book_id 
GROUP BY b.Author; 

-- # Advance level

--1) List customers who have placed at least 2 orders

select o.customer_id, c.name, COUNT(o.order_id) as order_count
from orders o
join customers c
on o.customer_id = c.customer_id
group by o.customer_id ,c.name
having COUNT(order_id) >= 2;

-- 2) Find the most frequently ordered book:

SELECT o.Book_id, b.title, COUNT(o.order_id) AS ORDER_COUNT 
FROM orders o 
JOIN books b  
ON o.book_id=b.book_id 
GROUP BY o.book_id, b.title 

--3) List the cities where customers who spent over $30 are located

SELECT DISTINCT c.city, total_amount 
FROM orders o 
JOIN customers c  
ON o.customer_id=c.customer_id 
WHERE o.total_amount > 30;

--4) Find the customer who spent the most on orders: 

select  c.customer_id, c.name, SUM(o.total_amount) as total_spent
from orders o
join customers c
on o.customer_id = c.customer_id
group by c.customer_id, c.name
order by total_spent desc

--5) Calculate the stock remaining after fulfilling all orders

SELECT b.book_id, b.title, b.stock, COALESCE(SUM(o.quantity),0) AS 
Order_quantity,   
b.stock - COALESCE(SUM(o.quantity),0) AS Remaining_Quantity 
FROM books b 
LEFT JOIN orders o  
ON b.book_id=o.book_id 
GROUP BY b.book_id  
ORDER BY b.book_id;