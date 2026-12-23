USE TelecomDB;

-- 1. Total call minutes per plan
SELECT
    p.plan_name,
    SUM(cr.call_minutes) AS total_call_minutes
FROM plans p
JOIN subscribers s
ON p.plan_id = s.plan_id
JOIN call_records cr
ON s.subscriber_id = cr.subscriber_id
GROUP BY p.plan_id, p.plan_name;


-- 2. Subscribers exceeding their monthly data limit
SELECT
    s.subscriber_name,
    p.plan_name,
    DATE_FORMAT(cr.usage_date, '%Y-%m') AS usage_month,
    SUM(cr.data_used) AS total_data_used,
    p.data_limit
FROM subscribers s
JOIN plans p
ON s.plan_id = p.plan_id
JOIN call_records cr
ON s.subscriber_id = cr.subscriber_id
GROUP BY
    s.subscriber_id,
    s.subscriber_name,
    p.plan_name,
    p.data_limit,
    DATE_FORMAT(cr.usage_date, '%Y-%m')
HAVING SUM(cr.data_used) > p.data_limit;


-- 3. Month-wise revenue
SELECT
    DATE_FORMAT(invoice_date, '%M %Y') AS revenue_month,
    SUM(invoice_amount) AS total_revenue
FROM invoices
GROUP BY DATE_FORMAT(invoice_date, '%Y-%m'),
         DATE_FORMAT(invoice_date, '%M %Y')
ORDER BY MIN(invoice_date);


-- 4. Invoices overdue by more than 15 days
SELECT
    invoice_id,
    invoice_number,
    subscriber_id,
    due_date,
    DATEDIFF(CURRENT_DATE(), due_date) AS overdue_days
FROM invoices
WHERE payment_date IS NULL
AND DATEDIFF(CURRENT_DATE(), due_date) > 15;


-- 5. Subscribers with no usage
SELECT
    s.subscriber_id,
    s.subscriber_name,
    s.circle
FROM subscribers s
LEFT JOIN call_records cr
ON s.subscriber_id = cr.subscriber_id
WHERE cr.record_id IS NULL;


-- 6. ARPU by circle
SELECT
    s.circle,
    ROUND(
        SUM(i.invoice_amount) / COUNT(DISTINCT s.subscriber_id),
        2
    ) AS arpu
FROM subscribers s
JOIN invoices i
ON s.subscriber_id = i.subscriber_id
GROUP BY s.circle;


-- 7. Plan popularity
SELECT
    p.plan_name,
    COUNT(s.subscriber_id) AS total_subscribers
FROM plans p
LEFT JOIN subscribers s
ON p.plan_id = s.plan_id
GROUP BY p.plan_id, p.plan_name
ORDER BY total_subscribers DESC;


-- 8. Top 10 data consumers
SELECT
    s.subscriber_name,
    SUM(cr.data_used) AS total_data_used
FROM subscribers s
JOIN call_records cr
ON s.subscriber_id = cr.subscriber_id
GROUP BY s.subscriber_id, s.subscriber_name
ORDER BY total_data_used DESC
LIMIT 10;
