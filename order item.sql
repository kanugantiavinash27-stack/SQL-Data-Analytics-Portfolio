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