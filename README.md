# LZ Pharma — Database Optimization Case Study

A portfolio project simulating an enterprise-scale database engineering engagement for **LZ Pharma**, a pharmaceutical company managing drug manufacturing, clinical trials, and nationwide medication distribution. The project delivers a hybrid OLTP/OLAP PostgreSQL architecture with performance tuning, data integrity enforcement, and role-based security controls.

---

## Business Problem

LZ Pharma's legacy database suffered from four critical bottlenecks:

| Problem | Impact |
|---|---|
| Poor indexing & unoptimized queries | Slow transaction processing |
| Missing data integrity constraints | Inconsistent, unreliable records |
| No analytical layer | Delayed, unreliable business reporting |
| Weak data governance | Sensitive clinical data exposed without audit trails |

---

## Solution Architecture

The database is restructured as a **hybrid OLTP + OLAP system** with four logically separated schemas, decoupling daily transactional workloads from complex analytical reporting.

```
lz_pharma_db
├── operations        # Customers, Employees, Orders
├── inventory         # Drugs, Stock, Suppliers
├── research          # Clinical Trials, Participants, Approvals
└── analytics         # Materialized Views, Aggregates (new)
```

### Schema Breakdown

**Operations**
- `customers` — profiles, contact details, Nigerian state data
- `employees` — staff directory with defined roles (pharmacist, dispatcher, etc.)
- `orders` — transactional records linking customers, drugs, and employee roles

**Inventory**
- `drugs` — master catalog of pharmaceutical products, formulas, and pricing
- `stock` — real-time inventory quantities and availability levels
- `suppliers` — vendor profiles and pharmaceutical supply contracts

**Research**
- `clinical_trials` — lifecycle phases and status of experimental drug testing
- `trial_participants` — demographic and health data of trial subjects
- `approvals` — regulatory compliance and authorization status from health agencies

**Analytics** *(constructed in this project)*
- Materialized views for sales, prescriptions, and clinical trial reporting
- Pre-aggregated datasets optimized for BI queries

---

## Project Workflow

### Step 1 — Database Restoration
Restore the legacy backup file to establish the baseline state before any optimizations are applied.

### Step 2 — Optimization I: Structural & Data Quality
Enforce strict data quality constraints to prevent invalid data entry:
- `CHECK` constraints on drug prices (no negative values)
- `CHECK` constraints on participant ages (valid ranges)
- `NOT NULL` and `UNIQUE` enforcement across critical columns
- Foreign key relationships to guarantee referential integrity

### Step 3 — Optimization II: Performance Tuning
Implement enterprise-scale indexing and partitioning strategies:
- **Table Partitioning** — partition large tables (e.g., orders) by date range to reduce scan costs
- **Composite Indexes** — multi-column indexes targeting frequent join and filter patterns
- **Covering Indexes** — include columns to satisfy queries entirely from the index
- **Query Optimization** — rewrite slow queries and analyze execution plans with `EXPLAIN ANALYZE`

### Step 4 — Optimization III: Governance & Security
Enforce strict access control and data visibility rules:
- **Role-Based Access Control (RBAC)** — define roles aligned to job functions (pharmacist, researcher, dispatcher, analyst) and grant least-privilege permissions
- **Row-Level Security (RLS)** — restrict data visibility so employees only see rows relevant to their role
- **Audit Trails** — log sensitive data access on clinical trial and patient records

---

## Key Outcomes

- **Faster Transactions** — optimized indexes and partitioning reduce query times for orders, prescriptions, and inventory updates
- **Cleaner Data** — check validations and foreign key constraints prevent invalid records across all business domains
- **Reliable Reporting** — materialized views and covering indexes deliver timely aggregated analytics
- **Secured Clinical Data** — RBAC and RLS ensure sensitive medical records are only accessible by authorized roles

---

## Tech Stack

- **Database**: PostgreSQL 16
- **Techniques**: Table partitioning, composite & covering indexes, materialized views, RBAC, RLS
- **Tools**: `psql`, `pg_dump` / `pg_restore`, `EXPLAIN ANALYZE`

---

## Getting Started

```bash
# 1. Restore the legacy database backup
pg_restore -U postgres -d lz_pharma_db backup_file.dump

# 2. Connect to the database
psql -U postgres -d lz_pharma_db

# 3. Run the optimization scripts in order
\i sql/step2_data_quality.sql
\i sql/step3_performance_tuning.sql
\i sql/step4_governance_security.sql
```

---

## Repository Structure

```
lz-pharma-db-optimization/
├── backup/
│   └── backup_file.dump              # Legacy database backup
├── sql/
│   ├── step2_data_quality.sql        # Constraints & integrity
│   ├── step3_performance_tuning.sql  # Indexes & partitioning
│   └── step4_governance_security.sql # RBAC & RLS
├── docs/
│   └── architecture_diagram.png      # Schema overview
└── README.md
```

---

## Specialization

**Advanced Database Engineering**  
Accredited by the American Council of Training and Development (ACTD)

Focus areas: Database Optimization · Partitioning · Role-Based Access Control · Indexing

---

## Skills Demonstrated

- Writing high-performance SQL queries
- Implementing secure access schemas
- Designing efficient indexes
- Constructing analytical data models
