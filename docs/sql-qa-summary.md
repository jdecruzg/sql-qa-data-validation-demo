# SQL QA Data Validation Summary

## Objective

The objective of this project is to demonstrate SQL-based QA validation over a simulated industrial database.

The project validates data consistency after typical business operations such as creating, updating and cancelling production orders.

## Database Model

The database contains four main tables:

| Table | Purpose |
|---|---|
| Customers | Stores customer information |
| Products | Stores industrial product and stock data |
| ProductionOrders | Stores production order headers |
| OrderLines | Stores products assigned to each production order |

## Operations Simulated

The project simulates the following operations:

1. Confirm a pending production order.
2. Create a new production order.
3. Add order lines.
4. Reduce stock after assigning products.
5. Cancel a production order logically.

## QA Validations

The validation queries check:

- Production orders with invalid customers.
- Order lines without valid production orders.
- Order lines without valid products.
- Duplicated products inside the same order.
- Negative stock values.
- Correct order status after update.
- Correct creation of new production orders.
- Correct stock reduction.
- Use of discontinued products in active orders.
- Summary of orders by status.

## QA Value

This project demonstrates that QA validation should not stop at the UI or API level.  
For business-critical systems such as ERP, WMS or MES, it is important to validate that database records are consistent after each operation.

## Acceptance Criteria

The data validation is considered successful if:

- No orphan records exist.
- No duplicated order lines exist.
- No negative stock exists.
- Updated statuses match expected values.
- Created orders and order lines exist correctly.
- Stock values are consistent after operations.
- Discontinued products are not used in active production orders.
