.headers on
.mode column

PRAGMA foreign_keys = ON;

.print 'QA-001: Validate all production orders have a valid customer'
SELECT po.order_code, po.customer_id
FROM ProductionOrders po
LEFT JOIN Customers c ON po.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

.print ''
.print 'QA-002: Validate all order lines have a valid production order'
SELECT ol.line_id, ol.order_id
FROM OrderLines ol
LEFT JOIN ProductionOrders po ON ol.order_id = po.order_id
WHERE po.order_id IS NULL;

.print ''
.print 'QA-003: Validate all order lines have a valid product'
SELECT ol.line_id, ol.product_id
FROM OrderLines ol
LEFT JOIN Products p ON ol.product_id = p.product_id
WHERE p.product_id IS NULL;

.print ''
.print 'QA-004: Detect duplicated products inside the same production order'
SELECT order_id, product_id, COUNT(*) AS repetitions
FROM OrderLines
GROUP BY order_id, product_id
HAVING COUNT(*) > 1;

.print ''
.print 'QA-005: Validate there are no negative stock values'
SELECT product_code, stock
FROM Products
WHERE stock < 0;

.print ''
.print 'QA-006: Validate production order OF-2026-001 was confirmed'
SELECT order_code, status
FROM ProductionOrders
WHERE order_code = 'OF-2026-001';

.print ''
.print 'QA-007: Validate production order OF-2026-002 was cancelled'
SELECT order_code, status
FROM ProductionOrders
WHERE order_code = 'OF-2026-002';

.print ''
.print 'QA-008: Validate production order OF-2026-003 was created'
SELECT order_code, status, customer_id
FROM ProductionOrders
WHERE order_code = 'OF-2026-003';

.print ''
.print 'QA-009: Validate order OF-2026-003 has expected order lines'
SELECT 
    po.order_code,
    p.product_code,
    ol.quantity
FROM OrderLines ol
JOIN ProductionOrders po ON ol.order_id = po.order_id
JOIN Products p ON ol.product_id = p.product_id
WHERE po.order_code = 'OF-2026-003';

.print ''
.print 'QA-010: Validate stock after production order assignment'
SELECT product_code, stock
FROM Products
WHERE product_code IN ('CNC-AXIS-001', 'CTRL-PANEL-022');

.print ''
.print 'QA-011: Validate discontinued products are not used in active orders'
SELECT 
    po.order_code,
    po.status AS order_status,
    p.product_code,
    p.status AS product_status
FROM OrderLines ol
JOIN ProductionOrders po ON ol.order_id = po.order_id
JOIN Products p ON ol.product_id = p.product_id
WHERE p.status = 'Discontinued'
AND po.status IN ('Pending', 'Confirmed');

.print ''
.print 'QA-012: Summary of production orders by status'
SELECT status, COUNT(*) AS total_orders
FROM ProductionOrders
GROUP BY status;
