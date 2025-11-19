create table products(
	product_id int primary key,
    product_name varchar(150),
    price decimal(10,2),
    stock_quantity int
);
create table customers(
	customer_id int primary key,
    customer_name varchar(100),
    city varchar(100)
);
create table orders(
	order_id int primary key,
    customer_id int,
    foreign key(customer_id) references customers(customer_id),
    order_date date,
    total_amount decimal(10,2)
);
-- 1.Sử dụng COUNT
    select count(*) as total_products
    from products;
-- 2. Sử dụng SUM
	select sum(total_amount) as total_revenue
	from orders;
-- 3.Sử dụng AVG
	select avg(price) as average_price
    from products;
-- 4. Sử dụng MIN và MAX
	select max(total_amount) as max_order_amount, min(total_amount) as min_order_amount
    from orders;
-- 5. Kết họp với WHERE
	select count(customer_id) as hanoi_customers_count
    from customers
    where city = 'Hanoi';
    
