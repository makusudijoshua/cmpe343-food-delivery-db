-- Q1 : List the active restaurants with their city and opening hours, sorted by city, then name
select
  name as restaurant,
  city,
  open_time as opens,
  close_time as closes
from
  restaurants
where
  is_active = true
order by
  city,
  name;

-- Q2 : Show each customer's full name in one column, their last name in capitals, and their email domain (e.g. mail.com)
select
  first_name || ' ' || UPPER(last_name) as full_name,
  SPLIT_PART(email, '@', 2) as email_domain
from
  customers;

-- Q3 : How many orders are there per status?
select
  status,
  COUNT(*) as number_of_orders
from
  orders
group by
  status
order by
  number_of_orders desc;

-- Q4 : for each restaurant (by name), the number of menu items, the cheapest and most expensive price, and the average price.
select
  restaurants.name as restaurant,
  COUNT(*) as number_of_menu_items,
  MIN(price) as cheapest_price,
  MAX(price) as most_expensive_price,
  ROUND(AVG(price), 2) as average_price
from
  menu_items
  join restaurants on menu_items.restaurant_id = restaurants.restaurant_id
group by
  restaurants.name
order by
  restaurants.name;

-- Q5: the total of each order, with the customer's name and the restaurant's name
select
  orders.order_id,
  customers.first_name || ' ' || customers.last_name as customer_name,
  restaurants.name as restaurant_name,
  SUM(quantity * unit_price) as order_total
from
  order_items
  join orders on orders.order_id = order_items.order_id
  join customers on orders.customer_id = customers.customer_id
  join restaurants on orders.restaurant_id = restaurants.restaurant_id
group by
  orders.order_id,
  customers.first_name,
  customers.last_name,
  restaurants.name
order by
  orders.order_id;

-- Q6 : revenue per restaurant, from delivered orders only, highest first.
select
  restaurants.name as restaurant,
  COUNT(distinct orders.order_id) as delivered_orders,
  SUM(order_items.quantity * order_items.unit_price) as revenue
from
  order_items
  join orders on order_items.order_id = orders.order_id
  join restaurants on orders.restaurant_id = restaurants.restaurant_id
where
  orders.status = 'delivered'
group by
  restaurants.name
order by
  revenue desc;

-- Q7 : What are the revenue and number of orders per month (delivered orders)?
select
  TO_CHAR(orders.order_time, 'YYYY-MM') as month,
  COUNT(distinct orders.order_id) as number_of_orders,
  SUM(order_items.quantity * order_items.unit_price) as revenue
from
  orders
  join order_items on orders.order_id = order_items.order_id
where
  orders.status = 'delivered'
group by
  TO_CHAR(orders.order_time, 'YYYY-MM')
order by
  month;

-- Q8 : What is the average delivery time in minutes for each driver?
select
  drivers.first_name || ' ' || drivers.last_name as driver,
  drivers.vehicle_type,
  COUNT(*) as deliveries,
  ROUND(
    AVG(
      EXTRACT(
        EPOCH
        from
          (orders.delivered_time - orders.order_time)
      ) / 60
    ),
    1
  ) as avg_delivery_minutes
from
  orders
  join drivers on orders.driver_id = drivers.driver_id
where
  orders.status = 'delivered'
group by
  drivers.driver_id,
  drivers.first_name,
  drivers.last_name,
  drivers.vehicle_type
order by
  avg_delivery_minutes;

-- Q9 : What are the three busiest hours of the day?
select
  EXTRACT(
    hour
    from
      order_time
  ) as hour_of_day,
  COUNT(*) as number_of_orders
from
  orders
group by
  EXTRACT(
    hour
    from
      order_time
  )
order by
  number_of_orders desc,
  hour_of_day
limit
  3;

-- Q10 :  What is the average rating of each restaurant that has at least 2 reviews?
select
  restaurants.name as restaurant,
  COUNT(reviews.review_id) as number_of_reviews,
  ROUND(AVG(reviews.rating), 2) as average_rating
from
  reviews
  join orders on reviews.order_id = orders.order_id
  join restaurants on orders.restaurant_id = restaurants.restaurant_id
group by
  restaurants.name
having
  COUNT(reviews.review_id) >= 2
order by
  average_rating desc;

--Q11 : Which customers have never placed an order?
select
  customers.customer_id,
  customers.first_name || ' ' || customers.last_name as customer,
  customers.email,
  customers.created_at::date as joined_on
from
  customers
  left join orders on customers.customer_id = orders.customer_id
where
  orders.order_id is null;

--Q12 : How many completed deliveries does each driver have, including drivers with none?
select
  drivers.first_name || ' ' || drivers.last_name as driver,
  drivers.vehicle_type,
  drivers.hire_date,
  CURRENT_DATE - drivers.hire_date as days_employed,
  COUNT(orders.order_id) as completed_deliveries
from
  drivers
  left join orders on drivers.driver_id = orders.driver_id
  and orders.status = 'delivered'
group by
  drivers.driver_id,
  drivers.first_name,
  drivers.last_name,
  drivers.vehicle_type,
  drivers.hire_date
order by
  completed_deliveries desc;

--Q13 : Which menu items are priced above the average price of all menu items?
select
  menu_items.name as item,
  restaurants.name as restaurant,
  menu_items.price,
  ROUND(
    (
      select
        AVG(price)
      from
        menu_items
    ),
    2
  ) as overall_average
from
  menu_items
  join restaurants on menu_items.restaurant_id = restaurants.restaurant_id
where
  menu_items.price > (
    select
      AVG(price)
    from
      menu_items
  )
order by
  menu_items.price desc;

--Q14 : What are the top 3 best-selling dishes by quantity sold?
select
  menu_items.name as item,
  restaurants.name as restaurant,
  SUM(order_items.quantity) as quantity_sold,
  SUM(order_items.quantity * order_items.unit_price) as sales_amount
from
  order_items
  join menu_items on order_items.item_id = menu_items.item_id
  join restaurants on menu_items.restaurant_id = restaurants.restaurant_id
  join orders on order_items.order_id = orders.order_id
where
  orders.status <> 'cancelled'
group by
  menu_items.name,
  restaurants.name
order by
  quantity_sold desc,
  sales_amount desc
limit
  3;

--Q15 : For each customer, how much have they spent in total (paid orders), how many paid orders have they placed, and how many days has it been since their last order?
select
  customers.first_name || ' ' || customers.last_name as customer,
  COUNT(payments.payment_id) as paid_orders,
  SUM(payments.amount) as total_spent,
  MAX(orders.order_time)::date as last_order_date,
  CURRENT_DATE - MAX(orders.order_time)::date as days_since_last_order
from
  customers
  join orders on customers.customer_id = orders.customer_id
  join payments on orders.order_id = payments.order_id
where
  payments.status = 'paid'
group by
  customers.customer_id,
  customers.first_name,
  customers.last_name
order by
  total_spent desc;
