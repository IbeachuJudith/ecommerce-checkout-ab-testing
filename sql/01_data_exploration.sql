## Number of records in each table
SELECT 'user_assignment' AS table_name, COUNT(*) AS total_records
FROM user_assignment
UNION ALL
SELECT 'event_log', COUNT(*)
FROM event_log
UNION ALL
SELECT 'orders', COUNT(*)
FROM orders
UNION ALL
SELECT 'refunds', COUNT(*)
FROM refunds;

-- No. Of Assigned Variants
SELECT assigned_variant, COUNT(*) AS total_users
FROM user_assignment
GROUP BY assigned_variant;

-- Order Count
SELECT order_status, COUNT(*) AS total_orders
FROM orders
GROUP BY order_status;

-- Event Names
SELECT event_name, COUNT(*) AS total_events
FROM event_log
GROUP BY event_name
ORDER BY total_events DESC;

-- Refund Status
SELECT refund_status, COUNT(*) AS total_refunds
FROM refunds
GROUP BY refund_status;
