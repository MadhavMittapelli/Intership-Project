create database sales;
use sales;
create table sales(

order_id int,
customer_name varchar(100),
order_date date,
category varchar(50),
sub_category varchar(50),
product_name varchar(100),
quantity int,
unit_price decimal(10,2),
total_price decimal(10,2),
region varchar(50)
);

select count(*) as total_revenue 
from sales;

select count(*) as total_records
from sales;


select sum(total_price)
from sales;


select customer_name, sum(total_price) as total_sales 
from sales 
group by customer_name
order by total_sales desc limit 5;

select region, sum(total_price) as total_sales 
from sales 
group by region;

select avg(total_price) from sales;


-- Aggergation Functions
select sum(total_price) as total_sales from sales;
select avg(total_price) as Avg_ord_values from sales;
select max(total_price) as highest_order from sales;
select count(order_id) as total_orders from sales;

-- Group by & Having 

select region, sum(total_price) as total_sales 
from sales 
group by region;

select customer_name, sum(total_price) as total_sales 
from sales 
group by customer_name;

select customer_name, count(order_id) as total_orders
from sales
group by customer_name;

select customer_name, sum(total_price) as total_sales 
from sales 
group by customer_name
having sum(total_price) > 10000;

select customer_name, sum(total_price) as total_sales
from sales
group by customer_name
order by total_sales desc limit 5;

select *
from sales
order by total_price desc limit 1;

select product_name, quantity from sales
where quantity > 5;

select region, avg(order_id) as avg_orders
from sales 
group by region;

select category, count(order_id) as total_orders 
from sales
group by category;

-- Case Statements 
-- Classify orders based on price 
select order_id, total_price,
case
    when total_price >= 10000 then 'High'
    when total_price >= 5000 then 'Medium'
    else 'Low'
end as order_category
from sales
order by order_category;

-- Subquries
-- Find orders above average order value
select * from sales
where total_price > ( select avg(total_price) from sales)
order by total_price desc;

select customer_name, sum(total_price) as total_sales
from sales 
group by customer_name
order by total_sales desc limit 1;


-- JOINS 
create table customer(
customer_id int auto_increment primary key,
customer_name varchar(100),
city varchar(50));

INSERT INTO customer(customer_name, city)
VALUES
('Caleb Davis', 'Mumbai'),
('Misty Herrera', 'Delhi'),
('Rick Soto', 'Bangalore'),
('Sean Haas', 'Hydrabad');

SELECT 
    s.order_id,
    s.customer_name,
    c.city,
    s.total_price
from sales s
join customer c 
on s.customer_name = c.customer_name;

