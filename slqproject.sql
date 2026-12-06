create database project;
use project;
SELECT * FROM project.df_orders;
select * from project.df_customers;
SELECT * FROM project.df_orderitems;

-- 1 Total number of orders per customer
select customer_id, count(order_id) as total_orders
from df_orders
group by customer_id
order by total_orders limit 10;

-- 2 Total shipping collected per seller
select seller_id, sum(shipping_charges) as total_shipping_collected
from df_orderitems
group by seller_id
order by total_shipping_collected desc limit 10;

-- 3 Total number of orders placed each day	
select date(order_purchase_timestamp) as order_date, count(order_id) as total_orders
from df_orders
group by date(order_purchase_timestamp)
order by order_date desc limit 10;


-- 4 Total number of products sold by each seller
select seller_id, count(product_id) as total_products_sold
from df_orderitems
group by seller_id
having COUNT(product_id) > 1
order by total_products_sold desc limit 10;

-- 5 Average product price per seller
select seller_id, avg(price) as avg_price
from df_orderitems
group by seller_id
having avg(price) > 1000
order by avg_price desc limit 5;

-- 6 Average shipping charge per seller
select seller_id, avg(shipping_charges) as avg_shipping
from df_orderitems
group by seller_id
having avg(shipping_charges) > 50 limit 10;

-- 7 all orders with customer city, state  ( join )
select o.order_id, c.customer_city, c.customer_state
from df_orders as o inner join df_customers c 
ON o.customer_id = c.customer_id;

-- 8 total number of orders by each customer
select c.customer_id, c.customer_city, count(o.order_id) as total_orders
from df_customers c
left join df_orders o on c.customer_id = o.customer_id
group by c.customer_id, c.customer_city
order by total_orders desc;

-- 9 total orders by per city
select c.customer_city, count(o.order_id) as total_orders
from df_customers c
inner join df_orders o on c.customer_id = o.customer_id
group by c.customer_city
having count(o.order_id) >= 1
order by total_orders desc limit 10;

-- 10 total shipping charges per order
select o.order_id, SUM(oi.shipping_charges) as total_shipping
from df_orders o
left outer join df_orderitems oi on o.order_id = oi.order_id
group by o.order_id
having sum(oi.shipping_charges) > 100
order by total_shipping desc limit 10;

-- 11 number of products sold per order
select o.order_id, count(oi.product_id) as total_products
from df_orders o
inner join df_orderitems oi on o.order_id = oi.order_id
group by o.order_id ;

-- 12 top customers by total order count and spend
select c.customer_id,c.customer_city, count(distinct o.order_id) as total_orders,SUM(oi.price + oi.shipping_charges) as total_spent
from df_customers c
inner join df_orders o on c.customer_id = o.customer_id
inner join df_orderitems oi on o.order_id = oi.order_id
group by c.customer_id, c.customer_city
order by total_spent desc limit 5;

--  13 total spending per customer city
select c.customer_city, sum(oi.price + oi.shipping_charges) as total_spent
from df_customers c left join df_orders o 
on c.customer_id = o.customer_id
left join df_orderitems oi on o.order_id = oi.order_id
group by c.customer_city
order by total_spent desc limit 10;
-- 8 Which city has Highest revenue --
SELECT 
    c.customer_city,
    SUM(oi.price + oi.shipping_charges) AS total_spent
FROM df_customers c
LEFT JOIN df_orders o 
       ON c.customer_id = o.customer_id
LEFT JOIN df_orderitems oi 
       ON o.order_id = oi.order_id
GROUP BY c.customer_city
ORDER BY total_spent DESC LIMIT 1;

-- 9. Find the orders whose price is greater than average price of all time (sub query)
SELECT order_id, price
FROM df_orderItems
WHERE price > (SELECT AVG(price) FROM df_orderItems) limit 10;

-- 15 customers who placed more orders than the total number of orders per customer
select customer_id, count(order_id) as total_orders
from df_orders
where customer_id in( select distinct customer_id from df_customers)
group by customer_id;

-- Display the city & state of order date of 2017 --
SELECT 
    c.customer_city,
    c.customer_state,
    o.order_purchase_timestamp
FROM df_orders o
JOIN df_customers c 
      ON o.customer_id = c.customer_id
WHERE year(o.order_purchase_timestamp) = 2017;

SELECT order_id, price
FROM df_orderItems
WHERE price > (SELECT AVG(price) FROM df_orderItems)
LIMIT 10;

SELECT order_id, order_purchase_timestamp
FROM df_orders
WHERE order_purchase_timestamp >
      (SELECT AVG(order_purchase_timestamp) FROM df_orders)
LIMIT 10;


SELECT 
    AVG(TIMESTAMPDIFF(HOUR, 
        order_purchase_timestamp, 
        order_approved_at)) AS avg_approval_time_hours
FROM df_orders;

-- Top month (year-month) with highest number of orders
SELECT DATE_FORMAT(order_purchase_timestamp,'%Y-%m') AS Date,
       COUNT(*) AS orders_count
FROM df_orders
GROUP BY date
ORDER BY orders_count DESC
LIMIT 10;

select customer_id, count(order_id) as total_orders
from df_orders
where customer_id in( select distinct customer_id from df_customers)
group by customer_id;

SELECT DATE(order_purchase_timestamp) AS order_date,
       COUNT(*) AS total_orders
FROM df_orders
GROUP BY DATE(order_purchase_timestamp) 
order by total_orders desc;