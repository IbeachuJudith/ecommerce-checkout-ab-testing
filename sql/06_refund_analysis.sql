-- Payment Failure
SELECT
    u.assigned_variant,
    COUNT(DISTINCT e.event_id) AS payment_failures
FROM user_assignment u
JOIN event_log e
    ON u.user_id = e.user_id
WHERE u.clean_assigned_ts >= '2026-06-01'
  AND u.clean_assigned_ts < '2026-09-01'
  AND e.clean_event_ts >= u.clean_assigned_ts
  AND e.event_name = 'payment_error'
GROUP BY u.assigned_variant;

-- Refunds Count
SELECT
    u.assigned_variant,
    COUNT(DISTINCT r.refund_id) AS total_refunds
FROM user_assignment u
JOIN orders o
    ON u.user_id = o.user_id
JOIN refunds r
    ON o.order_id = r.order_id
WHERE u.clean_assigned_ts >= '2026-06-01'
  AND u.clean_assigned_ts < '2026-09-01'
  AND r.refund_status = 'Issued'
GROUP BY u.assigned_variant;
