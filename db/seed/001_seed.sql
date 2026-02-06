-- USERS
INSERT INTO users (telegram_id, username, phone, role, is_verified) VALUES
(1111111111, 'admin', '+998900000001', 'admin', TRUE),
(2222222222, 'plov_owner', '+998900000002', 'restaurant', TRUE),
(3333333333, NULL, '+998900000003', 'student', TRUE),
(4444444444, NULL, '+998900000004', 'student', FALSE);

-- RESTAURANTS
INSERT INTO restaurants (name, description, delivery_time_min, rating_avg, owner_user_id) VALUES
('Plov Center', 'Traditional Uzbek plov', 25, 4.6, 2),
('Lagman House', 'Homemade lagman and soups', 30, 4.4, 2);

-- MENU ITEMS
INSERT INTO menu_items (restaurant_id, name, price, category, weight_grams, calories, position) VALUES
(1, 'Plov', 35000, 'Main', 350, 650, 1),
(1, 'Achichuk', 12000, 'Salad', 150, 120, 2),
(2, 'Lagman', 32000, 'Main', 400, 700, 1),
(2, 'Manti', 28000, 'Main', 300, 600, 2);

-- ORDERS
INSERT INTO orders (student_id, restaurant_id, status, total_price, comment, delivery_time_estimate) VALUES
(3, 1, 'pending', 47000, 'No onion please', 25),
(3, 2, 'preparing', 60000, NULL, 30);

-- ORDER ITEMS
INSERT INTO order_items (order_id, menu_item_id, quantity, price_at_order) VALUES
(1, 1, 1, 35000),
(1, 2, 1, 12000),
(2, 3, 1, 32000),
(2, 4, 1, 28000);

-- REVIEWS
INSERT INTO reviews (user_id, restaurant_id, rating, comment) VALUES
(3, 1, 5, 'Very tasty plov'),
(3, 2, 4, 'Good lagman');
