ALTER TABLE user_assignment ADD COLUMN clean_assigned_ts DATETIME;

SET SQL_SAFE_UPDATES = 0;

UPDATE user_assignment
SET clean_assigned_ts = STR_TO_DATE(assignment_ts, '%Y-%m-%dT%H:%i:%sZ');

ALTER TABLE event_log 
ADD COLUMN clean_event_ts DATETIME,
ADD COLUMN clean_ingestion_ts DATETIME;

UPDATE event_log
SET clean_event_ts = STR_TO_DATE(event_ts, '%Y-%m-%dT%H:%i:%sZ'),
	clean_ingestion_ts = STR_TO_DATE(ingestion_ts, '%Y-%m-%dT%H:%i:%sZ');

ALTER TABLE orders ADD COLUMN clean_order_ts DATETIME;

UPDATE orders
SET clean_order_ts = STR_TO_DATE(order_ts, '%Y-%m-%dT%H:%i:%sZ');

ALTER TABLE refunds ADD COLUMN clean_refund_ts DATETIME;

UPDATE refunds
SET clean_refund_ts = STR_TO_DATE(refund_ts, '%Y-%m-%dT%H:%i:%sZ');
