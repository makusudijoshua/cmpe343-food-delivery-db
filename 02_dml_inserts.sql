-- =====================================================================
-- RESTART IDENTITY resets the SERIAL counters back to 1.
-- =====================================================================
truncate table reviews,
payments,
order_items,
orders,
menu_items,
addresses,
drivers,
restaurants,
customers RESTART IDENTITY;

-- ---------------------------------------------------------------------
-- 1. customers (10)  -- customer 10 (Grace) never orders
-- ---------------------------------------------------------------------
insert into
  customers (
    first_name,
    last_name,
    email,
    phone_number,
    created_at
  )
values
  (
    'John',
    'Smith',
    'john.smith@mail.com',
    '+90 533 112 3344',
    '2026-06-12 10:15:00'
  ),
  (
    'Marie',
    'Dubois',
    'marie.dubois@mail.com',
    null,
    '2026-06-20 18:40:00'
  ),
  (
    'David',
    'Johnson',
    'david.johnson@mail.com',
    '+90 548 221 4455',
    '2026-07-03 09:05:00'
  ),
  (
    'Sarah',
    'Williams',
    'sarah.williams@mail.com',
    '+90 542 331 5566',
    '2026-07-15 14:30:00'
  ),
  (
    'Ahmed',
    'Hassan',
    'ahmed.hassan@mail.com',
    '+90 533 441 6677',
    '2026-08-01 20:10:00'
  ),
  (
    'Emily',
    'Brown',
    'emily.brown@mail.com',
    null,
    '2026-08-19 11:45:00'
  ),
  (
    'Kevin',
    'Mensah',
    'kevin.mensah@mail.com',
    '+90 548 551 7788',
    '2026-09-02 16:20:00'
  ),
  (
    'Laura',
    'Martin',
    'laura.martin@mail.com',
    '+90 542 661 8899',
    '2026-09-21 13:00:00'
  ),
  (
    'Daniel',
    'Okafor',
    'daniel.okafor@mail.com',
    '+90 533 771 9900',
    '2026-10-10 19:35:00'
  ),
  (
    'Grace',
    'Lee',
    'grace.lee@mail.com',
    '+90 548 881 0011',
    '2026-11-05 08:50:00'
  );

-- ---------------------------------------------------------------------
-- 2. restaurants (6)  -- Sea Breeze is inactive and has no orders
-- ---------------------------------------------------------------------
insert into
  restaurants (
    name,
    cuisine,
    phone_number,
    city,
    open_time,
    close_time,
    is_active
  )
values
  (
    'Pizza Palace',
    'Italian',
    '+90 392 227 1001',
    'Nicosia',
    '10:00',
    '23:00',
    true
  ),
  (
    'Burger House',
    'American',
    '+90 392 227 1002',
    'Nicosia',
    '11:00',
    '23:30',
    true
  ),
  (
    'Golden Dragon',
    'Chinese',
    '+90 392 815 2003',
    'Kyrenia',
    '12:00',
    '22:30',
    true
  ),
  (
    'Kebab King',
    'Turkish',
    '+90 392 366 3004',
    'Famagusta',
    '10:30',
    '23:00',
    true
  ),
  (
    'Green Bowl',
    'Healthy',
    '+90 392 227 4005',
    'Nicosia',
    '08:00',
    '20:00',
    true
  ),
  (
    'Sea Breeze Fish',
    'Seafood',
    '+90 392 371 5006',
    'Iskele',
    '12:00',
    '22:00',
    false
  );

-- ---------------------------------------------------------------------
-- 3. drivers (5)  -- Tom (driver 5) has no deliveries yet
-- ---------------------------------------------------------------------
insert into
  drivers (
    first_name,
    last_name,
    phone_number,
    vehicle_type,
    hire_date
  )
values
  (
    'Michael',
    'Adams',
    '+90 533 900 1001',
    'motorbike',
    '2025-02-10'
  ),
  (
    'James',
    'Wilson',
    '+90 548 900 1002',
    'car',
    '2025-06-01'
  ),
  (
    'Peter',
    'Clark',
    '+90 542 900 1003',
    'motorbike',
    '2025-11-15'
  ),
  (
    'Samuel',
    'Osei',
    '+90 533 900 1004',
    'bicycle',
    '2026-03-01'
  ),
  (
    'Tom',
    'Baker',
    '+90 548 900 1005',
    'car',
    '2026-10-20'
  );

-- ---------------------------------------------------------------------
-- 4. addresses (12)  -- customers 1 and 5 have two addresses each
-- ---------------------------------------------------------------------
insert into
  addresses (customer_id, label, street, city, is_default)
values
  (1, 'Home', 'Ataturk Street 15', 'Nicosia', true), -- 1
  (1, 'Work', 'Dereboyu Avenue 40', 'Nicosia', false), -- 2
  (2, 'Home', 'Harbour Road 8', 'Kyrenia', true), -- 3
  (
    3,
    'Campus',
    'CIU Dormitory B, Room 12',
    'Nicosia',
    true
  ),
  (4, 'Home', 'Salamis Road 22', 'Famagusta', true),
  (
    5,
    'Home',
    'Mehmet Akif Street 5',
    'Nicosia',
    true
  ),
  (5, 'Work', 'Kyrenia Avenue 101', 'Kyrenia', false),
  (6, 'Home', 'Long Beach Road 3', 'Iskele', true),
  (
    7,
    'Campus',
    'CIU Dormitory A, Room 7',
    'Nicosia',
    true
  ), -- 9
  (8, 'Home', 'Main Street 18', 'Morphou', true),
  (9, 'Home', 'Palm Beach Road 9', 'Famagusta', true),
  (10, 'Home', 'Ozankoy Street 2', 'Kyrenia', true);

-- ---------------------------------------------------------------------
-- 5. menu_items (22)  -- Green Tea is currently unavailable
-- ---------------------------------------------------------------------
insert into
  menu_items (
    restaurant_id,
    name,
    category,
    price,
    is_available
  )
values
  -- Pizza Palace (1)
  (1, 'Margherita Pizza', 'Main', 220.00, true),
  (1, 'Pepperoni Pizza', 'Main', 260.00, true),
  (1, 'Garlic Bread', 'Starter', 90.00, true),
  (1, 'Tiramisu', 'Dessert', 120.00, true),
  (1, 'Cola', 'Drink', 40.00, true),
  -- Burger House (2)
  (2, 'Classic Burger', 'Main', 240.00, true),
  (2, 'Cheeseburger', 'Main', 270.00, true),
  (2, 'French Fries', 'Side', 80.00, true),
  (2, 'Milkshake', 'Drink', 110.00, true),
  -- Golden Dragon (3)
  (3, 'Sweet and Sour Chicken', 'Main', 280.00, true),
  (3, 'Spring Rolls', 'Starter', 100.00, true),
  (3, 'Fried Rice', 'Side', 90.00, true),
  (3, 'Green Tea', 'Drink', 35.00, false),
  -- Kebab King (4)
  (4, 'Adana Kebab', 'Main', 300.00, true),
  (4, 'Chicken Shish', 'Main', 260.00, true),
  (4, 'Lentil Soup', 'Starter', 70.00, true),
  (4, 'Baklava', 'Dessert', 130.00, true),
  (4, 'Ayran', 'Drink', 30.00, true),
  -- Green Bowl (5)
  (5, 'Caesar Salad', 'Main', 200.00, true),
  (5, 'Quinoa Bowl', 'Main', 230.00, true),
  (5, 'Fresh Orange Juice', 'Drink', 60.00, true),
  -- Sea Breeze Fish (6)
  (6, 'Grilled Sea Bass', 'Main', 450.00, true);

-- ---------------------------------------------------------------------
-- 6. orders (20)  -- Sept to Dec 2026
--    16 delivered, 2 cancelled, 1 on_the_way, 1 preparing, 1 placed
--    driver_id is NULL for the 'placed' order and one cancelled order
-- ---------------------------------------------------------------------
insert into
  orders (
    customer_id,
    restaurant_id,
    address_id,
    driver_id,
    status,
    order_time,
    delivered_time
  )
values
  (
    1,
    1,
    1,
    1,
    'delivered',
    '2026-09-03 19:20:00',
    '2026-09-03 19:52:00'
  ),
  (
    3,
    2,
    4,
    2,
    'delivered',
    '2026-09-07 13:05:00',
    '2026-09-07 13:35:00'
  ),
  (
    5,
    4,
    6,
    1,
    'delivered',
    '2026-09-12 20:10:00',
    '2026-09-12 20:48:00'
  ),
  (
    2,
    3,
    3,
    3,
    'delivered',
    '2026-09-18 12:40:00',
    '2026-09-18 13:15:00'
  ),
  (
    4,
    4,
    5,
    2,
    'delivered',
    '2026-09-25 21:15:00',
    '2026-09-25 21:50:00'
  ),
  (
    1,
    2,
    2,
    1,
    'delivered',
    '2026-10-02 12:30:00',
    '2026-10-02 12:58:00'
  ),
  (
    6,
    5,
    8,
    4,
    'delivered',
    '2026-10-06 09:10:00',
    '2026-10-06 09:55:00'
  ),
  (
    7,
    1,
    9,
    3,
    'delivered',
    '2026-10-11 20:45:00',
    '2026-10-11 21:20:00'
  ),
  (
    8,
    4,
    10,
    2,
    'delivered',
    '2026-10-15 19:30:00',
    '2026-10-15 20:20:00'
  ),
  (
    3,
    1,
    4,
    null,
    'cancelled',
    '2026-10-19 22:05:00',
    null
  ),
  (
    9,
    3,
    11,
    1,
    'delivered',
    '2026-10-24 19:55:00',
    '2026-10-24 20:35:00'
  ),
  (
    5,
    3,
    7,
    3,
    'delivered',
    '2026-10-30 13:20:00',
    '2026-10-30 13:52:00'
  ),
  (
    1,
    4,
    1,
    2,
    'delivered',
    '2026-11-04 20:00:00',
    '2026-11-04 20:30:00'
  ),
  (
    4,
    2,
    5,
    1,
    'delivered',
    '2026-11-09 19:40:00',
    '2026-11-09 20:15:00'
  ),
  (
    2,
    5,
    3,
    4,
    'cancelled',
    '2026-11-14 11:30:00',
    null
  ),
  (
    6,
    1,
    8,
    3,
    'delivered',
    '2026-11-20 20:25:00',
    '2026-11-20 21:05:00'
  ),
  (
    7,
    2,
    9,
    2,
    'delivered',
    '2026-11-28 21:10:00',
    '2026-11-28 21:38:00'
  ),
  (
    9,
    4,
    11,
    1,
    'on_the_way',
    '2026-12-11 19:15:00',
    null
  ),
  (
    8,
    1,
    10,
    3,
    'preparing',
    '2026-12-11 19:40:00',
    null
  ),
  (
    5,
    5,
    6,
    null,
    'placed',
    '2026-12-11 20:05:00',
    null
  );

-- ---------------------------------------------------------------------
-- 7. order_items (42)  -- unit_price = menu price at time of order
-- ---------------------------------------------------------------------
insert into
  order_items (order_id, item_id, quantity, unit_price)
values
  (1, 1, 1, 220.00),
  (1, 5, 2, 40.00),
  (2, 6, 2, 240.00),
  (2, 8, 1, 80.00),
  (3, 14, 1, 300.00),
  (3, 16, 1, 70.00),
  (3, 18, 2, 30.00),
  (4, 10, 1, 280.00),
  (4, 11, 1, 100.00),
  (4, 13, 1, 35.00),
  (5, 15, 2, 260.00),
  (5, 17, 1, 130.00),
  (6, 7, 1, 270.00),
  (6, 9, 1, 110.00),
  (7, 19, 1, 200.00),
  (7, 21, 1, 60.00),
  (8, 2, 1, 260.00),
  (8, 3, 1, 90.00),
  (8, 4, 1, 120.00),
  (9, 14, 2, 300.00),
  (9, 18, 2, 30.00),
  (10, 1, 2, 220.00),
  (11, 10, 2, 280.00),
  (11, 12, 2, 90.00),
  (12, 11, 1, 100.00),
  (12, 12, 1, 90.00),
  (13, 15, 1, 260.00),
  (13, 16, 2, 70.00),
  (14, 6, 1, 240.00),
  (14, 8, 2, 80.00),
  (14, 9, 1, 110.00),
  (15, 20, 1, 230.00),
  (16, 2, 2, 260.00),
  (16, 5, 2, 40.00),
  (17, 7, 2, 270.00),
  (17, 8, 1, 80.00),
  (18, 14, 1, 300.00),
  (18, 17, 2, 130.00),
  (19, 1, 1, 220.00),
  (19, 3, 1, 90.00),
  (20, 20, 1, 230.00),
  (20, 21, 2, 60.00);

-- ---------------------------------------------------------------------
-- 8. payments (20)  -- one per order, amount = order total
--    cancelled orders were refunded; cash orders not yet delivered are pending
-- ---------------------------------------------------------------------
insert into
  payments (order_id, amount, method, status, paid_at)
values
  (1, 300.00, 'card', 'paid', '2026-09-03 19:20:00'),
  (2, 560.00, 'cash', 'paid', '2026-09-07 13:35:00'),
  (
    3,
    430.00,
    'online',
    'paid',
    '2026-09-12 20:10:00'
  ),
  (4, 415.00, 'card', 'paid', '2026-09-18 12:40:00'),
  (5, 650.00, 'cash', 'paid', '2026-09-25 21:50:00'),
  (6, 380.00, 'card', 'paid', '2026-10-02 12:30:00'),
  (
    7,
    260.00,
    'online',
    'paid',
    '2026-10-06 09:10:00'
  ),
  (8, 470.00, 'cash', 'paid', '2026-10-11 21:20:00'),
  (9, 660.00, 'card', 'paid', '2026-10-15 19:30:00'),
  (
    10,
    440.00,
    'card',
    'refunded',
    '2026-10-19 22:05:00'
  ),
  (11, 740.00, 'cash', 'paid', '2026-10-24 20:35:00'),
  (
    12,
    190.00,
    'online',
    'paid',
    '2026-10-30 13:20:00'
  ),
  (13, 400.00, 'card', 'paid', '2026-11-04 20:00:00'),
  (14, 510.00, 'cash', 'paid', '2026-11-09 20:15:00'),
  (
    15,
    230.00,
    'online',
    'refunded',
    '2026-11-14 11:30:00'
  ),
  (16, 600.00, 'card', 'paid', '2026-11-20 20:25:00'),
  (
    17,
    620.00,
    'online',
    'paid',
    '2026-11-28 21:10:00'
  ),
  (18, 560.00, 'cash', 'pending', null),
  (19, 310.00, 'card', 'paid', '2026-12-11 19:40:00'),
  (20, 350.00, 'cash', 'pending', null);

-- ---------------------------------------------------------------------
-- 9. reviews (11)  -- only delivered orders; two have no comment
-- ---------------------------------------------------------------------
insert into
  reviews (order_id, rating, comment, review_date)
values
  (
    1,
    5,
    'Hot and fresh, arrived quickly.',
    '2026-09-03'
  ),
  (
    2,
    4,
    'Good burgers, fries were a bit cold.',
    '2026-09-07'
  ),
  (
    3,
    5,
    'Best Adana kebab I have had.',
    '2026-09-13'
  ),
  (
    4,
    3,
    'Tasty, but the delivery took a while.',
    '2026-09-18'
  ),
  (5, 4, null, '2026-09-26'),
  (7, 2, 'The salad was not fresh.', '2026-10-06'),
  (8, 5, 'Perfect pizza night.', '2026-10-12'),
  (9, 4, 'Big portions, good value.', '2026-10-16'),
  (
    11,
    1,
    'Order arrived cold and very late.',
    '2026-10-25'
  ),
  (13, 5, null, '2026-11-05'),
  (16, 4, 'Good as usual.', '2026-11-21');
