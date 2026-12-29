create table orders(
order_id int primary key,
customer_id int,
order_date date,
order_status varchar(30),

foreign key(customer_id)
references customers(customer_id)
);