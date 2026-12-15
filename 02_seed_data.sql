USE ecommerce_analytics;

INSERT INTO customers (full_name, email, city, signup_date) VALUES
('Aarav Sharma', 'aarav.sharma@example.com', 'Bengaluru', '2025-01-15'),
('Priya Verma', 'priya.verma@example.com', 'Pune', '2025-02-10'),
('Rohan Mehta', 'rohan.mehta@example.com', 'Hyderabad', '2025-03-05'),
('Sneha Nair', 'sneha.nair@example.com', 'Chennai', '2025-04-12'),
('Vikram Singh', 'vikram.singh@example.com', 'Delhi', '2025-05-20');

INSERT INTO products (product_name, category, unit_price, stock_quantity) VALUES
('Wireless Mechanical Keyboard', 'Electronics', 3500.00, 40),
('Noise Cancelling Headphones', 'Electronics', 7200.00, 25),
('Ergonomic Laptop Stand', 'Accessories', 1200.00, 60),
('USB-C Multiport Hub', 'Accessories', 2100.00, 35),
('27-Inch IPS Monitor', 'Electronics', 16500.00, 15);

INSERT INTO orders (customer_id, order_date, order_status) VALUES
(1, '2026-01-10 10:30:00', 'COMPLETED'),
(1, '2026-02-14 14:15:00', 'COMPLETED'),
(2, '2026-02-18 09:45:00', 'COMPLETED'),
(3, '2026-03-02 18:20:00', 'COMPLETED'),
(4, '2026-03-11 11:05:00', 'CANCELLED'),
(2, '2026-04-01 16:50:00', 'COMPLETED');

INSERT INTO order_items (order_id, product_id, quantity, item_price) VALUES
(1, 1, 1, 3500.00),
(1, 3, 2, 1200.00),
(2, 5, 1, 16500.00),
(3, 2, 1, 7200.00),
(3, 4, 1, 2100.00),
(4, 1, 2, 3500.00),
(5, 2, 1, 7200.00),
(6, 5, 1, 16500.00);

INSERT INTO payments (order_id, payment_mode, payment_status, paid_amount) VALUES
(1, 'UPI', 'SUCCESS', 5900.00),
(2, 'CARD', 'SUCCESS', 16500.00),
(3, 'UPI', 'SUCCESS', 9300.00),
(4, 'NETBANKING', 'SUCCESS', 7000.00),
(5, 'CARD', 'REFUNDED', 7200.00),
(6, 'UPI', 'SUCCESS', 16500.00);
