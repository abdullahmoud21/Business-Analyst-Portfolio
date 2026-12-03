# Phase 3 — Business Analysis Documentation (All 5 Projects)

**Note on Scope:** All stakeholder roles, business problems, and requirements below are structured **simulated business requirements** derived from the actual data models, SQL databases, and Power BI dashboards built across the five projects.

---

## 1. Business Problem Definitions

| Project | Business Problem | Why It Matters | Affected Business Objectives | Key Decisions Required |
| :--- | :--- | :--- | :--- | :--- |
| **01. NileCommerce** | Gross sales reached $1.00M, but heavy promotional discounting ($50.53K) and 55 product returns (5.50%) erode bottom-line margins in specific categories. | Uncontrolled 25%–30% discounts on Furniture produce negative margins (`-1.08%` to `-6.22%`), while defective hardware damages brand trust. | Gross margin preservation; defect reduction; regional marketing ROI. | What discount ceiling protects Furniture profitability? Which supplier/SKU requires quality intervention? |
| **02. QuickBite** | Only 44.82% of completed orders meet the 45-minute delivery SLA, resulting in an 18.00% cancellation rate (216 orders) and a 3.15/5.00 average rating. | High cancellation rates directly forfeit delivery revenue and permanently churn repeat food-delivery customers. | On-time SLA compliance (target ≥ 85%); cancellation reduction; fleet efficiency. | Are delays caused by restaurant kitchens or courier transit? Which vehicle types should be restricted from sprawling zones? |
| **03. PulseFit** | Despite 800 subscriber sign-ups, 27.00% churn (216 users, $5,135 Churned MRR) stalls recurring revenue growth at $20,665 Active MRR. | High early-month churn wastes marketing spend before subscribers reach break-even tenure. | Net MRR growth; retention stabilization; channel unit-economics optimization. | Which acquisition channels produce high-churn cohorts? Which subscription plans retain users longest? |
| **04. SphinxRetail** | Across $89.04M in 3-year revenue, 2024 YoY growth decelerated from +27.21% to +9.59%, Q4 regional targets were missed, and Express store discounting + Upper Egypt shipping lags erode margins and drive returns. | Missing regional targets and shipping delays threaten omni-channel expansion, while dirty database records corrupt manual reporting. | Annual revenue target achievement (≥ 100%); margin recovery; supply-chain SLA reliability. | Where should discount caps be enforced? How to resolve Upper Egypt fulfillment lag? How to secure regional manager data access? |
| **05. NileBank** | Across $1.69B in funded loans (50,000 accounts), 17.82% of loans defaulted, locking $225.33M in Exposure at Default (EAD), with 2024 defaults spiking past 20% in Delta and Upper Egypt. | Unchecked subprime and high-DTI defaults threaten capital adequacy ratios and bank profitability. | Portfolio credit quality; EAD reduction; risk-adjusted underwriting. | What Credit Score and DTI thresholds require stricter underwriting? Which loan products and borrower segments drive dollar EAD? |

---

## 2. Stakeholder Analysis (Simulated Business Roles)

### Flagship Project 04: SphinxRetail Enterprise
| Stakeholder | Information Needed | Key Decisions Made |
| :--- | :--- | :--- |
| **CEO** | 3-Year Net Revenue ($89.04M), YoY Growth % (2023 vs. 2024), Channel Shift (In-Store vs. Mobile App). | Capital allocation between physical stores and digital channels. |
| **CFO** | Net Profit ($24.87M), Budget vs. Actual Variance (-$150.35K), What-If Discount Cap profit sensitivity. | Setting maximum promotional discount policies by store format. |
| **VP of Supply Chain** | Shipped Revenue (`USERELATIONSHIP`), Avg Shipping Days (1.54), Regional Return Rate % (Upper Egypt). | Warehouse hub placement and regional courier SLA contracts. |
| **VP of Merchandising** | Dynamic Product Rank (`RANKX` 1–40), Product Drill-Through trends, Supplier Margin vs. Return Scatter. | Supplier contract renewals, SKU rationalization, and inventory focus. |
| **Regional Managers (4)** | Region-isolated sales, targets, and store scorecards (via Row-Level Security). | Local store staffing, regional promotions, and branch target tracking. |

### Projects 01, 02, 03 & 05 Key Stakeholders
- **NileCommerce:** CFO (margins & discounts), Warehouse Manager (return reasons & defective SKUs), VP of Sales (city & segment profitability).
- **QuickBite:** VP of Operations (SLA adherence & cancellations), Restaurant Relations Lead (kitchen prep bottlenecks), Fleet Dispatch Manager (vehicle-to-zone deployment).
- **PulseFit:** CEO (Active MRR & ARPU), Head of Growth (acquisition channel churn & cumulative revenue), Product Lead (Q3 technical bug churn spike).
- **NileBank:** Chief Risk Officer (Default Rate % & EAD), Underwriting Lead (Credit Band & DTI thresholds), Portfolio Strategy Lead (product EAD concentration & regional trends).

---

## 3. Formal Business, Functional & Non-Functional Requirements

### Flagship Project 04: SphinxRetail Enterprise
- **Business Requirements (BR):**
  - `BR-SR-01`: Track 3-year Net Revenue, Net Profit, and Budget Target Achievement across all 4 Egyptian regions.
  - `BR-SR-02`: Quantify supply-chain shipping lag (`ShipDate` vs. `OrderDate`) and its relationship to product returns.
  - `BR-SR-03`: Simulate profit recovery from capping promotional discounts without altering historical transaction records.
  - `BR-SR-04`: Enforce regional data isolation so Regional Managers view only their assigned region's data.
- **Functional Requirements (FR):**
  - `FR-SR-01`: System shall cleanse inconsistent `Channel` casing/whitespace, `OrderStatus` casing, and `NULL` `DiscountPct` values prior to reporting.
  - `FR-SR-02`: System shall link `fact_Sales` and `fact_MonthlyTargets` via a conformed `dim_Region` bridge and 3-year `Calendar` dimension.
  - `FR-SR-03`: System shall compute `Shipped Revenue` using `USERELATIONSHIP` on the inactive `ShipDate` relationship.
  - `FR-SR-04`: System shall provide a `Max Discount Cap` What-If slider (`0.00` to `0.25`) recalculating `Simulated Net Profit`.
  - `FR-SR-05`: System shall support right-click Drill-Through from any product to a single-product dossier (`Product Deep-Dive`) and custom hover tooltips (`TT_Store_Details`).
- **Non-Functional Requirements (NFR):**
  - `NFR-SR-01`: Report must ingest 100,000+ SQL Server rows cleanly and render cross-filtered visuals smoothly in Power BI Desktop.
  - `NFR-SR-02`: RLS rules (`dim_Region[Region]`) must filter both Actuals and Targets simultaneously.
- **Business Rules:**
  - `RULE-SR-01`: `Net Revenue = Quantity * UnitPrice * (1 - ISNULL(DiscountPct, 0))`.
  - `RULE-SR-02`: `Target Variance = [Net Revenue] - [Revenue Target]` (negative indicates shortfall).
- **Acceptance Criteria:**
  - `AC-SR-01`: Total 3-year Net Revenue equals `$89,037,013.60` (`$89.04M`) and Target Achievement equals `99.83%`.
  - `AC-SR-02`: `View as: Alexandria Manager` restricts Net Revenue to `$15.08M` and Target to `$15.04M`.

### Core Requirements for Projects 01, 02, 03 & 05
- **NileCommerce (`BR-NC-01`, `FR-NC-01`):** Calculate gross/net revenue, profit margin, and return rate; support category-to-subcategory drill-down and return-reason cross-filtering (`AC-NC-01`: Net Revenue `$951.41K`, Return Rate `5.50%`).
- **QuickBite (`BR-QB-01`, `FR-QB-01`):** Separate Kitchen Prep vs. Transit minutes by cuisine and vehicle type; evaluate 45-minute SLA compliance (`AC-QB-01`: SLA Adherence `44.82%`, Cancellation Rate `18.00%`).
- **PulseFit (`BR-PF-01`, `FR-PF-01`):** Separate Active MRR (`$20,665`) from Churned MRR (`$5,135`); track churn by acquisition channel, plan tier, and month (`AC-PF-01`: Churn Rate `27.00%`, Active Users `584`).
- **NileBank (`BR-NB-01`, `FR-NB-01`):** Compute Default Rate %, EAD, Avg DTI, and High-Risk Loan count (`DTI > 0.45`) across Credit Bands, Employment Statuses, and Loan Products (`AC-NB-01`: Default Rate `17.82%`, EAD `$225.33M`, High-Risk Loans `10,137`).

---

## 4. Root-Cause Analysis (5 Whys, Segmentation & Comparative Analysis)

### QuickBite — 5 Whys on 18.00% Cancellation Rate
1. **Why are 18.00% of orders (216/1,200) being cancelled?** Because `92.59%` (200/216) of cancellations cite **Excessive Delay**.
2. **Why are deliveries exceeding the 45-min SLA (avg 52.70 min overall)?** Both kitchen preparation and road transit exceed budget in specific segments.
3. **Why is road transit averaging 42.0 min for Bicycles vs. 22.3 min for Motorcycles?** Bicycles are assigned to sprawling zones like `New Cairo` (`7.8 km` avg distance, `16.67%` SLA).
4. **Why does `6th of October` (`7.7 km` avg distance) achieve `56.29%` SLA while `New Cairo` (`7.8 km`) achieves only `16.67%`?** *(Confirmed vs. Possible)*: Confirmed data shows `New Cairo` suffers higher combined kitchen prep + transit times (`64.1 min` avg vs `47.2 min`), driven by a higher concentration of slow cuisines (`Fried Chicken`, `Burgers`) and Bicycle dispatch overlap.
5. **Root Cause:** Uncoupled kitchen-prep dispatch + non-zone-restricted Bicycle routing.

### SphinxRetail — Comparative & Trend Root-Cause Analysis
- **Confirmed Cause (Q4 2024 Target Shortfall):** `Delta` (`99.17%` 3-yr / `97.56%` 2024) and `Upper Egypt` (`98.46%` 3-yr / `96.18%` 2024) underperformed targets due to Q4 2024 transaction volume shifts combined with ambitious Q4 target multipliers.
- **Confirmed Cause (Upper Egypt Return Rate):** Upper Egypt averages `3.1+` shipping days (vs. `1.1–1.3` elsewhere), which directly triggers higher return probabilities (`10.6%–11.0%` at Assiut/Aswan vs. `~3%` in Cairo/Alexandria).

### NileBank — Segmentation & Correlation Caution
- **Confirmed Finding:** `Poor (<580)` credit scores default at `38.34%`, and `DTI > 45%` loans default at `34.25%` vs. `13.64%` for `DTI <= 45%` (`2.51×` risk multiplier).
- **Correlation vs. Causation Note:** `Freelancers` show a `23.73%` default rate vs. `13.92%` for `Salaried` borrowers. However, Freelancers in the dataset also carry lower average Credit Scores and higher Avg DTI (`0.37` vs. `0.34`)—so employment type alone is partially confounded with credit score and leverage.
