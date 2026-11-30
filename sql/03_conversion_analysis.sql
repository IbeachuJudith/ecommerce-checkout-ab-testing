-- Conversion Rate
SELECT
    u.assigned_variant,
    ROUND(
        COUNT(DISTINCT o.user_id) /
        COUNT(DISTINCT u.user_id) * 100, 2
    ) AS conversion_rate
FROM user_assignment u
LEFT JOIN orders o
    ON u.user_id = o.user_id
    AND o.order_status = 'Completed'
GROUP BY u.assigned_variant;

-- Coversion Rate By Country
SELECT
    u.country,
    u.assigned_variant,
    ROUND(
        COUNT(DISTINCT o.user_id) /
        COUNT(DISTINCT u.user_id) * 100, 2
    ) AS conversion_rate
FROM user_assignment u
LEFT JOIN orders o
    ON u.user_id = o.user_id
    AND o.clean_order_ts >= u.clean_assigned_ts
    AND o.order_status = 'Completed'
WHERE u.clean_assigned_ts >= '2026-06-01'
  AND u.clean_assigned_ts < '2026-09-01'
GROUP BY u.country, u.assigned_variant
ORDER BY u.country;

-- Conversion Rate By Device
SELECT
    u.device_type,
    u.assigned_variant,
    COUNT(DISTINCT o.user_id) AS total_purchasers,
    ROUND(
        COUNT(DISTINCT o.user_id) /
        COUNT(DISTINCT u.user_id) * 100, 2
    ) AS conversion_rate
FROM user_assignment u
LEFT JOIN orders o
    ON u.user_id = o.user_id
    AND o.clean_order_ts >= u.clean_assigned_ts
    AND o.order_status = 'Completed'
WHERE u.clean_assigned_ts >= '2026-06-01'
  AND u.clean_assigned_ts < '2026-09-01'
GROUP BY u.device_type, u.assigned_variant
ORDER BY u.device_type;

-- Conversion Rate By Acquistion Chanel
SELECT
    u.acquisition_channel,
    u.assigned_variant,
    COUNT(DISTINCT u.user_id) AS total_users,
    COUNT(DISTINCT o.user_id) AS total_purchasers,
    ROUND(
        COUNT(DISTINCT o.user_id) /
        COUNT(DISTINCT u.user_id) * 100, 2
    ) AS conversion_rate
FROM user_assignment u
LEFT JOIN orders o
    ON u.user_id = o.user_id
    AND o.clean_order_ts >= u.clean_assigned_ts
    AND o.order_status = 'Completed'
WHERE u.clean_assigned_ts >= '2026-06-01'
  AND u.clean_assigned_ts < '2026-09-01'
GROUP BY u.acquisition_channel, u.assigned_variant
ORDER BY u.acquisition_channel;
