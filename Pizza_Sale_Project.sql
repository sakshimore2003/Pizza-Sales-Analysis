Create Database Project;
use Project;

select*from pizzas;
select*from pizza_types;
select*from order_details;

CREATE TABLE IF NOT EXISTS orders (
    order_id INT NOT NULL,
    order_date DATE NOT NULL,
    order_time TIME NOT NULL
);

SELECT * FROM orders;

-- retrive the total no of order placed
select count(order_id) as total_orders from orders;

-- calculate the total no of order placed
select*from order_details;
select*from pizzas;
select
sum(order_details.quantity*pizzas.price) as total_sales
from order_details join pizzas
on orders-details.pizza_id=pizzas.pizza_id; 

-- identify most common size pizza ordered
select*from pizzas;
select*from order_details;
select pizzas.size,count(order_details.order_details_id) as order_count
from pizzas join order_details
on pizzas.price_id=order_details.pizza_id
group by size;

-- determine the distribution by hour of the day
select*from orders;
select hour(order_time),count(order_id) from orders
group by hour(order_time);



