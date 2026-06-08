create database online_sales;
use online_sales;
create table orders(
    order_id int,
    order_date date,
    amount int,
    product_id INT
);
insert into orders values(1,'2024-01-01',100,1),
(2,'2024-03-02',150,2),
(3,'2024-05-03',200,1),
(4,'2024-04-04',250,3),
(5,'2024-02-05',300,2);
select * from orders;

select month(order_date) as month from orders;

select month(order_date) as month,count(*) as order_count from orders group by month(order_date);
select year(order_date) as year,count(*) as order_count from orders group by year(order_date);

select month(order_date) as month,sum(amount) as revenue from orders group by month(order_date);

select month(order_date) as month,count(distinct order_id) as volume from orders group by month(order_date);

select month(order_date) as month,count(distinct order_id) as volume from orders group by month(order_date) order by month(order_date);

select month(order_date) as month,count(distinct order_id) as volume from orders where order_date between '2024-01-01' and '2024-03-31' group by month(order_date);