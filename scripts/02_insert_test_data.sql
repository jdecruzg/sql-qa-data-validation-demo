PRAGMA foreign_keys = ON;

INSERT INTO Customers (customer_code, name, country)
VALUES
('CUST-001', 'Industrial Customer Spain', 'Spain'),
('CUST-002', 'Industrial Customer Germany', 'Germany');

INSERT INTO Products (product_code, description, stock, status)
VALUES
('CNC-AXIS-001', 'Main CNC axis component', 100, 'Available'),
('HYD-PUMP-014', 'Hydraulic pump unit', 50, 'Available'),
('CTRL-PANEL-022', 'Machine control panel', 25, 'Available'),
('OLD-MOTOR-009', 'Discontinued motor component', 0, 'Discontinued');

INSERT INTO ProductionOrders (order_code, customer_id, status)
VALUES
('OF-2026-001', 1, 'Pending'),
('OF-2026-002', 2, 'Confirmed');

INSERT INTO OrderLines (order_id, product_id, quantity)
VALUES
(1, 1, 10),
(1, 2, 5),
(2, 3, 2);
