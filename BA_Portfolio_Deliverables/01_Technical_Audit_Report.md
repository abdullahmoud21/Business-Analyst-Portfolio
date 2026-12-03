# Phase 1 — Complete Technical Audit Report

**Auditor Role:** Senior Business Analyst & BI Architect  
**Scope:** Full inspection of SQL Server 2022 databases (`SphinxRetailDW`, `NileBankRiskDW`), CSV source datasets, Power BI models (`.pbix` & live SSAS `msmdsrv`), DAX measures, Power Query transformations, and business logic across all 5 portfolio projects.  
**Audit Date:** 2026-12-03

---

## Executive Summary of Audit Findings

Across all 5 projects, the core analytical models and primary KPIs are sound, but the audit uncovered **11 confirmed technical/analytical issues** (including 1 High-severity date boundary bug in SphinxRetail, 2 Medium-severity DAX scope/terminology issues in QuickBite and PulseFit, 1 High-severity portfolio text reconciliation mismatch, and several schema/business-logic refinements).

| Severity | Count | Key Themes |
| :--- | :---: | :--- |
| **High** | 3 | Calendar date boundary missing 121 Jan-2025 `ShipDate` rows (SphinxRetail); Portfolio PDF number typos vs. actual data (PulseFit); Unjustified discount cap / city spend claims without break-even/elasticity proof (NileCommerce & SphinxRetail). |
| **Medium** | 5 | `ShippingFee` excluded from NileCommerce profit; `Avg Delivery Time` includes cancelled orders & hardcoded SLA `45` (QuickBite); `AVG LTV` terminology vs. historical cumulative paid + missing `CAC` (PulseFit); SQL View vs. Power Query duplication + missing SQL Foreign Keys (SphinxRetail & NileBank). |
| **Low** | 3 | Auto Date/Time local tables enabled in `NileBank_Credit_Risk.pbix`; 1:1 bi-directional `Returns` relationship in NileCommerce; Missing `fact_MonthlyTargets` primary key. |

---

## Project 01: NileCommerce (Commercial & Retail Analytics)

**Assets Inspected:** `NileCommerce.pbix`, `Orders.csv` (1,000 rows), `Products.csv` (15 rows), `Customers.csv` (100 rows), `Returns.csv` (55 rows).

### Correct Implementations
- **Core Revenue & Margin Math:** `Total Orders` (`1,000`), `Total Sales` (`$1,001,945.00`), `Total Discount Amount` (`$50,533.25`), `Net Revenue` (`$951,411.75`), `Total Cost` (`$694,757.00`), `Net Profit` (`$256,654.75`), `Profit Margin %` (`26.98%`), and `Return Rate %` (`5.50%`) reconcile 100% with raw CSV data.
- **Star Schema:** `Customers` (`1:*`) and `Products` (`1:*`) connect cleanly to `Orders`, with a DAX `Calendar` table sorted by `Month Number`.

### Confirmed Issues & Gaps
1. **[Medium] `ShippingFee` ($31,645.00) Excluded from Financial Model:** `Orders.csv` contains a `ShippingFee` column totaling `$31,645.00`, which is neither included in `Net Revenue` nor tracked as a fulfillment cost in `Net Profit`.
2. **[Low] 1:1 Bi-Directional `Returns` Relationship:** `Returns[OrderID]` $\leftrightarrow$ `Orders[OrderID]` uses `1:1 (Both)`. While safe at 1,000 rows with 1 return per order, bi-directional filtering can create ambiguity if multi-item returns or additional tables are introduced. Best practice is `Orders` (`1`) $\rightarrow$ `Returns` (`*` or `1:1` Single) or using `CROSSFILTER` in DAX.
3. **[High] Business Logic — "12% Discount Ceiling" & "Suez vs. Cairo" Claims Unsupported:**
   - **Discount Audit:** Furniture orders at `15%` discount still achieve **`15.04%` margin** (`+$6,532` profit), and `20%` achieves `7.13%` (`+$2,053`), whereas **`25%` (`-1.08%`, `-$175`)** and **`30%` (`-6.22%`, `-$1,806`)** generate net losses. Thus, "12%" was an arbitrary cap; the data-supported threshold is **eliminating 25%–30% discounts (or capping at 15%)**.
   - **City Margin Audit:** Reallocating spend from Suez (`26.45%` margin) to Cairo (`26.08%` margin) is contradicted by the data—Cairo actually has the *lowest* margin of all 8 cities, whereas **Tanta (`29.07%`)** is the highest-margin city.

### Recommended Fixes
- Document `ShippingFee` treatment explicitly (add `Total Shipping Fees` measure or clarify `Net Profit` as Gross Product Margin before shipping).
- Replace the 12% discount cap and Suez-to-Cairo recommendations with data-verified thresholds (15% Furniture cap; Tanta/Mansoura high-margin focus).

---

## Project 02: QuickBite (Delivery & Operations Analytics)

**Assets Inspected:** `QuickBite Delivery Operations & SLA Dashboard.pbix`, `Deliveries.csv` (1,200 rows), `Restaurants.csv` (20 rows), `Riders.csv` (40 rows), `Customers.csv` (80 rows).

### Correct Implementations
- **Core Counts & Rates:** `Total Deliveries` (`1,200`), `Completed Orders` (`984`), `Cancelled Orders` (`216`), `Cancellation Rate %` (`18.00%`), `SLA Adherence %` (`44.82%`), and `Avg Customer Rating` (`3.15`) reconcile 100% with CSV totals.
- **Star Schema:** `Restaurants`, `Riders`, `Customers`, and `Calendar` all connect `1:*` single-direction to `Deliveries`.

### Confirmed Issues & Gaps
1. **[Medium] Inconsistent Population Scope in `Avg Delivery Time`:** `Avg Delivery Time = AVERAGE(Deliveries[TotalDeliveryMin])` averages over **all 1,200 rows** (`52.70 min`), including 216 `Cancelled` orders that were never delivered, whereas `SLA Adherence %` filters strictly to `Completed Orders` (`984` rows).
2. **[Medium] Hardcoded SLA Target (`<= 45`):** `On-Time Deliveries` hardcodes `45` instead of dynamically evaluating `Deliveries[TotalDeliveryMin] <= Deliveries[SLA_TargetMin]`. If zone-specific SLAs are introduced, the measure will break.
3. **[Low] Correlation vs. Causation in Zone Delays:** `New Cairo` (`7.8 km` avg distance, `16.67%` SLA) and `6th of October` (`7.7 km` avg distance, `56.29%` SLA) have nearly identical average distances, proving distance alone does not explain New Cairo's collapse—**Bicycle allocation (`18.42%` SLA, `42.0 min` avg transit)** combined with slow cuisines (`Fried Chicken`, `Burgers`) must be tested together.

### Recommended Fixes
- Add `Avg Completed Delivery Time (Min)` scoped to `OrderStatus = "Completed"` and update `On-Time Deliveries` to reference `SLA_TargetMin` dynamically.
- Refine vehicle allocation recommendations to test Bicycle vs. Motorcycle impact *within* each zone.

---

## Project 03: PulseFit (SaaS & FinTech Analytics)

**Assets Inspected:** `PulseFit — SaaS Revenue, Retention & Churn Command Center.pbix`, `Subscriptions.csv` (800 rows), `Customers.csv` (800 rows), `Plans.csv` (4 rows).

### Correct Implementations
- **Core SaaS Metrics:** `Total Subscribers` (`800`), `Active Subscribers` (`584`), `Churned Subscribers` (`216`), `Churn Rate %` (`27.00%`), `Active MRR` (`$20,665`), `Churned MRR` (`$5,135`), and `ARPU` (`$35.39`) reconcile 100%.

### Confirmed Issues & Gaps
1. **[Medium] `AVG LTV` Terminology & Methodology Error:** `AVG LTV = AVERAGE(Subscriptions[TotalPaid])` (`$192.07`) measures **historical cumulative cash collected to date** (which truncates active users who joined in Q3/Q4 2024), **not** forward-looking SaaS Lifetime Value ($\text{ARPU} \div \text{Monthly Churn}$).
2. **[Medium] Missing Customer Acquisition Cost (`CAC`):** `Subscriptions.csv` and `Customers.csv` contain **zero ad-spend or CAC data**. Recommending cutting TikTok Ads by "50%" based solely on churn (`64.96%`) assumes TikTok CAC is not low enough to offset short tenure—an unverified assumption that must be flagged.
3. **[High] Portfolio Text Reconciliation Errors:** The original `portfolio.html` / PDF listed `Corporate Partnership` Active MRR as `$8,540` (actual verified data: **`$9,540`**) and `TikTok Ads` avg tenure as `3.04` months (actual verified data: **`3.84` months**).

### Recommended Fixes
- Rename/clarify `Avg Cumulative Paid` vs. `Estimated SaaS LTV`, explicitly document the missing `CAC` limitation, and correct the `$9,540` and `3.84` figures in the new portfolio.

---

## Project 04: SphinxRetail Enterprise (SQL Server + Power BI)

**Assets Inspected:** `SphinxRetail_Enterprise.pbix`, SQL Server `.\ABDULLAH` database `SphinxRetailDW` (`dim_Stores` 12, `dim_Products` 40, `dim_Customers` 2,000, `fact_Sales` 100,000, `fact_MonthlyTargets` 144, `vw_CleanSales`).

### Correct Implementations
- **Reconciliation:** SQL `CleanNetRev` (`$89,037,013.60`), `TotalCost` (`$64,169,034.00`), `TotalRevTarget` (`$89,187,364.00`), and `TotalProfitTarget` (`$24,907,010.00`) reconcile 100% with Power BI visuals (`$89.04M`, `$24.87M` profit, `$89.19M` target, `99.83%` achievement).
- **Galaxy Schema & RLS:** `dim_Region` bridge filters both `fact_Sales` and `fact_MonthlyTargets`; `Alexandria Manager` RLS (`$15.08M` actual vs `$15.04M` target) verified accurately.

### Confirmed Issues & Gaps
1. **[High] Calendar Date Boundary Misses 121 `ShipDate` Rows in Jan 2025:** SQL audit confirmed `121` rows in `fact_Sales` have `ShipDate` between `2025-01-01` and `2025-01-06`, while Power BI `Calendar` stops at `2024-12-31`. When `Shipped Revenue` activates `USERELATIONSHIP('Calendar'[Date], fact_Sales[ShipDate])` under a Year filter, those 121 rows are excluded into `(Blank)`.
2. **[Medium] SQL Server Schema Constraints & View Duplication:** `SphinxRetailDW` has **0 Foreign Keys** (`sys.foreign_keys`) and `fact_MonthlyTargets` lacks a Primary Key. Additionally, `vw_CleanSales` exists in SQL Server, yet Power BI still connects to raw `fact_Sales` and duplicates `Trim`/`Capitalize`/`Replace null` in Power Query.
3. **[High] `$3.58M` Simulated Profit Opportunity Lacks Price-Elasticity Caveat:** `$28.45M - $24.87M = $3.58M` is mathematically exact at `Max Discount Cap = 0.00`, **but** assumes zero demand elasticity (100% of discounted buyers still buy at full price). Presenting `$3.58M` without elasticity sensitivity is analytically incomplete.

### Recommended Fixes
- Add Foreign Keys & Indexes in `SphinxRetailDW` (non-destructive `ALTER TABLE ... ADD CONSTRAINT`).
- Extend `Calendar` in documentation/SQL to `2025-01-31` so all `ShipDate` values map cleanly.
- Reframe `$3.58M` as a *theoretical zero-elasticity gross ceiling* and test realistic `5%–10%` cap scenarios.

---

## Project 05: NileBank FinTech (Banking & Credit Risk)

**Assets Inspected:** `NileBank_Credit_Risk.pbix` (plus live `msmdsrv` SSAS inspection), SQL Server `.\ABDULLAH` database `NileBankRiskDW` (`dim_LoanProducts` 5, `dim_Borrowers` 15,000, `fact_Loans` 50,000).

### Correct Implementations
- **All 9 Live DAX Measures Verified:** `Total Loans` (`50,000`), `Total Funded Amount` (`$1.69B`), `Total Collected` (`$1.15B`), `Defaulted Loans` (`8,908`), `Default Rate %` (`17.82%`), `Exposure at Default (EAD)` (`$225,325,941.00` = `$225.33M`), `Average Interest Rate %` (`18.86%`), `Avg DTI Ratio %` (`35.11%`), and `High-Risk Loans` (`10,137` where `DTI_Ratio > 0.45`) all reconcile 100% with SQL Server `NileBankRiskDW`.
- **DTI Risk Evidence Verified:** SQL confirmed `DTI > 45%` defaults at **`34.25%`** (`$89.37M` EAD) vs. **`13.64%`** for `DTI <= 45%` (`2.51×` risk ratio).

### Confirmed Issues & Gaps
1. **[Low] Auto Date/Time Enabled & `Calendar` Not Marked as Date Table:** Live `TMSCHEMA_TABLES` showed `DateTableTemplate_...` and `LocalDateTable_...` bloat inside `NileBank_Credit_Risk.pbix`.
2. **[Medium] Missing Foreign Keys in `NileBankRiskDW`:** `sys.foreign_keys` returned 0 rows (though 0 orphan rows exist).
3. **[Low] Correlation Note on Freelancers & Credit Score:** `Freelancer` borrowers (`23.73%` default) were generated with a `-35` credit score penalty, meaning higher Freelancer defaults are partially driven by lower Credit Scores and higher DTI—both must be controlled in underwriting recommendations.

### Recommended Fixes
- Add Foreign Keys in `NileBankRiskDW` (`fact_Loans` $\rightarrow$ `dim_Borrowers` & `dim_LoanProducts`) and create a clean analytical SQL View (`vw_LoanRiskSummary`) for portfolio validation.
- Document Auto Date/Time disablement and Date Table marking best practices.
