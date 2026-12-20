-- =====================================================================
-- Online Food Delivery Platform – Data Definition (DDL)
-- 9 tables. Parent tables are created before the tables that reference
-- them, because a foreign key can only point to a table that exists.
-- =====================================================================


-- CUSTOMERS: people who order on the platform
-- email is UNIQUE (it identifies the account); phone is optional
create table customers (
  customer_id SERIAL primary key,
  first_name VARCHAR(50) not null,
  last_name VARCHAR(50) not null,
  email VARCHAR(100) not null unique,
  phone_number VARCHAR(20),
  created_at TIMESTAMP not null default now()
);

-- RESTAURANTS: partner restaurants in the five cities covered
-- is_active = false removes a restaurant without deleting its history
create table restaurants (
  restaurant_id SERIAL primary key,
  name VARCHAR(100) not null,
  cuisine VARCHAR(50) not null,
  phone_number VARCHAR(20),
  city VARCHAR(50) not null check (
    city in (
      'Nicosia',
      'Kyrenia',
      'Famagusta',
      'Morphou',
      'Iskele'
    )
  ),
  open_time TIME not null,
  close_time TIME not null,
  is_active BOOLEAN not null default true
);

-- DRIVERS: delivery staff; each phone number belongs to one driver
create table drivers (
  driver_id SERIAL primary key,
  first_name VARCHAR(50) not null,
  last_name VARCHAR(50) not null,
  phone_number VARCHAR(20) not null unique,
  vehicle_type VARCHAR(50) not null check (vehicle_type in ('motorbike', 'car', 'bicycle')),
  hire_date DATE not null default CURRENT_DATE
);

-- ADDRESSES: a customer can save several delivery addresses (1 : N)
-- ON DELETE CASCADE: an address is removed together with its customer
-- is_default marks the address pre-selected when ordering
create table addresses (
  address_id SERIAL primary key,
  customer_id INT not null references customers (customer_id) on delete cascade,
  label VARCHAR(20) not null default 'home',
  street VARCHAR(150) not null,
  city VARCHAR(50) not null check (
    city in (
      'Nicosia',
      'Kyrenia',
      'Famagusta',
      'Morphou',
      'Iskele'
    )
  ),
  is_default BOOLEAN not null default false
);

-- MENU_ITEMS: dishes and drinks offered by each restaurant (1 : N)
-- NUMERIC(8,2) stores money exactly; is_available hides an item
-- without deleting it from past orders
create table menu_items (
  item_id SERIAL primary key,
  restaurant_id INT not null references restaurants (restaurant_id),
  name VARCHAR(100) not null,
  category VARCHAR(50) not null,
  price NUMERIC(8, 2) not null check (price > 0),
  is_available BOOLEAN not null default true
);

-- ORDERS: one order from one customer to one restaurant, delivered
-- to one of the customer's addresses
-- driver_id is nullable: no driver is assigned while an order is 'placed'
-- ON DELETE SET NULL: if a driver leaves, the order stays
-- The order total is not stored; it is calculated from order_items
create table orders (
  order_id SERIAL primary key,
  customer_id INT not null references customers (customer_id),
  restaurant_id INT not null references restaurants (restaurant_id),
  address_id INT not null references addresses (address_id),
  driver_id INT references drivers (driver_id) on delete set null,
  status VARCHAR(20) not null default 'placed' check (
    status in (
      'placed',
      'preparing',
      'on_the_way',
      'delivered',
      'cancelled'
    )
  ),
  order_time TIMESTAMP not null default now(),
  delivered_time TIMESTAMP check (delivered_time > order_time)
);

-- ORDER_ITEMS: junction table resolving the M : N between orders
-- and menu items; composite primary key (order_id, item_id)
-- unit_price keeps the price paid, so later price changes do not
-- alter past orders
create table order_items (
  order_id INT not null references orders (order_id) on delete cascade,
  item_id INT not null references menu_items (item_id),
  quantity INT not null default 1 check (quantity > 0),
  unit_price NUMERIC(8, 2) not null check (unit_price > 0),
  primary key (order_id, item_id)
);

-- PAYMENTS: exactly one payment per order (UNIQUE makes it 1 : 1)
-- paid_at stays NULL while the payment is pending
create table payments (
  payment_id SERIAL primary key,
  order_id INT not null unique references orders (order_id),
  amount NUMERIC(10, 2) not null check (amount >= 0),
  method VARCHAR(20) not null check (method in ('card', 'cash', 'online')),
  status VARCHAR(20) not null default 'pending' check (status in ('pending', 'paid', 'refunded')),
  paid_at TIMESTAMP
);

-- REVIEWS: at most one review per order, rated from 1 to 5
create table reviews (
  review_id SERIAL primary key,
  order_id INT not null unique references orders (order_id) on delete cascade,
  rating SMALLINT not null check (rating between 1 and 5),
  comment TEXT,
  review_date DATE not null default CURRENT_DATE
);
