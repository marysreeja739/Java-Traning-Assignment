USE InsuranceDB;

-- 1. Policies expiring in the next 30 days
SELECT
    policy_id,
    policy_number,
    end_date,
    status
FROM policies
WHERE status = 'Active'
AND end_date BETWEEN CURRENT_DATE()
AND DATE_ADD(CURRENT_DATE(), INTERVAL 30 DAY);


-- 2. Premium per product
SELECT
    pr.product_name,
    SUM(p.premium) AS total_premium
FROM products pr
JOIN policies p
ON pr.product_id = p.product_id
GROUP BY pr.product_name;


-- 3. Customers with more than one active policy
SELECT
    c.customer_name,
    COUNT(p.policy_id) AS active_policies
FROM customers c
JOIN policies p
ON c.customer_id = p.customer_id
WHERE p.status = 'Active'
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(p.policy_id) > 1;


-- 4. Claim ratio per product
SELECT
    pr.product_name,
    SUM(COALESCE(cl.total_claim, 0)) AS total_claims,
    SUM(p.premium) AS total_premium,
    ROUND(
        SUM(COALESCE(cl.total_claim, 0)) * 100 /
        SUM(p.premium), 2
    ) AS claim_ratio
FROM policies p
JOIN products pr
ON p.product_id = pr.product_id
LEFT JOIN (
    SELECT
        policy_id,
        SUM(claim_amount) AS total_claim
    FROM claims
    GROUP BY policy_id
) cl
ON p.policy_id = cl.policy_id
GROUP BY pr.product_id, pr.product_name;


-- 5. Policies without claims
SELECT
    p.policy_id,
    p.policy_number,
    p.customer_id,
    p.status
FROM policies p
LEFT JOIN claims cl
ON p.policy_id = cl.policy_id
WHERE cl.claim_id IS NULL;


-- 6. Average premium by age band
SELECT
    CASE
        WHEN TIMESTAMPDIFF(YEAR, c.dob, CURDATE()) < 25
            THEN 'Below 25'
        WHEN TIMESTAMPDIFF(YEAR, c.dob, CURDATE()) BETWEEN 25 AND 40
            THEN '25-40'
        WHEN TIMESTAMPDIFF(YEAR, c.dob, CURDATE()) BETWEEN 41 AND 60
            THEN '41-60'
        ELSE 'Above 60'
    END AS age_band,
    ROUND(AVG(p.premium), 2) AS average_premium
FROM customers c
JOIN policies p
ON c.customer_id = p.customer_id
GROUP BY age_band;


-- 7. Monthly new policies
SELECT
    DATE_FORMAT(start_date, '%M %Y') AS policy_month,
    COUNT(policy_id) AS total_new_policies
FROM policies
GROUP BY DATE_FORMAT(start_date, '%Y-%m'),
         DATE_FORMAT(start_date, '%M %Y')
ORDER BY MIN(start_date);


-- 8. Top 5 agents by premium
SELECT
    a.agent_name,
    SUM(p.premium) AS total_premium
FROM agents a
JOIN policies p
ON a.agent_id = p.agent_id
GROUP BY a.agent_id, a.agent_name
ORDER BY total_premium DESC
LIMIT 5;
