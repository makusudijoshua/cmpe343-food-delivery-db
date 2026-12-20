-- =====================================================================
-- Data Manipulation – Updates and Deletes
-- Each SELECT shows the table before the change that follows it.
-- =====================================================================


-- UPDATE 1: Order 19 leaves the restaurant and is on its way
select
  *
from
  orders;

update orders
set
  status = 'on_the_way'
where
  order_id = 19;

update orders
set
  status = 'delivered',
  delivered_time = '2026-12-11 19:50:00'
where
  order_id = 18;

-- UPDATE 2: The driver collects the cash payment for order 18
select
  *
from
  payments;

update payments
set
  status = 'paid',
  paid_at = '2026-12-11 19:50:00'
where
  order_id = 18;

-- UPDATE 3: Driver 5 is assigned to order 20, which is now being prepared
select
  *
from
  orders;

update orders
set
  driver_id = 5,
  status = 'preparing'
where
  order_id = 20;

-- UPDATE 4: Kebab King (restaurant 4) raises all its prices by 10%
select
  *
from
  menu_items;

update menu_items
set
  price = price * 1.10
where
  restaurant_id = 4;

-- DELETE 1: The review for order 11 is removed
select
  *
from
  reviews;

delete from reviews
where
  order_id = 11;

-- DELETE 2: Customer 10 closes her account
select
  *
from
  customers;

delete from customers
where
  customer_id = 10;
