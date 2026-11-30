-- Checkout Experience
SELECT
    u.assigned_variant,
    COUNT(DISTINCT e.user_id) AS checkout_starts
FROM user_assignment u
JOIN event_log e
    ON u.user_id = e.user_id
WHERE u.clean_assigned_ts >= '2026-06-01'
  AND u.clean_assigned_ts < '2026-09-01'
  AND e.clean_event_ts >= u.clean_assigned_ts
  AND e.event_name = 'checkout_view'
GROUP BY u.assigned_variant;


-- Checkout Abandonment Rate
SELECT
    u.assigned_variant,
    COUNT(DISTINCT e.user_id) AS checkout_starters,
    COUNT(DISTINCT CASE
        WHEN o.user_id IS NULL THEN e.user_id
    END) AS abandoned_users,
    ROUND(
        COUNT(DISTINCT CASE
            WHEN o.user_id IS NULL THEN e.user_id
        END) /
        COUNT(DISTINCT e.user_id) * 100, 2
    ) AS abandonment_rate
FROM user_assignment u
JOIN event_log e
    ON u.user_id = e.user_id
    AND e.clean_event_ts >= u.clean_assigned_ts
    AND e.event_name = 'checkout_view'
LEFT JOIN orders o
    ON u.user_id = o.user_id
    AND e.session_id = o.session_id
    AND o.clean_order_ts >= e.clean_event_ts
    AND o.order_status = 'Completed'
WHERE u.clean_assigned_ts >= '2026-06-01'
  AND u.clean_assigned_ts < '2026-09-01'
GROUP BY u.assigned_variant;

-- Check Out Version
SELECT
    u.assigned_variant,
    e.checkout_version,
    COUNT(DISTINCT e.user_id) AS total_users
FROM user_assignment u
JOIN event_log e
    ON u.user_id = e.user_id
WHERE u.clean_assigned_ts >= '2026-06-01'
  AND u.clean_assigned_ts < '2026-09-01'
  AND e.clean_event_ts >= u.clean_assigned_ts
GROUP BY u.assigned_variant, e.checkout_version
ORDER BY u.assigned_variant;
