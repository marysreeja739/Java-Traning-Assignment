USE InsuranceDB;

-- 1. DATE_ADD() – Calculate a date after 30 days
SELECT
    policy_id,
    end_date,
    DATE_ADD(end_date, INTERVAL 30 DAY) AS date_after_30_days
FROM policies;


-- 2. DATEDIFF() – Find remaining days until policy expiry
SELECT
    policy_id,
    end_date,
    DATEDIFF(end_date, CURRENT_DATE()) AS remaining_days
FROM policies;


-- 3. CASE – Categorize customers into age bands
SELECT
    customer_name,
    TIMESTAMPDIFF(YEAR, dob, CURRENT_DATE()) AS age,
    CASE
        WHEN TIMESTAMPDIFF(YEAR, dob, CURRENT_DATE()) < 25
            THEN 'Below 25'
        WHEN TIMESTAMPDIFF(YEAR, dob, CURRENT_DATE()) BETWEEN 25 AND 40
            THEN '25-40'
        WHEN TIMESTAMPDIFF(YEAR, dob, CURRENT_DATE()) BETWEEN 41 AND 60
            THEN '41-60'
        ELSE 'Above 60'
    END AS age_band
FROM customers;


-- 4. CONCAT() – Combine customer name and policy number
SELECT
    CONCAT(c.customer_name, ' - ', p.policy_number) AS customer_policy
FROM customers c
JOIN policies p
ON c.customer_id = p.customer_id;


-- 5. SUBSTRING() – Mask policy numbers
SELECT
    policy_number,
    CONCAT('POL****', SUBSTRING(policy_number, 8, 4)) AS masked_policy_number
FROM policies;
