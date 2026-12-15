USE ecommerce_analytics;

DELIMITER //

-- Trigger: Automatically deduct stock when a new order item is inserted
CREATE TRIGGER trg_deduct_stock_after_order
AFTER INSERT ON order_items
FOR EACH ROW
BEGIN
    UPDATE products
    SET stock_quantity = stock_quantity - NEW.quantity
    WHERE product_id = NEW.product_id;
END //

-- Stored Procedure: Fetch complete order history for a given Customer ID
CREATE PROCEDURE GetCustomerOrderSummary(IN p_customer_id INT)
BEGIN
    SELECT 
        o.order_id,
        o.order_date,
        o.order_status,
        p.product_name,
        oi.quantity,
        (oi.quantity * oi.item_price) AS line_total,
        pay.payment_mode,
        pay.payment_status
    FROM orders o
    INNER JOIN order_items oi ON o.order_id = oi.order_id
    INNER JOIN products p ON oi.product_id = p.product_id
    LEFT JOIN payments pay ON o.order_id = pay.order_id
    WHERE o.customer_id = p_customer_id
    ORDER BY o.order_date DESC;
END //

DELIMITER ;

-- Example call:
-- CALL GetCustomerOrderSummary(1);
