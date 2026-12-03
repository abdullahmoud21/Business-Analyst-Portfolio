# Phase 7 — Final Quality Assurance Report

**Date:** 2026-12-03  
**Target Role:** Junior Business Analyst (also aligned for Junior BI Analyst / Junior Data Analyst)  
**Scope:** Full technical audit, SQL Server schema remediation, Business Analysis documentation, QA testing, recommendation upgrades, and creation of the 12-page `Business_Analyst_Portfolio.pdf`.

---

## 1. Deliverables Checklist

| # | Deliverable | Location | Status |
| :---: | :--- | :--- | :--- |
| 1 | Original Portfolio PDF (Unchanged) | `PowerBI_Portfolios/PowerBI_Executive_Portfolio.pdf` (`3.98 MB`, `01:22 AM`) | **Preserved** |
| 2 | Technical Audit Report | `BA_Portfolio_Deliverables/01_Technical_Audit_Report.md` | **Complete** |
| 3 | Corrected SQL Scripts + Backups | `BA_Portfolio_Deliverables/sql_scripts/` & `backups/` | **Executed & Verified** |
| 4 | DAX/Model Remediation Log | `BA_Portfolio_Deliverables/02_Remediation_and_Change_Log.md` | **Complete** |
| 5 | Business Analysis Documentation | `BA_Portfolio_Deliverables/03_Business_Analysis_Documentation.md` | **Complete** |
| 6 | Process Analysis Diagrams (Mermaid) | `BA_Portfolio_Deliverables/04_Process_Analysis_Diagrams.md` | **Complete** |
| 7 | Requirements Traceability Matrix (RTM) | `BA_Portfolio_Deliverables/05_Requirements_Traceability_Matrix.md` | **Complete** |
| 8 | Data Validation & Test Results (21 Cases) | `BA_Portfolio_Deliverables/06_Test_Plan_and_Validation_Results.md` | **Executed & Verified** |
| 9 | Improved Business Recommendations | `BA_Portfolio_Deliverables/07_Improved_Business_Recommendations.md` | **Complete** |
| 10 | New Recruiter-Facing Portfolio PDF | `PowerBI_Portfolios/Business_Analyst_Portfolio.pdf` (**12 pages**, `2.00 MB`) | **Complete** |
| 11 | Final QA Report | `BA_Portfolio_Deliverables/08_Final_QA_Report.md` | **Complete** |

---

## 2. Verification & Honesty Notes
- **SQL Server Databases (`SphinxRetailDW`, `NileBankRiskDW`):** Foreign Keys, Primary Key (`PK_fact_MonthlyTargets`), covering indexes, `dbo.vw_CleanSales`, and `dbo.vw_LoanRiskSummary` were executed via `sqlcmd` against `.\ABDULLAH` and verified with exit code `0`.
- **Live Power BI Model (`NileBank_Credit_Risk.pbix`):** All 9 DAX measures were queried directly from the running `msmdsrv` SSAS instance and reconciled 100% against `NileBankRiskDW`.
- **Closed `.pbix` Files (`NileCommerce`, `QuickBite`, `PulseFit`, `SphinxRetail_Enterprise`):** Because Power BI Desktop `.pbix` files are binary packages and only `NileBank_Credit_Risk.pbix` was open, DAX/Calendar refinements for closed `.pbix` files (e.g., extending SphinxRetail `Calendar` to `2025-01-31`, `Completed`-scoped QuickBite delivery time) are documented in `02_Remediation_and_Change_Log.md` and reconciled against source SQL/CSV data rather than claiming unexecuted live `.pbix` edits.
- **Data Integrity & Accuracy:** All early portfolio typos (`$8,540` vs `$9,540` Corporate MRR; `3.04` vs `3.84` TikTok tenure; `23.73%` vs `23.78%` Freelancer default) and unsupported assumptions (12% NileCommerce cap; zero-elasticity `$3.58M` SphinxRetail gain; missing `CAC` in PulseFit) were corrected in the new `Business_Analyst_Portfolio.pdf`.
