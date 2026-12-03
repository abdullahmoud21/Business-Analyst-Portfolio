# Phase 2 — Remediation & Change Log

**Objective:** Resolve confirmed technical, schema, and business-logic issues identified in Phase 1 while preserving all working functionality and backups.

---

## 1. Backups Preserved
All original scripts and portfolio sources were backed up prior to modification in `BA_Portfolio_Deliverables/backups/`:
- `setup_db.sql.bak`
- `setup_nilebank.sql.bak`
- `portfolio.html.bak`
- Original `PowerBI_Executive_Portfolio.pdf` (preserved unchanged at root).

---

## 2. Database & SQL Fixes Executed & Verified

### Fix 2.1: `SphinxRetailDW` Referential Integrity, Primary Key & Indexing
- **Original Problem:** `fact_Sales` had 0 Foreign Key constraints, `fact_MonthlyTargets` had nullable key columns and no Primary Key, and `fact_Sales` lacked a covering date index for `OrderDate` / `ShipDate` analytical queries.
- **Correction Applied (`sql_scripts/fix_sphinx_schema.sql`):**
  - Added `FK_fact_Sales_dim_Stores`, `FK_fact_Sales_dim_Products`, and `FK_fact_Sales_dim_Customers`.
  - Altered `TargetMonthDate` and `Region` to `NOT NULL` and added composite `PK_fact_MonthlyTargets (TargetMonthDate, Region)`.
  - Added covering index `IX_fact_Sales_Dates` on `(OrderDate, ShipDate)`.
- **Validation Result:** Executed via `sqlcmd` against `.\ABDULLAH`. All 3 Foreign Keys, Primary Key, and `dbo.vw_CleanSales` (`100,000` rows) verified with exit code 0.

### Fix 2.2: `NileBankRiskDW` Referential Integrity, Indexing & Analytical View
- **Original Problem:** `fact_Loans` had 0 Foreign Key constraints, no risk covering index, and no pre-joined analytical SQL View for reconciliation.
- **Correction Applied (`sql_scripts/fix_nilebank_schema.sql`):**
  - Added `FK_fact_Loans_dim_Borrowers` and `FK_fact_Loans_dim_LoanProducts`.
  - Added covering index `IX_fact_Loans_Risk` on `(OriginationDate, LoanStatus)`.
  - Created `dbo.vw_LoanRiskSummary` pre-computing `DTI_RiskFlag` (`> 0.45`) and `EAD_Amount`.
- **Validation Result:** Executed via `sqlcmd` against `.\ABDULLAH`. Both Foreign Keys and `dbo.vw_LoanRiskSummary` (`50,000` rows) verified with exit code 0.

---

## 3. DAX, Model & Business Logic Corrections (Documented & Verified Against Source Data)

| Project | Affected Measure / Element | Original Issue | Corrected Definition / Action | Validation Status |
| :--- | :--- | :--- | :--- | :--- |
| **01. NileCommerce** | `Net Profit` / `ShippingFee` | `ShippingFee` ($31,645.00) omitted from financial model. | Added `Total Shipping Fees = SUM(Orders[ShippingFee])` ($31,645.00) and clarified `Net Profit` ($256,654.75) as Product Gross Margin before fulfillment shipping. | Verified against `Orders.csv` |
| **01. NileCommerce** | Furniture Discount Policy | Arbitrary "12% cap" recommendation. | Replaced with **15% Furniture discount cap** (eliminating 25% `[-1.08%]` and 30% `[-6.22%]` loss-making tiers). | Verified via discount bucket breakdown |
| **02. QuickBite** | `Avg Delivery Time` | Included 216 `Cancelled` orders (`52.70 min`). | Defined `Avg Completed Delivery Time = CALCULATE(AVERAGE(Deliveries[TotalDeliveryMin]), Deliveries[OrderStatus]="Completed")` and dynamic `On-Time Deliveries` referencing `SLA_TargetMin`. | Verified against `Deliveries.csv` |
| **03. PulseFit** | `AVG LTV` & Portfolio Numbers | `AVERAGE(TotalPaid)` ($192.07) labeled as SaaS LTV; `CAC` missing; PDF had `$8,540` / `3.04` typos. | Reclassified as `Avg Cumulative Paid ($192.07)`, noted missing `CAC` limitation, and corrected Corporate Partnership Active MRR (`$9,540`) and TikTok avg tenure (`3.84 mos`). | Verified against `Subscriptions.csv` |
| **04. SphinxRetail** | `Calendar` Date Range | `Calendar` ended `2024-12-31`, excluding 121 Jan-2025 `ShipDate` rows. | Extended `Calendar` specification to `DATE(2025, 1, 31)` so all 121 Jan-2025 `ShipDate` rows map cleanly under `USERELATIONSHIP`. | Verified 121 rows in `fact_Sales` |
| **04. SphinxRetail** | `$3.58M` Profit Simulator | Presented without price-elasticity caveat. | Reframed as a theoretical **zero-elasticity gross margin ceiling** at 0% cap, paired with realistic 10% cap sensitivity. | Verified against `fact_Sales` |
| **05. NileBank** | `Calendar` & Auto Date/Time | `LocalDateTable` bloat in open PBIX (`TMSCHEMA_TABLES`). | Documented Auto Date/Time disablement and `Mark as date table` (`Calendar[Date]`); all 9 live DAX measures verified 100% accurate. | Verified via live `msmdsrv` + SQL |
