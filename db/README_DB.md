# CampusEats — Database Overview (MVP)

## Purpose
This folder contains the database structure for the CampusEats MVP.
The database is designed to support:
- student food ordering
- restaurant order management
- basic admin control

Technology:
- MySQL
- Docker (local development)

---

## User Roles
- student — places orders, views restaurants and menu
- restaurant — manages its own orders
- admin — manages system data

---

## Tables Overview

### users
Stores all system users.
- id (PK)
- telegram_id (unique)
- phone
- role (student | restaurant | admin)
- is_verified
- created_at

### restaurants
Stores restaurants.
- id (PK)
- name
- description
- image_url
- delivery_time_min
- owner_user_id (FK → users.id)

### menu_items
Stores menu items for each restaurant.
- id (PK)
- restaurant_id (FK → restaurants.id)
- name
- price
- description
- image_url
- category

### orders
Stores student orders.
- id (PK)
- student_id (FK → users.id)
- restaurant_id (FK → restaurants.id)
- status (pending | preparing | ready | delivered)
- total_price
- created_at

### order_items
Stores items inside each order.
- id (PK)
- order_id (FK → orders.id)
- menu_item_id (FK → menu_items.id)
- quantity
- price_at_order

---

## Notes
- This database schema is designed only for MVP.
- No payment data is stored.
- No real-time tracking is implemented.
