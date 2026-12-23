-- Demonstrate the Effect of NULL on SUM() and AVG()
-- Insert usage records with NULL values
USE TelecomDB;

INSERT INTO call_records
(record_id, subscriber_id, call_minutes, data_used, usage_date)
VALUES
(19, 101, NULL, NULL, '2026-04-01'),
(20, 102, NULL, NULL, '2026-04-01');

-- SUM() and AVG() without handling NULL
SELECT
    subscriber_id,
    SUM(data_used) AS total_data,
    AVG(data_used) AS average_data
FROM call_records
GROUP BY subscriber_id;

-- Fix NULL using IFNULL()
SELECT
    subscriber_id,
    SUM(IFNULL(data_used, 0)) AS total_data,
    AVG(IFNULL(data_used, 0)) AS average_data
FROM call_records
GROUP BY subscriber_id;

-- Fix NULL using COALESCE()
SELECT
    subscriber_id,
    SUM(COALESCE(data_used, 0)) AS total_data,
    AVG(COALESCE(data_used, 0)) AS average_data
FROM call_records
GROUP BY subscriber_id;

