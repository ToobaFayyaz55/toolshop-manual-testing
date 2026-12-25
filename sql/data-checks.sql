-- Toolshop data checks (MariaDB / MySQL). Read-only: every statement is a SELECT.
-- Each check lists offending rows, so an empty result means the check passes.

-- SQL-01: invoice total equals the sum of its lines
SELECT 'SQL-01' AS test_id, i.id, i.invoice_number, i.total, SUM(l.quantity * l.unit_price) AS lines_total
FROM invoices i JOIN invoice_items l ON l.invoice_id = i.id
GROUP BY i.id, i.invoice_number, i.total
HAVING i.total <> lines_total;

-- SQL-02: every invoice has at least one line
SELECT 'SQL-02' AS test_id, i.id, i.invoice_number
FROM invoices i LEFT JOIN invoice_items l ON l.invoice_id = i.id
WHERE l.id IS NULL;

-- SQL-03: invoice numbers are unique
SELECT 'SQL-03' AS test_id, invoice_number, COUNT(*) AS copies
FROM invoices GROUP BY invoice_number HAVING COUNT(*) > 1;

-- SQL-04: passwords are stored as hashes (32 or 64 hexadecimal characters), never as typed
SELECT 'SQL-04' AS test_id, id, email, CHAR_LENGTH(password) AS stored_length
FROM users
WHERE password NOT REGEXP '^([0-9a-f]{32}|[0-9a-f]{64})$';

-- SQL-05: prices are above zero and stock is not negative
SELECT 'SQL-05' AS test_id, id, name, price, stock
FROM products WHERE price <= 0 OR stock < 0;

-- SQL-06: every product points to an existing brand and category
SELECT 'SQL-06' AS test_id, p.id, p.name
FROM products p
LEFT JOIN brands b ON b.id = p.brand_id
LEFT JOIN categories c ON c.id = p.category_id
WHERE b.id IS NULL OR c.id IS NULL;

-- SQL-07: a customer has each favourite only once
SELECT 'SQL-07' AS test_id, user_id, product_id, COUNT(*) AS copies
FROM favorites GROUP BY user_id, product_id HAVING COUNT(*) > 1;

-- SQL-08: customers are at least 18 years old at registration
SELECT 'SQL-08' AS test_id, id, email, dob, created_at
FROM users WHERE TIMESTAMPDIFF(YEAR, dob, created_at) < 18;
