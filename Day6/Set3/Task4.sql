-- Revenue per Plan and Circle Using JOIN, GROUP BY and Aggregate Function
USE TelecomDB;

SELECT
    p.plan_name,
    s.circle,
    SUM(i.invoice_amount) AS total_revenue
FROM subscribers s
JOIN plans p
ON s.plan_id = p.plan_id
JOIN invoices i
ON s.subscriber_id = i.subscriber_id
GROUP BY
    p.plan_id,
    p.plan_name,
    s.circle
ORDER BY
    p.plan_name,
    s.circle;
