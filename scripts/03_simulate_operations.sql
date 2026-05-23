PRAGMA foreign_keys = ON;

-- Operation 1: Confirm a pending production order
UPDATE ProductionOrders
SET status = 'Confirmed'
WHERE order_code = 'OF-2026-001';

-- Operation 2: Create a new production order
INSERT INTO ProductionOrders (order_code, customer_id, status)
VALUES ('OF-2026-003', 1, 'Pending');

-- Operation 3: Add lines to the new production order
INSERT INTO OrderLines (order_id, product_id, quantity)
VALUES
(3, 1, 15),
(3, 3, 1);

-- Operation 4: Reduce stock after assigning products to the order
UPDATE Products
SET stock = stock - 15
WHERE product_code = 'CNC-AXIS-001';

UPDATE Products
SET stock = stock - 1
WHERE product_code = 'CTRL-PANEL-022';

-- Operation 5: Cancel an order logically
UPDATE ProductionOrders
SET status = 'Cancelled'
WHERE order_code = 'OF-2026-002';
