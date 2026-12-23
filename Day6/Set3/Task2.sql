USE TelecomDB;

-- 1. CONCAT() – Format invoice numbers
SELECT
    invoice_id,
    CONCAT('TEL-', invoice_number) AS formatted_invoice_number
FROM invoices;


-- 2. SUBSTRING() – Extract part of invoice number
SELECT
    invoice_number,
    SUBSTRING(invoice_number, 4, 5) AS extracted_number
FROM invoices;


-- 3. DATE_FORMAT() – Display invoice date in readable format
SELECT
    invoice_id,
    DATE_FORMAT(invoice_date, '%d-%M-%Y') AS formatted_date
FROM invoices;


-- 4. DATEDIFF() – Calculate overdue days
SELECT
    invoice_id,
    invoice_number,
    due_date,
    DATEDIFF(CURRENT_DATE(), due_date) AS overdue_days
FROM invoices;


-- 5. CASE – Display invoice payment status
SELECT
    invoice_id,
    invoice_number,
    due_date,
    payment_date,
    CASE
        WHEN payment_date IS NOT NULL AND payment_date <= due_date
            THEN 'Paid On Time'
        WHEN payment_date IS NOT NULL AND payment_date > due_date
            THEN 'Paid Late'
        WHEN payment_date IS NULL AND due_date < CURRENT_DATE()
            THEN 'Overdue'
        ELSE 'Pending'
    END AS payment_status
FROM invoices;
