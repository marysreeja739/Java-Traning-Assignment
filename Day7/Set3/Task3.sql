-- 1. Using ANY
mysql> SELECT
    ->     st.store_name,
    ->     st.region,
    ->     SUM(rf.refund_amount) AS total_refund
    -> FROM stores st
    -> JOIN sales s
    -> ON st.store_id = s.store_id
    -> JOIN sale_items si
    -> ON s.sale_id = si.sale_id
    -> JOIN returns r
    -> ON si.sale_item_id = r.sale_item_id
    -> JOIN refunds rf
    -> ON r.return_id = rf.return_id
    -> GROUP BY st.store_id, st.store_name, st.region
    -> HAVING SUM(rf.refund_amount) > ANY (
    ->     SELECT SUM(rf2.refund_amount)
    ->     FROM stores st2
    ->     JOIN sales s2 ON st2.store_id = s2.store_id
    ->     JOIN sale_items si2 ON s2.sale_id = si2.sale_id
    ->     JOIN returns r2 ON si2.sale_item_id = r2.sale_item_id
    ->     JOIN refunds rf2 ON r2.return_id = rf2.return_id
    ->     WHERE st2.region = st.region
    ->     AND st2.store_id <> st.store_id
    ->     GROUP BY st2.store_id
    -> );
+-----------------+--------+--------------+
| store_name      | region | total_refund |
+-----------------+--------+--------------+
| Chennai Store   | South  |    250000.00 |
| Bangalore Store | South  |     24000.00 |
+-----------------+--------+--------------+
2 rows in set (0.00 sec)

-- 2. Using ALL
mysql> SELECT
    ->     st.store_name,
    ->     st.region,
    ->     SUM(rf.refund_amount) AS total_refund
    -> FROM stores st
    -> JOIN sales s
    -> ON st.store_id = s.store_id
    -> JOIN sale_items si
    -> ON s.sale_id = si.sale_id
    -> JOIN returns r
    -> ON si.sale_item_id = r.sale_item_id
    -> JOIN refunds rf
    -> ON r.return_id = rf.return_id
    -> GROUP BY st.store_id, st.store_name, st.region
    -> HAVING SUM(rf.refund_amount) > ALL (
    ->     SELECT SUM(rf2.refund_amount)
    ->     FROM stores st2
    ->     JOIN sales s2 ON st2.store_id = s2.store_id
    ->     JOIN sale_items si2 ON s2.sale_id = si2.sale_id
    ->     JOIN returns r2 ON si2.sale_item_id = r2.sale_item_id
    ->     JOIN refunds rf2 ON r2.return_id = rf2.return_id
    ->     WHERE st2.region = st.region
    ->     AND st2.store_id <> st.store_id
    ->     GROUP BY st2.store_id
    -> );
+---------------+--------+--------------+
| store_name    | region | total_refund |
+---------------+--------+--------------+
| Chennai Store | South  |    250000.00 |
| Pune Store    | West   |     10000.00 |
+---------------+--------+--------------+
2 rows in set (0.01 sec)
