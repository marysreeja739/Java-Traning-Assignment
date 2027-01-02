mysql> SELECT
    ->     TRIGGER_NAME,
    ->     EVENT_MANIPULATION,
    ->     EVENT_OBJECT_TABLE,
    ->     ACTION_TIMING
    -> FROM information_schema.TRIGGERS
    -> WHERE TRIGGER_SCHEMA = 'RetailPriceDB';
+-------------------------+--------------------+--------------------+---------------+
| TRIGGER_NAME            | EVENT_MANIPULATION | EVENT_OBJECT_TABLE | ACTION_TIMING |
+-------------------------+--------------------+--------------------+---------------+
| trg_after_price_update  | UPDATE             | product_price      | AFTER         |
| trg_before_price_update | UPDATE             | product_price      | BEFORE        |
+-------------------------+--------------------+--------------------+---------------+
2 rows in set (0.02 sec)

mysql> SHOW TRIGGERS FROM RetailPriceDB;
+-------------------------+--------+---------------+------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+--------+------------------------+-----------------------------------------------------------------------------------------------------------------------+----------------+----------------------+----------------------+--------------------+
| Trigger                 | Event  | Table         | Statement                                                                                                                                                                                                                                | Timing | Created                | sql_mode                                                                                                              | Definer        | character_set_client | collation_connection | Database Collation |
+-------------------------+--------+---------------+------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+--------+------------------------+-----------------------------------------------------------------------------------------------------------------------+----------------+----------------------+----------------------+--------------------+
| trg_before_price_update | UPDATE | product_price | BEGIN
    IF NEW.selling_price < NEW.cost_price THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Selling price cannot be below cost price';
    END IF;
END                                                              | BEFORE | 2027-01-02 10:46:35.99 | ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION | root@localhost | cp850                | cp850_general_ci     | utf8mb4_0900_ai_ci |
| trg_after_price_update  | UPDATE | product_price | BEGIN
    INSERT INTO price_audit
    (product_id, old_price, new_price, changed_by, changed_at)
    VALUES
    (
        OLD.product_id,
        OLD.selling_price,
        NEW.selling_price,
        USER(),
        NOW()
    );
END | AFTER  | 2027-01-02 10:42:50.36 | ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION | root@localhost | cp850                | cp850_general_ci     | utf8mb4_0900_ai_ci |
+-------------------------+--------+---------------+------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+--------+------------------------+-----------------------------------------------------------------------------------------------------------------------+----------------+----------------------+----------------------+--------------------+
2 rows in set (0.01 sec)
