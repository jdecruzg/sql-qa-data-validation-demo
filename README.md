# SQL QA Data Validation Demo

SQL QA project focused on validating data consistency after business operations in a simulated industrial database.

The objective is to demonstrate how SQL can be used by QA engineers to verify database integrity after operations such as creating, updating and cancelling production orders.

---

## Scenario

This project simulates a small industrial database with:

- Customers
- Products
- Production orders
- Order lines

The validation queries check data consistency, referential integrity, duplicated records, stock values and status transitions.

---

## Technologies

- SQLite
- SQL
- WSL/Linux
- QA Data Validation

---

## Project Structure

```text
sql-qa-data-validation-demo/
│
├── database/
│   └── industrial_qa.db
│
├── scripts/
│   ├── 01_create_schema.sql
│   ├── 02_insert_test_data.sql
│   └── 03_simulate_operations.sql
│
├── queries/
│   └── qa_validation_queries.sql
│
├── results/
│   └── validation-results.txt
│
├── docs/
│   └── sql-qa-summary.md
│
├── .gitignore
└── README.md
```

---

## Database Model

The database contains four main tables:

| Table | Purpose |
|---|---|
| `Customers` | Stores customer information |
| `Products` | Stores industrial product and stock data |
| `ProductionOrders` | Stores production order headers |
| `OrderLines` | Stores products assigned to each production order |

---

## Operations Simulated

The project simulates the following business operations:

1. Confirm a pending production order.
2. Create a new production order.
3. Add order lines to the new production order.
4. Reduce product stock after assigning products to the order.
5. Cancel a production order logically.

---

## QA Validations Included

| ID | Validation |
|---|---|
| QA-001 | Production orders must have valid customers |
| QA-002 | Order lines must have valid production orders |
| QA-003 | Order lines must have valid products |
| QA-004 | Detect duplicated products in the same order |
| QA-005 | Validate no negative stock values exist |
| QA-006 | Validate order confirmation |
| QA-007 | Validate order cancellation |
| QA-008 | Validate new order creation |
| QA-009 | Validate order lines for created order |
| QA-010 | Validate stock after product assignment |
| QA-011 | Validate discontinued products are not used in active orders |
| QA-012 | Summary of production orders by status |

---

## How to Run

Install SQLite:

```bash
sudo apt update
sudo apt install -y sqlite3
```

Create the database:

```bash
sqlite3 database/industrial_qa.db < scripts/01_create_schema.sql
sqlite3 database/industrial_qa.db < scripts/02_insert_test_data.sql
sqlite3 database/industrial_qa.db < scripts/03_simulate_operations.sql
```

Run QA validation queries:

```bash
sqlite3 database/industrial_qa.db < queries/qa_validation_queries.sql
```

Save validation results:

```bash
sqlite3 database/industrial_qa.db < queries/qa_validation_queries.sql > results/validation-results.txt
```

View validation results:

```bash
cat results/validation-results.txt
```

---

## Rebuild Database From Scratch

To recreate the database and run all validations again:

```bash
rm -f database/industrial_qa.db

sqlite3 database/industrial_qa.db < scripts/01_create_schema.sql
sqlite3 database/industrial_qa.db < scripts/02_insert_test_data.sql
sqlite3 database/industrial_qa.db < scripts/03_simulate_operations.sql
sqlite3 database/industrial_qa.db < queries/qa_validation_queries.sql > results/validation-results.txt

cat results/validation-results.txt
```

---

## Expected Validation Logic

Some validations are expected to return no rows. In this project, an empty result means that no inconsistency was found.

Examples:

- No production orders without valid customers.
- No order lines without valid production orders.
- No order lines without valid products.
- No duplicated products inside the same order.
- No negative stock values.
- No discontinued products used in active orders.

Other validations are expected to return data to confirm that simulated operations were applied correctly.

Examples:

- Production order `OF-2026-001` should be confirmed.
- Production order `OF-2026-002` should be cancelled.
- Production order `OF-2026-003` should exist.
- Stock values should be reduced after product assignment.

---

## QA Value

This project demonstrates practical SQL validation skills for QA engineers:

- Data integrity validation
- Referential integrity checks
- CRUD operation validation
- Stock consistency checks
- Status transition validation
- Detection of duplicated records
- Business rule validation
- Verification of database state after business operations

---

## Interview Summary

This project shows how SQL can be used to validate that business operations have correctly affected the database, not just the UI or API response.

In business-critical systems such as ERP, WMS or MES, QA validation should confirm that data remains consistent after operations such as order creation, status changes, stock updates and logical cancellations.
