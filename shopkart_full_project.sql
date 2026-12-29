
/*database creation */

create database shopkarts_sales;
use shopkarts_Sales;


create database IF NOT EXISTS shopkarts_sales;
use shopkarts_Sales; 

/*customer table creation */

create table IF NOT EXISTS customers(
customer_id Int primary key,
customer_name varchar(10),
gender varchar (10),
city varchar (10),
signup_date date
);

/*products table */

create table products(
product_id int primary key,
product_name varchar(100),
category varchar (100),
price decimal(10,2)
);

/*orders table*/

create table orders(
order_id int primary key,
customer_id int,
order_date date,
order_status varchar(30),

foreign key(customer_id)
references customers(customer_id)
);

/*orders items table*/

create table order_items(
item_id int primary key,
order_id int,
product_id int,
quantity int,
unit_price decimal(10,2),

foreign key(order_id)
references orders(order_id),

foreign key(product_id)
references products(product_id)
);

/* show tables*/

show tables;

/*insert values into customers table*/

insert into customers(customer_id,
customer_name,
gender,
city,
signup_date)
values
(1,'avinash','male','hyderabad','2024-01-25'),
(2,'priya','female','bangalore','2024-02-10'),
(3,'amit','male','chennai','2024-03-05'),
(4,'sneha','female','mmumbai','2024-03-20'),
(5,'arjun','male','delhi','2024-04-12'),
(6,'kavya','female','hyderabad','2024-05-18'),
(7,'rohith','male','pune','2024-06-22'),
(8,'anjali','female','bangalore','2024-07-11'),
(9,'vikram','male','chennai','2024-08-09'),
(10,'meera','female','mumbai','2024-09-14');

select *from customers;

/*insert values into products table*/
 
insert into  products
(product_id,
product_name,
category,
price)
values
(101, 'Laptop', 'Electronics', 55000.00),
(102, 'Smartphone', 'Electronics', 25000.00),
(103, 'Headphones', 'Electronics', 2000.00),
(104, 'Office Chair', 'Furniture', 7500.00),
(105, 'Study Table', 'Furniture', 12000.00),
(106, 'Running Shoes', 'Fashion', 3000.00),
(107, 'T-Shirt', 'Fashion', 800.00),
(108, 'Washing Machine', 'Appliances', 22000.00),
(109, 'Refrigerator', 'Appliances', 30000.00),
(110, 'Backpack', 'Accessories', 1500.00);

select *from products;

/*insert values into orders table*/

insert into orders
(order_id,
customer_id,
order_date,
order_status)
values
(1001, 1, '2024-10-01', 'Delivered'),
(1002, 2, '2024-10-02', 'Delivered'),
(1003, 3, '2024-10-03', 'Cancelled'),
(1004, 4, '2024-10-04', 'Delivered'),
(1005, 5, '2024-10-05', 'Pending'),
(1006, 6, '2024-10-06', 'Delivered'),
(1007, 7, '2024-10-07', 'Returned'),
(1008, 8, '2024-10-08', 'Delivered'),
(1009, 9, '2024-10-09', 'Pending'),
(1010, 10, '2024-10-10', 'Delivered'),
(1011, 1, '2024-10-11', 'Delivered'),
(1012, 3, '2024-10-12', 'Delivered'),
(1013, 5, '2024-10-13', 'Cancelled'),
(1014, 7, '2024-10-14', 'Delivered'),
(1015, 9, '2024-10-15', 'Delivered');
select*from orders;


insert into order_items
(item_id,
order_id,
product_id,
quantity,
unit_price)
values
(1, 1001, 101, 1, 55000.00),
(2, 1001, 103, 2, 2000.00),
(3, 1002, 102, 1, 25000.00),
(4, 1002, 110, 1, 1500.00),
(5, 1003, 103, 1, 2000.00),
(6, 1004, 104, 2, 7500.00),
(7, 1005, 105, 1, 12000.00),
(8, 1006, 106, 2, 3000.00),
(9, 1007, 107, 3, 800.00),
(10, 1008, 108, 1, 22000.00),
(11, 1009, 109, 1, 30000.00),
(12, 1010, 110, 2, 1500.00),
(13, 1011, 102, 2, 25000.00),
(14, 1012, 101, 1, 55000.00),
(15, 1013, 105, 1, 12000.00),
(16, 1014, 106, 1, 3000.00),
(17, 1015, 104, 1, 7500.00);
select*from order_items;


SELECT * FROM customers;

SELECT * FROM products;

SELECT * FROM orders;

SELECT * FROM order_items;

/*retrive all customers */
select * from customers;

/*find the total no of customers */
select
count(*) as total_customers
from customers;

/*find the number of cuastomers in each city*/
select
city,
count(*) as total_customers
from customers
group by city 
order by total_customers desc;

/*display all available poducts*/
select*from products;

/*find the most expensive produxct*/
select
product_name,
price
from products
order by price desc
limit 1;

/*Customers registered after June 2024*/

SELECT
    customer_name,
    city,
    signup_date
FROM customers
WHERE signup_date > '2024-06-30'
ORDER BY signup_date;


/*count orders by total orders*/
SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders desc;