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

-- Assigned Variant By Acqusition Channel
SELECT
    assigned_variant,
    acquisition_channel,
    COUNT(DISTINCT user_id) AS total_users
FROM user_assignment
GROUP BY assigned_variant, acquisition_channel
ORDER BY acquisition_channel;

-- Assigned Variant By Device Type
SELECT
    assigned_variant,
    device_type,
    COUNT(DISTINCT user_id) AS total_users
FROM user_assignment
GROUP BY assigned_variant, device_type;

-- By Country
SELECT
    assigned_variant,
    country,
    COUNT(DISTINCT user_id) AS total_users
FROM user_assignment
GROUP BY assigned_variant, country
ORDER BY country;

-- Orders By Variants
SELECT
    u.assigned_variant,
    COUNT(DISTINCT o.order_id) AS total_purchases
FROM user_assignment u
JOIN orders o
    ON u.user_id = o.user_id
  AND o.clean_order_ts >= u.clean_assigned_ts
GROUP BY u.assigned_variant;

-- Completed Orders By Variants
SELECT
    u.assigned_variant,
    COUNT(DISTINCT o.order_id) AS total_purchases
FROM user_assignment u
JOIN orders o
    ON u.user_id = o.user_id
  AND o.clean_order_ts >= u.clean_assigned_ts
  AND o.order_status = 'Completed'
GROUP BY u.assigned_variant;
