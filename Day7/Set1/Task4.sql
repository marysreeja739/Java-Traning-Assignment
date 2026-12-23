USE LogisticsDB;

SELECT
    h.hub_name,
    MAX(s.shipping_cost) AS second_highest_cost
FROM shipments s
INNER JOIN hubs h
ON s.source_hub_id = h.hub_id
WHERE s.shipping_cost < (
    SELECT MAX(s2.shipping_cost)
    FROM shipments s2
    WHERE s2.source_hub_id = s.source_hub_id
)
GROUP BY h.hub_id, h.hub_name;

+----------------+---------------------+
| hub_name       | second_highest_cost |
+----------------+---------------------+
| Chennai Hub    |              500.00 |
| Madurai Hub    |              350.00 |
| Coimbatore Hub |              700.00 |
| Salem Hub      |              250.00 |
| Trichy Hub     |              600.00 |
+----------------+---------------------+
5 rows in set (0.01 sec)
