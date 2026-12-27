create database Food_Delivery_Analytics;
use Food_Delivery_Analytics;

-- PART A
select * from customers;
select * from restaurants;
select * from delivery_agents;
select * from orders;

-- 2.
desc customers;
desc restaurants;
desc delivery_agents;
desc orders;
-- 3.
show create table customers;
show create table restaurants;
show create table delivery_agents;
show create table orders;

-- 6
select * from customers limit 10;
select * from restaurants limit 10;
select * from delivery_agents limit 10;
select * from orders limit 10;

-- 7
select count(*) from customers;
select count(*) from restaurants;
select count(*) from delivery_agents;
select count(*) from orders;

-- PART B 
   -- 9.
select sum(customer_name is null), sum(email is null),
        sum(phone is null),sum(city is null),sum(signup_date is null), 
        sum(customer_segment is null) from customers;
select sum(restaurant_name is null),sum(city is null), sum(cuisine is null ),
        sum(rating is null),sum(average_prep_time_mins is null),
        sum(is_active is null) from restaurants;
select sum(agent_name is null),sum(city is null), sum(join_date is null),
	   sum(vehicle_type is null), sum(agent_rating is null) from delivery_agents;
select sum(order_date is null), sum(order_time is null), 
	   sum(order_status is null), sum(item_count is null), sum(subtotal is null),
       sum(discount is null), sum(total_amount is null), sum(payment_method is null), 
       sum(delivered_at is null) from orders;
       
 -- 10 .      
select email,count(email) as dupli_cates from customers group by email having dupli_cates >1;

-- 11.
select customer_id,count(*) from customers group by customer_id having count(*) >1;
select restaurant_id,count(*) from restaurants group by restaurant_id having count(*) >1;
select agent_id, count(*) from delivery_agents group by agent_id having count(*)>1;
select order_id,count(*) from orders group by order_id having count(*)>1;

-- 12 .
select * from orders where total_amount <=0;

-- 13.
select * from orders where discount > subtotal;

-- 14.
select * from orders where item_count <=0;

-- 15.
select * from orders where order_status+'delivered' and delivered_at is null;

-- 16.
select order_id,order_status,delivered_at from orders where order_status='canacelled' and delivered_at is not null ;

-- 17.
select order_id,discount,delivery_fee,total_amount,(subtotal-discount+delivery_fee) as calculated_amount 
   from orders where total_amount<>(subtotal - discount + delivery_fee);
   
-- 18.
select order_id,customer_id,restaurant_id,agent_id 
     from orders where customer_id is null or restaurant_id is null or agent_id is null; 
     
-- PART C
-- 19.
select * from orders where order_status='delivered';

-- 20.
select * from orders where payment_method ='upi';

-- 21.
select * from orders where total_amount>1000;

-- 22.
select * from customers where city='kochi';

-- 23.
select * from restaurants where rating>=4.5;

-- 24.
select count(*) as total_orders from orders;

-- 25.
select sum(total_amount) as total_revenue from orders where order_status='delivered';

-- 26.
select avg(total_amount) as average_order_value from orders where order_status='delivered';

-- 27.
select max(total_amount) as highest_amount,
       min(total_amount) as lowest_amount,
       avg(total_amount) as average_amount from orders;
       
-- 28.
select sum(discount) as total_discount from orders;

-- PART D
-- 29.
select customer_id,count(order_id) as total_orders from orders group by customer_id;

-- 30.
select customer_id,sum(total_amount) as total_spending from orders 
         where order_status='delivered' group by customer_id;
         
-- 31.
select customer_id,sum(total_amount) as total_spending from orders 
         where order_status='delivered' group by customer_id order by total_spending DESC limit 10;

 -- 32.
 select restaurant_id,count(order_id) AS total_orders,
      sum(total_amount) AS total_revenue from orders group by restaurant_id;

-- 33 .
select restaurant_id, sum(total_amount) as total_revenue 
    from orders where order_status = 'Delivered' group by restaurant_id
	order by total_revenue desc limit 5;

-- 34 .
select restaurant_id, avg(total_amount) as average_order_value
     from orders group by restaurant_id;

-- 35.
select r.city, count(o.order_id) as total_orders, sum(o.total_amount) as total_revenue
    from orders o join restaurants r ON o.restaurant_id = r.restaurant_id GROUP BY r.city;

-- 36.
select c.city, count(distinct c.customer_id) as total_customers, count(o.order_id) as total_orders
    from  customers c left join orders o on c.customer_id = o.customer_id group  by c.city;

-- 37.
select agent_id, count(order_id) as completed_deliveries
    from orders where order_status = 'Delivered' group by agent_id;
    
-- 38.
select city, avg(agent_rating) as average_rating from delivery_agents group by city;

-- 39.
select r.cuisine, count(o.order_id) as total_orders from  orders o join restaurants r
    on o.restaurant_id = r.restaurant_id group  by  r.cuisine order by total_orders desc limit 1;

-- 40.
select payment_method, sum(total_amount) as total_revenue
   from  orders where order_status = 'Delivered' group by payment_method;

-- 41.
select customer_id, count(order_id) as total_orders
    from orders group by  customer_id having count(order_id) > 5;
    
-- 42.
select r.restaurant_id, r.restaurant_name from restaurants r
   left join orders o on  r.restaurant_id = o.restaurant_id where o.order_id is null;

-- 43.
select d.agent_id, d.agent_name from delivery_agents d
    left join orders o on d.agent_id = o.agent_id where o.order_id is null;

-- PART E
-- 44.
select order_date, count(*) as total_orders, sum(case when order_status = 'delivered' then total_amount else 0 end) as daily_revenue
from orders
group by order_date
order by order_date;


-- 45.
select year(order_date) as order_year,
       month(order_date) as order_month,
       sum(total_amount) as monthly_revenue
  from orders where order_status = 'delivered' group by year(order_date), month(order_date) order by order_year, order_month;


-- 46. 
select
    year(order_date) as order_year,
    sum(total_amount) as yearly_revenue
  from orders where order_status = 'delivered'group by year(order_date) order by order_year;


-- 47.
select
    case
	  when dayofweek(order_date) in (1, 7) then 'weekend'
	  else 'weekday'
	  end as day_type,
    count(*) as total_orders, sum(case when order_status = 'delivered' then total_amount else 0 end) as total_revenue
from orders group by day_type;


-- 48. 
select dayname(order_date) as weekday, count(*) as total_orders
   from orders where dayofweek(order_date) between 2 and 6 group by dayname(order_date), dayofweek(order_date)
     order by total_orders desc limit 1;


-- 49. 
select
    year(order_date) as order_year,
    monthname(order_date) as order_month,
    sum(total_amount) as monthly_revenue
from orders where order_status = 'delivered' group by year(order_date), month(order_date), monthname(order_date)
order by monthly_revenue desc limit 1;


-- 50
select
    year(order_date) as order_year,
    month(order_date) as order_month,
    avg(total_amount) as monthly_aov
from orders where order_status = 'delivered' group by year(order_date), month(order_date) order by order_year, order_month;


-- 51.
select
    year(order_date) as order_year,
    sum(total_amount) as yearly_revenue
from orders where order_status = 'delivered'group by year(order_date) order by order_year;


-- 52. 
select
    case
        when order_time between '12:00:00' and '15:00:00' then 'lunch'
        when order_time between '19:00:00' and '22:00:00' then 'dinner'
    end as meal_time,
    count(*) as total_orders
from orders where order_time between '12:00:00' and '15:00:00' or order_time between '19:00:00' and '22:00:00'group by meal_time;


-- 53. 
with monthly_revenue as (
    select date_format(order_date, '%Y-%m') as order_month,sum(total_amount) as revenue
    from orders
    where order_status = 'delivered'group by order_month)
select order_month,revenue,
  round((revenue-lag(revenue) over (order by order_month)) * 100/
  lag(revenue) over (order by order_month ),2
  ) as growth_percentage from monthly_revenue;
    

-- PART F
-- 54. 
select o.order_id, c.customer_name, r.restaurant_name, o.total_amount
   from orders o
     join customers c on o.customer_id = c.customer_id
     join restaurants r on o.restaurant_id = r.restaurant_id;


-- 55. 
select o.order_id, c.city as customer_city, r.city as restaurant_city, d.agent_name
   from orders o
     join customers c on o.customer_id = c.customer_id
	 join restaurants r on o.restaurant_id = r.restaurant_id
	 join delivery_agents d on o.agent_id = d.agent_id;


-- 56. 
select c.customer_id, c.customer_name, sum(o.total_amount) as total_revenue
   from customers c
    join orders o on c.customer_id = o.customer_id where o.order_status = 'delivered' group by c.customer_id, c.customer_name;


-- 57.
select c.customer_id,c.customer_name,o.order_id
   from customers c left join orders o on c.customer_id = o.customer_id;


-- 58. 
select r.restaurant_id, r.restaurant_name, o.order_id
    from restaurants r left join orders o on r.restaurant_id = o.restaurant_id;


-- 59.
select d.agent_id, d.agent_name, count(o.order_id) as completed_orders, avg(timestampdiff(minute,
        timestamp(o.order_date, o.order_time), o.delivered_at )) as average_delivery_duration
from delivery_agents d
   left join orders o
    on d.agent_id = o.agent_id
    and o.order_status = 'delivered' group by d.agent_id, d.agent_name;
    

-- 60.
select o.order_id, c.customer_name, c.city as customer_city, r.restaurant_name, r.cuisine, d.agent_name,o.order_date, o.order_time,
    o.order_status, o.total_amount, o.payment_method, o.delivered_at
from orders o
join customers c on o.customer_id = c.customer_id
join restaurants r on o.restaurant_id = r.restaurant_id
join delivery_agents d on o.agent_id = d.agent_id;


-- 61.
select
    o.order_id,
    r.city as restaurant_city,
    d.city as agent_city
from orders o
join restaurants r on o.restaurant_id = r.restaurant_id
join delivery_agents d on o.agent_id = d.agent_id;


-- PART G
-- 62. 
select customer_id, total_spending from 
     (select customer_id, sum(total_amount) as total_spending from orders
      where order_status = 'delivered'group by customer_id) as customer_spending
      where total_spending >
      (select avg(total_spending)from 
        (select sum(total_amount) as total_spending from orders
          where order_status = 'delivered' group by customer_id) as average_spending);


-- 63. 
select restaurant_id, total_revenue from
     (select restaurant_id, sum(total_amount) as total_revenue from orders
        where order_status = 'delivered' group by restaurant_id) as restaurant_revenue
        where total_revenue > 
	(select avg(total_revenue)from 
     (select sum(total_amount) as total_revenue from orders 
      where order_status = 'delivered'group by restaurant_id) as average_revenue);


-- 64.
select * from orders where total_amount > 
   (select avg(total_amount) from orders );


-- 65. 
select restaurant_id, total_revenue from 
   (select restaurant_id, sum(total_amount) as total_revenue
    from orders where order_status = 'delivered' group by restaurant_id) as restaurant_revenue
    order by total_revenue desc limit 1 offset 1;


-- 66. 
with monthly_revenue as (
    select year(order_date) as order_year,
           month(order_date) as order_month,
           sum(total_amount) as total_revenue
    from orders where order_status = 'delivered' group by year(order_date), month(order_date))
select * from monthly_revenue order by order_year, order_month;


-- 67. 
with customer_spending as (
    select customer_id, sum(total_amount) as total_spending
    from orders where order_status = 'delivered' group by customer_id)
select * from customer_spending where total_spending > 10000;


-- 68. 
with restaurant_revenue as ( 
    select restaurant_id, sum(total_amount) as total_revenue
    from orders where order_status = 'delivered' group by restaurant_id),
  restaurant_orders as (
      select restaurant_id,count(*) as total_orders from orders group by restaurant_id)
select r.restaurant_id, r.total_revenue, o.total_orders
  from restaurant_revenue r
  join restaurant_orders o on r.restaurant_id = o.restaurant_id;


-- 69.
select customer_id, count(distinct restaurant_id) as total_restaurants
   from orders group by customer_id having count(distinct restaurant_id) > 3;


-- 70. 
select c.customer_id, c.customer_name
   from customers c where not exists 
    (select 1 from orders o where o.customer_id = c.customer_id and o.order_status = 'delivered');
    
    
   -- PART H
    -- 71.
select restaurant_id, total_revenue,
    rank() over (order by total_revenue desc) as revenue_rank from 
    ( select restaurant_id, sum(total_amount) as total_revenue from orders
       where order_status = 'delivered' group by restaurant_id) as restaurant_revenue;


-- 72. 
select customer_id, total_spending,
  dense_rank() over (order by total_spending desc) as spending_rank from 
  ( select customer_id, sum(total_amount) as total_spending from orders
    where order_status = 'delivered'group by customer_id) as customer_spending;


-- 73.
select d.agent_id,d.agent_name,
    count(o.order_id) as completed_deliveries,rank() over (order by count(o.order_id) desc) as agent_rank
    from delivery_agents d left join orders o on d.agent_id = o.agent_id and o.order_status = 'delivered'
   group by d.agent_id, d.agent_name;


-- 74. 
with daily_revenue as (
    select order_date,sum(total_amount) as total_revenue
    from orders where order_status = 'delivered'group by order_date)
select order_date,total_revenue,sum(total_revenue) over (order by order_date) as running_total
    from daily_revenue;


-- 75. 
select order_month, monthly_revenue,
    round(avg(monthly_revenue) over (order by order_month rows 2 preceding), 2) as moving_average from 
    ( select date_format(order_date, '%Y-%m') as order_month,
             sum(total_amount) as monthly_revenue
    from orders where order_status = 'delivered' group by date_format(order_date, '%Y-%m')) as monthly_data;


-- 76. 
with monthly_revenue as (
    select year(order_date) as order_year,
           month(order_date) as order_month,
           sum(total_amount) as total_revenue
    from orders where order_status = 'delivered'group by year(order_date), month(order_date)
)
select order_year,order_month,total_revenue,
    lag(total_revenue) over (order by order_year, order_month) as previous_month_revenue
from monthly_revenue;


-- 77. 
with monthly_revenue as (
    select year(order_date) as order_year,month(order_date) as order_month, sum(total_amount) as total_revenue
    from orders where order_status = 'delivered'group by year(order_date), month(order_date)
)
select order_year,order_month,total_revenue,lead(total_revenue) over (
        order by order_year, order_month) as next_month_revenue from monthly_revenue;


-- 78. 
select restaurant_id, sum(total_amount) as total_revenue,
    round( sum(total_amount) * 100.0 /sum(sum(total_amount)) over (), 2) as revenue_percentage
from orders where order_status = 'delivered'group by restaurant_id;


-- 79. 
select customer_id,min(order_date) as first_order, max(order_date) as latest_order
   from orders group by customer_id;


-- 80. 
with restaurant_revenue as (
    select r.city, r.restaurant_id, r.restaurant_name, sum(o.total_amount) as total_revenue
      from restaurants r join orders o on r.restaurant_id = o.restaurant_id
    where o.order_status = 'delivered'group by r.city, r.restaurant_id, r.restaurant_name),
restaurant_rank as (
    select city, restaurant_id, restaurant_name,total_revenue, 
        rank() over (partition by city order by total_revenue desc) as city_rank from restaurant_revenue)
select *from restaurant_rank where city_rank <= 3 order by city, city_rank;


-- PART I
-- 81. 
select c.customer_id,c.customer_name,sum(o.total_amount) as total_revenue
  from customers c join orders o on c.customer_id = o.customer_id where o.order_status = 'delivered'
     group by c.customer_id, c.customer_name order by total_revenue desc limit 5;


-- 82. 
select c.city,sum(o.total_amount) as total_revenue,
    round(sum(o.total_amount) * 100 /
	(select sum(total_amount)from orders where order_status = 'delivered'),2) as revenue_percentage
from customers c join orders o on c.customer_id = o.customer_id where o.order_status = 'delivered' group by c.city;


-- 83. 
select city from customers
union
select city from restaurants;


-- 84. 
select distinct city from customers
where city in (
select city
from restaurants);


-- 85. 
 select distinct c.city from customers c inner join restaurants r on c.city = r.city;


-- 86.
select c.customer_id,c.customer_name from customers c
   where not exists (select 1 from orders o where o.customer_id = c.customer_id);


-- 87.
select r.restaurant_id, r.restaurant_name,sum(o.total_amount) as total_revenue,
    round(sum(o.total_amount) * 100 /
	(select sum(total_amount)from orders where order_status = 'delivered'),2) as revenue_percentage
from restaurants r
join orders o on r.restaurant_id = o.restaurant_id where o.order_status = 'delivered'group by r.restaurant_id, r.restaurant_name;


-- PART J
-- 88. 
select order_id,
    timestampdiff(minute,timestamp(order_date, order_time),delivered_at) as delivery_duration
from orders where order_status = 'delivered';


-- 89.
select d.agent_id,d.agent_name,
  avg(timestampdiff(minute,timestamp(o.order_date, o.order_time),o.delivered_at)) as average_delivery_duration
from delivery_agents d
    join orders o on d.agent_id = o.agent_id where o.order_status = 'delivered'group by d.agent_id, d.agent_name;


-- 90. 
select d.agent_id, d.agent_name,
    avg(timestampdiff(minute,timestamp(o.order_date, o.order_time),o.delivered_at)) as average_delivery_duration
from delivery_agents d join orders o on d.agent_id = o.agent_id where o.order_status = 'delivered'
  group by d.agent_id, d.agent_name order by average_delivery_duration limit 5;


-- 91. 
select order_id,agent_id,
    timestampdiff(minute,timestamp(order_date, order_time),delivered_at) as delivery_duration
from orders where order_status = 'delivered'and timestampdiff(minute,timestamp(order_date, order_time),delivered_at) > 45;


-- 92.
select r.restaurant_id,r.restaurant_name,
    avg(timestampdiff(minute,timestamp(o.order_date, o.order_time),o.delivered_at)) as average_delivery_duration
from restaurants r join orders o on r.restaurant_id = o.restaurant_id where o.order_status = 'delivered'
    group by r.restaurant_id, r.restaurant_name;


-- 93. 
select count(*) as total_orders,sum(case when order_status = 'cancelled' then 1 else 0 end) as cancelled_orders,
    round(sum(case when order_status = 'cancelled' then 1 else 0 end) * 100/ count(*),2) as cancellation_rate
from orders;


-- 94. 
select d.agent_id, d.agent_name,count(o.order_id) as completed_deliveries,
    avg(timestampdiff(minute,timestamp(o.order_date, o.order_time),o.delivered_at)) as average_delivery_duration,d.agent_rating
from delivery_agents d left join orders o on d.agent_id = o.agent_id and o.order_status = 'delivered'
    group by d.agent_id, d.agent_name, d.agent_rating;
    
-- PART K
-- 95. 
select count(*) as total_orders
from orders;


-- 96.
select count(*) as delivered_orders
from orders
where order_status = 'delivered';


-- 97. 
select count(*) as total_orders, sum(case when order_status = 'cancelled' then 1 else 0 end) as cancelled_orders,
    round(sum(case when order_status = 'cancelled' then 1 else 0 end) * 100/ count(*),2) as cancellation_rate
from orders;


-- 98. 
select sum(total_amount) as total_delivered_revenue
  from orders where order_status = 'delivered';


-- 99. 
select avg(total_amount) as average_order_value
 from orders
  where order_status = 'delivered';


-- 100. 
select count(distinct restaurant_id) as active_restaurants
from orders
where order_status = 'delivered';


-- 101. 
select count(distinct customer_id) as active_customers
  from orders
   where order_status = 'delivered';


-- 102. 
select avg(timestampdiff(minute,timestamp(order_date, order_time),delivered_at)) as average_delivery_duration
from orders where order_status = 'delivered';


-- 103.
select r.restaurant_id,r.restaurant_name,sum(o.total_amount) as total_revenue
  from restaurants r
    join orders o on r.restaurant_id = o.restaurant_id where o.order_status = 'delivered'
    group by r.restaurant_id, r.restaurant_name order by total_revenue desc limit 1;


-- 104.
select c.city,sum(o.total_amount) as total_revenue
  from customers c
   join orders o on c.customer_id = o.customer_id
   where o.order_status = 'delivered'group by c.city order by total_revenue desc limit 1;


-- 105.
select d.agent_id,d.agent_name,
    count(o.order_id) as completed_deliveries from delivery_agents d join orders o on d.agent_id = o.agent_id
where o.order_status = 'delivered' group by d.agent_id, d.agent_name order by completed_deliveries desc limit 1;