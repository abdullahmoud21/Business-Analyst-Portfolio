# Phase 4 — Data Validation & Testing Documentation

**Testing Policy:** Every test result below reflects **actual executed validation** against SQL Server (`.\ABDULLAH`), source CSV datasets (`audit_all_projects.js`), live `msmdsrv` SSAS (`NileBank_Credit_Risk.pbix`), and verified Power BI Desktop captures. Closed `.pbix` UI interactions not re-executed live are explicitly marked rather than assumed.

---

## 1. Flagship Test Suite: Project 04 — SphinxRetail Enterprise (11 Test Cases)

| Test ID | Description | Preconditions | Test Steps | Expected Result | Actual Result (Observed) | Status |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `TC-SR-01` | 3-Year Net Revenue & Net Profit Reconciliation | `SphinxRetailDW` online; `vw_CleanSales` active. | Execute SQL `SUM(Quantity*UnitPrice*(1-DiscountPct))` and subtract COGS; compare to Power BI Page 1 cards. | Net Revenue = `$89,037,013.60` (`$89.04M`); Net Profit = `$24,867,979.60` (`$24.87M`). | SQL: `$89,037,013.60` / `$24,867,979.60`; PBI Page 1: `89.04M` / `24.87M`. | **Pass** |
| `TC-SR-02` | Multi-Fact Budget Target & Variance Reconciliation | `fact_MonthlyTargets` loaded (`144` rows). | Query `SUM(RevenueTarget)` in SQL and compare to Page 1 `Revenue Target` and `Target Variance`. | Target = `$89,187,364.00` (`$89.19M`); Variance = `-$150,350.40`; Achievement = `99.83%`. | SQL: `$89,187,364.00`; PBI Table: `89,187,364.00`, `-150,350.40`, `99.83%`. | **Pass** |
| `TC-SR-03` | 3-Year YoY Growth % Verification | 2022–2024 `OrderDate` data loaded. | Group SQL Net Revenue by `YEAR(OrderDate)`; calculate 2023 & 2024 YoY %; compare to PBI. | 2022: `$24.29M`; 2023: `$30.89M` (`+27.21%`); 2024: `$33.86M` (`+9.59%`). | SQL: `24,286,548.40`, `30,893,774.85` (`+27.21%`), `33,856,690.35` (`+9.59%`). | **Pass** |
| `TC-SR-04` | Dirty Data Cleansing (`Channel`, `OrderStatus`, `NULL` Discounts) | Raw `fact_Sales` contains 960 `NULL`s and mixed casing. | Query `DISTINCT Channel, OrderStatus` and `COUNT(*) WHERE DiscountPct IS NULL` on `vw_CleanSales`. | 3 clean Channels, 2 clean Statuses, `0` NULL discounts. | SQL: 6 clean combinations (`In-Store`, `Mobile App`, `Website` × `Completed`, `Returned`), `0` NULLs. | **Pass** |
| `TC-SR-05` | Edge Case: `ShipDate` Boundary Coverage (Jan 2025) | `Calendar` ends `2024-12-31`. | Query `COUNT(*) FROM fact_Sales WHERE ShipDate > '2024-12-31'`. | `0` rows outside Calendar. | **121 rows** (`2025-01-01` to `2025-01-06`) fall outside `2022–2024` Calendar! | **Fail (Flagged & Documented)** |
| `TC-SR-06` | Supply Chain `Avg Shipping Days` & `Return Rate %` | `vw_CleanSales` accessible. | Compute SQL `AVG(DATEDIFF(DAY, OrderDate, ShipDate))` and Return Rate %; compare to Page 2. | `1.54` days; `4.38%` return rate. | SQL: `1.54` days, `4.38%`; PBI Page 2: `1.54`, `4.38%`. | **Pass** |
| `TC-SR-07` | What-If Discount Cap Simulator (`0%` & `10%` Cap) | `Max Discount Cap` parameter active. | Compute SQL simulated profit at `0%` cap and `10%` cap; compare `0%` cap to Page 2 card. | `0%` Cap = `$28,449,504.00` (`$28.45M`); `10%` Cap = `$25,561,478.20`. | SQL: `$28,449,504.00` / `$25,561,478.20`; PBI Page 2 at `0.00`: `28.45M`. | **Pass** |
| `TC-SR-08` | Dynamic Product Ranking (`RANKX`) | `ALLSELECTED(dim_Products)` in `Product Revenue Rank`. | Query Top 3 Products by Net Revenue in SQL; compare to Page 2 Leaderboard. | #1 `Audio Model 125`, #2 `Tablets Model 129`, #3 `Audio Model 109`. | SQL & PBI Page 2 match exact top 3 (`$5.95M`, `$5.76M`, `$5.67M`). | **Pass** |
| `TC-SR-09` | Drill-Through & Custom Hover Tooltip UX | Page 3 Drill-Through & `TT_Store_Details` configured. | Verify Page 3 (`Smartphones Model 133`) & Page 5 Tooltip (`San Stefano Flagship`) captures. | Single-product metrics (`$5.06M`) & store tooltip (`29.27%` margin, `3.33%` ret) render. | Verified in Page 3 & Page 5 screenshots (`p4_page3_drillthrough.png`, `p4_custom_tooltip.jpg`). | **Pass** |
| `TC-SR-10` | Row-Level Security (`Alexandria Manager`) | RLS rule `[Region] = "Alexandria"` on `dim_Region`. | Query SQL Alexandria Net Revenue, Net Profit, and Target; compare to `View as: Alexandria Manager`. | Actual: `$15,082,636.60` (`$15.08M`), Profit: `$4,109,531.60` (`$4.11M`), Target: `$15,038,372.00` (`$15.04M`). | Exact match in SQL and PBI RLS screenshot (`p4_rls_alexandria.png`). | **Pass** |
| `TC-SR-11` | SQL Server Foreign Key Referential Integrity | `fix_sphinx_schema.sql` executed. | Query `sys.foreign_keys` and check for orphan IDs in `fact_Sales`. | 3 Foreign Keys active, 0 orphan records. | SQL verified 3 FKs (`Stores`, `Products`, `Customers`) and `0` orphans. | **Pass** |

---

## 2. Test Coverage for Projects 01, 02, 03 & 05

| Test ID | Project | Description | Expected Result | Actual Result (Observed) | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `TC-NC-01` | **NileCommerce** | Revenue, Discount, Cost, Margin & Return Reconciliation | NetRev `$951,411.75`, NetProfit `$256,654.75`, Disc `$50,533.25`, Return `5.50%`. | Exact match between `audit_all_projects.js` and PBI cards (`951.41K`, `256.65K`, `50.53K`, `5.50%`). | **Pass** |
| `TC-NC-02` | **NileCommerce** | Furniture Discount Tier Profitability Check | Verify margin across 0%–30% discount tiers. | `15%` = `+15.04%`, `20%` = `+7.13%`, `25%` = `-1.08%`, `30%` = `-6.22%`. | **Pass** |
| `TC-QB-01` | **QuickBite** | Operational KPIs & SLA Reconciliation | `1,200` Total, `18.00%` Cancel, `44.82%` SLA, `3.15` Rating. | Exact match between `Deliveries.csv` audit and PBI cards. | **Pass** |
| `TC-QB-02` | **QuickBite** | Vehicle & Zone Bottleneck Verification | Bicycles vs. Motorcycles transit & SLA; New Cairo vs. 6th Oct. | Bicycle: `42.0 min` transit, `18.42%` SLA; Motorcycle: `22.3 min`, `49.92%` SLA. | **Pass** |
| `TC-PF-01` | **PulseFit** | SaaS MRR, Churn Rate & ARPU Reconciliation | Active `584`, Churn `27.00%`, Active MRR `$20,665`, ARPU `$35.39`. | Exact match between `Subscriptions.csv` audit and PBI cards. | **Pass** |
| `TC-PF-02` | **PulseFit** | Channel Metrics Reconciliation | Verify TikTok Ads & Corporate Partnership figures. | TikTok: `64.96%` churn, `3.84 mos`; Corp Partnership: `6.25%` churn, `$9,540` Active MRR (PDF typo fixed). | **Pass** |
| `TC-NB-01` | **NileBank** | Live SSAS + SQL Server Portfolio Reconciliation | `50,000` loans, `$1.69B` funded, `17.82%` default, `$225.33M` EAD. | Live `msmdsrv` + `vw_LoanRiskSummary` match 100% (`$225,325,941.00` EAD). | **Pass** |
| `TC-NB-02` | **NileBank** | Credit Band & Employment Risk Verification | `Poor (<580)` default rate & `Freelancer` default rate. | `Poor (<580)`: `38.34%` (8,348 loans); `Freelancer`: `23.78%` (10,122 loans). | **Pass** |
| `TC-NB-03` | **NileBank** | High-Risk DTI (`> 0.45`) Count & Default Split | Count `DTI > 0.45` and compare default rate vs `<= 0.45`. | `10,137` loans default at **`34.25%`** vs. `13.64%` for `<= 0.45`. | **Pass** |
| `TC-NB-04` | **NileBank** | SQL Foreign Key Integrity | 2 Foreign Keys active, 0 orphan records. | `fix_nilebank_schema.sql` verified 2 FKs and `0` orphans. | **Pass** |
