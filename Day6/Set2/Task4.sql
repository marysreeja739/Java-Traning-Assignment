-- 1. INNER JOIN – Display policies with customer details
SELECT
    p.policy_id,
    p.policy_number,
    c.customer_name,
    p.premium
FROM policies p
INNER JOIN customers c
ON p.customer_id = c.customer_id;

-- 2. LEFT JOIN – Find policies without claims
SELECT
    p.policy_id,
    p.policy_number,
    p.premium
FROM policies p
LEFT JOIN claims cl
ON p.policy_id = cl.policy_id
WHERE cl.claim_id IS NULL;

-- 3. CROSS JOIN – Display all product and agent combinations
SELECT
    pr.product_name,
    a.agent_name
FROM products pr
CROSS JOIN agents a;

/*
Difference between joins
+------------+------------------------------------------------------------------------------------+--------------------------------------------------+
| Join       | Purpose                                                                            | Result                                           |
+------------+------------------------------------------------------------------------------------+--------------------------------------------------+
| INNER JOIN | Returns matching records from both tables.                                        | Matching records only.                           |
| LEFT JOIN  | Returns all records from the left table and matching records from the right table.| All left records, unmatched right values as NULL.|
| CROSS JOIN | Combines every row from the first table with every row from the second table.      | All possible combinations.                       |
+------------+------------------------------------------------------------------------------------+--------------------------------------------------+
*/
