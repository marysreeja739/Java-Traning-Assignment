USE InsuranceDB;

SELECT
    pr.product_name,
    SUM(cl.claim_amount) AS total_claims,
    SUM(p.premium) AS total_premium,
    ROUND(
        SUM(cl.claim_amount) * 100 / SUM(p.premium),
        2
    ) AS claim_ratio
FROM products pr
JOIN policies p
ON pr.product_id = p.product_id
JOIN claims cl
ON p.policy_id = cl.policy_id
GROUP BY pr.product_id, pr.product_name
HAVING
    SUM(cl.claim_amount) * 100 / SUM(p.premium) > 60;
