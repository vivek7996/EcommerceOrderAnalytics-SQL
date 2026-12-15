USE ecommerce_analytics;

-- Query 1: Total Revenue & Order Count per Customer (INNER JOIN + GROUP BY + HAVING)
SELECT 
    c.customer_id,
    c.full_name,
    c.city,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity * oi.item_price) AS total_spent
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
INNER JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'COMPLETED'
GROUP BY c.customer_id, c.full_name, c.city
HAVING SUM(oi.quantity * oi.item_price) > 5000
ORDER BY total_spent DESC;

-- Query 2: Top-Selling Product in Each Category (CTE + DENSE_RANK Window Function)
WITH CategorySales AS (
    SELECT 
        p.category,
        p.product_name,
        SUM(oi.quantity) AS units_sold,
        SUM(oi.quantity * oi.item_price) AS revenue,
        DENSE_RANK() OVER (
            PARTITION BY p.category 
            ORDER BY SUM(oi.quantity * oi.item_price) DESC
        ) AS rnk
    FROM products p
    INNER JOIN order_items oi ON p.product_id = oi.product_id
    INNER JOIN orders o ON oi.order_id = o.order_id
    WHERE o.order_status = 'COMPLETED'
    GROUP BY p.category, p.product_name
)
SELECT category, product_name, units_sold, revenue
FROM CategorySales
WHERE rnk = 1;

-- Query 3: Customers Who Have Never Placed a Completed Order (LEFT JOIN + NULL Check)
SELECT 
    c.customer_id,
    c.full_name,
    c.email
FROM customers c
LEFT JOIN orders o 
    ON c.customer_id = o.customer_id AND o.order_status = 'COMPLETED'
WHERE o.order_id IS NULL;

-- Query 4: Second Highest Priced Product (Subquery Approach - Classic Interview Question)
SELECT product_name, category, unit_price
FROM products
WHERE unit_price = (
    SELECT MAX(unit_price)
    FROM products
    WHERE unit_price < (SELECT MAX(unit_price) FROM products)
);

-- Query 5: Monthly Revenue Trend & Running Total (Window SUM)
SELECT 
    DATE_FORMAT(o.order_date, '%Y-%m') AS order_month,
    SUM(p.paid_amount) AS monthly_revenue,
    SUM(SUM(p.paid_amount)) OVER (ORDER BY DATE_FORMAT(o.order_date, '%Y-%m')) AS cumulative_revenue
FROM orders o
INNER JOIN payments p ON o.order_id = p.order_id
WHERE p.payment_status = 'SUCCESS'
GROUP BY order_month
ORDER BY order_month;
