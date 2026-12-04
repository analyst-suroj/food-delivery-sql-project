 CREATE DATABASE food_delivery_db;
USE food_delivery_db;

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    restaurant_name VARCHAR(50),
    food_item VARCHAR(50),
    city VARCHAR(30),
    price INT,
    rating DECIMAL(2,1),
    delivery_time_min INT,
    status VARCHAR(20)
);
INSERT INTO orders (order_id, customer_name, restaurant_name, food_item, city, price, rating, delivery_time_min, status) VALUES
(1, 'Amit Sharma', 'Pizza Hut', 'Margherita Pizza', 'Kolkata', 350, 4.2, 35, 'Delivered'),
(2, 'Riya Das', 'Burger King', 'Chicken Burger', 'Mumbai', 220, 3.8, 25, 'Delivered'),
(3, 'Karan Mehta', 'Dominos', 'Farmhouse Pizza', 'Kolkata', 400, NULL, 40, 'Cancelled'),
(4, 'Neha Roy', 'KFC', 'Chicken Bucket', 'Delhi', 550, 4.5, NULL, 'Delivered'),
(5, 'Suraj Ghosh', 'Pizza Hut', 'Pasta Alfredo', 'Kolkata', 300, 4.0, 30, 'Delivered'),
(6, 'Priya Sen', 'McDonalds', 'Veg Burger', 'Mumbai', 150, NULL, 20, 'Pending'),
(7, 'Manav Kapoor', 'Dominos', 'Cheese Garlic Bread', 'Delhi', 180, 3.9, 28, 'Delivered'),
(8, 'Divya Iyer', 'Subway', 'Veggie Delight Sub', 'Bangalore', 250, NULL, NULL, 'Pending'),
(9, 'Rohit Verma', 'KFC', 'Zinger Burger', 'Kolkata', 210, 4.3, 22, 'Delivered'),
(10, 'Simran Kaur', 'Burger King', 'Whopper', 'Mumbai', 260, 4.1, 27, 'Cancelled');

select * from orders 
where city = 'Kolkata' ;

select * from orders 
where city = 'Kolkata' and status = 'Delivered';

select * from orders 
where city ='kolkata' or city ='Delhi';

select * from orders 
Where food_item like '%Burger%';

select * from orders 
where customer_name like 'R%';

select * from orders 
where rating is null ;

select * from orders 
where delivery_time_min is null;

select * from orders 
order by price desc;

select * from orders
order by price desc limit 3;

update orders
 set rating = 4.0
 where order_id = 3;
 
 update orders 
 set status = 'Delivered' 
 where status = 'Pending';
 
 alter table orders modify column price decimal(6,2);

DELETE FROM orders
WHERE customer_name IS NULL
   OR restaurant_name IS NULL
   OR food_item IS NULL
   OR city IS NULL 
   OR price IS NULL
   OR rating IS NULL
   OR delivery_time_min IS NULL 
   OR status IS NULL ;

select sum(price) As total_revenue 
from orders;

select city, count(*) AS total_orders 
from orders 
group by city;

select city, avg(price) as avg_price
from orders 
group by city 
having avg(price) > 200;

select customer_name,
case 
WHEN price >= 500 THEN 'High'
        WHEN price >= 200 THEN 'Medium'
        ELSE 'Low'
    END AS order_category
FROM orders;

select city , count(order_id) as city_order
from orders 
group by city ;

select city, sum(price) as revenue_city 
from orders 
group by city ;

select city , avg(price) as avg_price 
from orders
group by city ;
   
   SELECT * FROM orders ; 
 
 select count(order_id) from orders
where  status = 'Delivered';

select food_item, avg(price) from orders
where food_item  = 'Burger King';

select city, avg(price) as avarage_price from orders
group by city 
having avg(price) >300;

select status, count(order_id) from orders
group by status ;

select city, sum(price) from orders 
group by city
order by price desc ;

Select order_id,
price,
case 
    when price >= 500 then 'High'
    when price >= 200 then 'Medium'
    else 'low'
    end as order_category 
    from  orders;
    
    select price,
    case
       when price >= 500 then 'Premium'
       when price >= 200 then 'Standard'
        else 'Boudget'
        end as classify_price
        from orders;
        
        select delivery_time_min,
        case 
        when delivery_time_min <= 30 then 'fast'
        when delivery_time_min <= 60 then  'Normal'
        else 'Slow'
        end as Classify_price
        from orders;
       
       select rating,
       case 
       when rating >= 4.5 then 'Excellent'
       when rating >= 3.5 then "Good"
       else 'Needs Improvement'
       end as Classfy_customer_ratings 
       from orders;
       
       select status,
       case 
       when status = 'Delivered' then 'Completed'
       when status = 'Pending' then 'Waiting'
       when status = 'Cancelled' then 'Failed'
       else 'other'
       end as Classify_order_status
       from orders ;

select
case
        when delivery_time_min >= 30 then 'Fast'
        when delivery_time_min <= 60 then 'Normal'
else 'Slow'
end as delivery_catagory,
    count(*) as order_count
from orders
group by delivery_catagory
order by order_count desc ;

select
case
    when rating >= 4.5 then 'Excellent'
  when rating >= 3.5 then 'Good'
  else 'Need_Improvement'
end as rating_catagory,
 avg(price) as avarage_price
from orders
group by rating_catagory ;

SELECT
    CASE
        WHEN price >= 500 then 'Expensive'
    When price  >= 200 then  'Medium'
else 'Cheap'
end as new_category,
 count(order_id) as total_orders
from orders
group by new_category
order by total_orders desc;

ALTER TABLE orders
add quantity int;

ALTER TABLE orders
add revenue DECIMAL(10,2);
UPDATE orders
SET revenue = price * quantity;

SELECT * from orders;

update orders
set quantity = floor(1+ rand() * 10)
where quantity is null;

select * from orders;

SELECT city,
COUNT(order_id) as total_order,
sum(case when delivery_time_min >= 30 then 1 else 0 end) as Number_of_fast_orders ,
sum(case when delivery_time_min > 60 then 1 else 0 end) as Number_of_fast_orders
from orders
group by city
order by total_order desc ;

select restaurant_name,
       sum(case when rating >= 4.5 then 1 else 0 end ) as high_rated_count,
       sum(case when rating >= 4.5 then  revenue else 0 end) as high_rated_revanue
from orders
group by restaurant_name
order by high_rated_revanue desc ;


select city ,
 sum(revenue) as total_revanue,
 sum(case when status = 'Delivered'then revenue else 0 end) as delivered_revenue,
 sum(case when status = 'Cancelled' then revenue else 0 end) as cancel_revenue
from orders
group by city
order by delivered_revenue desc ;

SELECT
    city,
    SUM(CASE WHEN status = 'Pending' THEN 1 ELSE 0 END) AS pending_orders,
    SUM(CASE WHEN status = 'Pending' THEN revenue ELSE 0 END) AS pending_revenue
FROM orders
GROUP BY city
ORDER BY pending_revenue DESC;

-- 1. List unique values
SELECT distinct city
FROM orders;

-- 2. Count unique values
SELECT COUNT(DISTINCT city) AS unique_count
FROM orders;

select city,
 count(order_id) as total_orders,
 count(distinct customer_name) as unique_customers
from orders
group by city
order by unique_customers desc ;

select restaurant_name,
 count(order_id) as total_orders,
 count(distinct food_item) as unique_item
from orders
group by restaurant_name
order by unique_item desc ;

select city,
       count(order_id) as total_orders,
avg(rating) as avg_rating
from orders
where delivery_time_min between 20 and 45
group by city
order by total_orders desc ;

CREATE TABLE restaurants (
    restaurant_id INT AUTO_INCREMENT PRIMARY KEY,
    restaurant_name VARCHAR(100),
    partner_tier VARCHAR(20),
    commission_rate DECIMAL(4,2)
);

INSERT INTO restaurants (restaurant_name, partner_tier, commission_rate)
SELECT DISTINCT
    restaurant_name,
    'Gold',
    0.15
FROM orders;

INSERT INTO restaurants (restaurant_name, partner_tier, commission_rate)
VALUES ('New Cafe', 'Silver', 0.10);
select * from restaurants;

SELECT
    o.order_id,
    o.restaurant_name,
    o.food_item,
    r.partner_tier
FROM orders AS o
INNER JOIN restaurants AS r
    ON o.restaurant_name = r.restaurant_name
LIMIT 10;

