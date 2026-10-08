# ☕ Coffee Shop Database System — Oracle DBA & PL/SQL Architecture

<div align="center">

[![Database](https://img.shields.io/badge/Database-Oracle%20Database-F80000?style=for-the-badge&logo=oracle&logoColor=white)](https://www.oracle.com/database/)
[![SQL](https://img.shields.io/badge/Language-PL%2FSQL%20%7C%20ANSI%20SQL-CC292B?style=for-the-badge)](#-database-schemas--scripts)
[![Security](https://img.shields.io/badge/Architecture-RBAC%20%26%20Tablespaces-00599C?style=for-the-badge)](#-dba-infrastructure)
[![Auditing](https://img.shields.io/badge/Compliance-Custom%20Audit%20Triggers-4E73DF?style=for-the-badge)](#-auditing--security)
[![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)](LICENSE)

<br />

**An enterprise Oracle database administration and transaction processing infrastructure.**  
*Demonstrating multi-tiered user privileges (RBAC), dedicated tablespaces, automated billing PL/SQL functions, and forensic audit logging triggers.*

[**Explore SQL Scripts (`sql/`) →**](sql/) • [**View Technical Documentation (`docs/`) →**](docs/dba_coffee_shop_report.docx)

</div>

---

## 📌 Executive Summary

The **Coffee Shop Database System** is an enterprise-grade Oracle Database Administration (DBA) project designed to model operational point-of-sale data, inventory, transactions, and audit compliance. It implements robust storage management via tablespaces, strict Role-Based Access Control (RBAC) across four distinct administrative tiers, custom PL/SQL compute functions, and transactional auditing.

---

## 🏛️ DBA Infrastructure & Storage

```mermaid
graph TD
    SystemDB[Oracle Database Instance] --> CoffeeTS[Permanent Tablespace: coffee_ts]
    SystemDB --> TempTS[Temporary Tablespace: coffee_temp]
    CoffeeTS --> AdminUser[admin_user: Full Schema & POS Operations]
    CoffeeTS --> ManagerUser[manager_user: Operational Oversight]
    CoffeeTS --> StaffUser[staff_user: Cashier & Order Entry]
    CoffeeTS --> AuditUser[audit_user: Compliance & Security Monitoring]
```

* **Dedicated Tablespaces**:
  * `coffee_ts`: 100MB initial auto-extending permanent storage.
  * `coffee_temp`: 50MB temporary tablespace for sorting, hashes, and query processing.
* **Role-Based User Separation**:
  * `admin_user`: DDL & DML permissions across Menu, Orders, and Auditing tables.
  * `manager_user`, `staff_user`, `audit_user`: Scoped least-privilege profiles.

---

## ⚙️ PL/SQL & Automation Features

* 📜 **Automated Order Calculations**: Stored PL/SQL function `calculate_total_amount(p_price, p_quantity)` for atomic bill totals.
* 🛡️ **Forensic Audit Logging**: Custom audit trail schema (`audit_log`) tracking who executed actions, target tables, timestamps, and mutation specifics.
* 📋 **Normalized Relational Model**: Clean menu definitions, customer order tables, and audit logs.

---

## 📂 Project Structure

```text
coffee-shop-database-system/
├── docs/
│   └── dba_coffee_shop_report.docx  # Full theoretical and operational DBA report
├── sql/
│   ├── admin_user.sql               # DDL, DML, PL/SQL functions, tables & triggers
│   └── system_dba.sql               # Tablespace creation, user provisioning & RBAC
├── .gitignore                       # Rules for datafiles, dumps, and logs
└── README.md                        # Portfolio case study & database architecture
```

---

## 🚀 Deployment & Usage

### 1. Execute DBA Setup (`system_dba.sql`)
Run with DBA credentials (`SYS` / `SYSTEM`):
```sql
@sql/system_dba.sql
```

### 2. Initialize Application Schema (`admin_user.sql`)
Connect as `admin_user`:
```sql
CONNECT admin_user/admin123;
@sql/admin_user.sql
```

---

## 👩‍💻 Author

**Leeza Nawaz**  
*Creative Frontend & AI/Database Engineer*  
* **GitHub**: [@lizzz-dev](https://github.com/lizzz-dev)  
* **Repository**: [lizzz-dev/coffee-shop-database-system](https://github.com/lizzz-dev/coffee-shop-database-system)
