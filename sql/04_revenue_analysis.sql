- Revenue Generated Per User
SELECT
    u.assigned_variant,
    ROUND(AVG(o.gross_order_amount), 2) AS average_order_value
FROM user_assignment u
JOIN orders o
    ON u.user_id = o.user_id
  AND o.order_status = 'Completed'
GROUP BY u.assigned_variant;

-- Total Revenue
SELECT
    u.assigned_variant,
    ROUND(SUM(o.gross_order_amount), 2) AS total_revenue
FROM user_assignment u
JOIN orders o
    ON u.user_id = o.user_id
WHERE u.clean_assigned_ts >= '2026-06-01'
  AND u.clean_assigned_ts < '2026-09-01'
  AND o.clean_order_ts >= u.clean_assigned_ts
  AND o.order_status = 'Completed'
GROUP BY u.assigned_variant;
