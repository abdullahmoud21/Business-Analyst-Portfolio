# Phase 5 — Improved, Data-Backed Business Recommendations

Every recommendation below replaces arbitrary thresholds from earlier drafts with **verified quantitative evidence**, explicitly separating **simulated potential benefits** from **actual achieved results**, and stating **risks, assumptions, and success metrics**.

---

## Project 01: NileCommerce — Eliminate Negative-Margin Furniture Discounting (15% Cap)
*(Replaces the unsupported "12% cap" and "Suez-to-Cairo" recommendations from the original portfolio.)*

1. **Finding:** Furniture generates `$211,329` Net Revenue at only `14.96%` margin (vs. `30.19%` in Technology and `32.13%` in Office Supplies), driven by steep `25%` and `30%` discount tiers.
2. **Supporting Data:** `Orders.csv` bucket analysis: `0%` discount = `+26.67%` margin (`+$25,015` profit); `15%` = `+15.04%` (`+$6,532`); `20%` = `+7.13%` (`+$2,053`); `25%` = **`-1.08%`** (`-$175` loss); `30%` = **`-6.22%`** (`-$1,806` loss).
3. **Business Interpretation:** Every Furniture order discounted at `25%` or `30%` destroys gross margin ($1,981 in direct losses across 69 orders), whereas `15%` remains solidly profitable.
4. **Proposed Action:** Eliminate `25%` and `30%` promotional codes on Furniture and enforce a **15% maximum discount ceiling** (with `20%` reserved strictly for clearance SKUs).
5. **Expected Impact (Simulated):** Removing the 25%–30% loss-making tiers immediately eliminates `$1,981` in negative-margin sales; if those 69 orders convert at 15% instead, Furniture profit rises by an estimated `~$6,500–$8,500` (assuming partial volume retention).
6. **Risks:** Price-sensitive Furniture buyers may abandon carts if competitors offer 25%+ off.
7. **Assumptions:** Assumes competitor Furniture pricing allows 15% max promos without >30% unit volume collapse; note that `ShippingFee` ($31,645) is excluded from product margin.
8. **KPI to Monitor:** `Furniture Profit Margin %` and `Furniture Net Revenue` (monthly).
9. **How Success Should Be Measured:** Compare Furniture `Net Profit` and `Order Volume` 60 days post-policy vs. prior 60-day baseline; success = Furniture margin $\ge 18\%$ without $>15\%$ order drop.

---

## Project 02: QuickBite — Zone-Specific Fleet Allocation & Dynamic Cuisine ETAs
1. **Finding:** Overall SLA adherence is `44.82%` with `18.00%` cancellations (`92.59%` due to Excessive Delay). `Bicycles` average `42.0 min` transit (`18.42%` SLA) vs. `Motorcycles` at `22.3 min` (`49.92%` SLA).
2. **Supporting Data:** `New Cairo` (`7.8 km` avg distance) suffers `16.67%` SLA and `30.40%` cancellation rate (`64.1 min` avg), whereas `6th of October` (`7.7 km` avg distance) achieves `56.29%` SLA (`47.2 min` avg). `Fried Chicken` & `Burgers` exceed 30 min in kitchen prep alone.
3. **Business Interpretation:** Distance alone does not cause New Cairo's failure (`7.8 km` vs `7.7 km`); rather, **unrestricted Bicycle dispatch** combined with **slow kitchen prep** pushes total delivery past the 58-min cancellation threshold.
4. **Proposed Action:** (a) Restrict Bicycles strictly to dense, short-radius orders ($\le 3.5\text{ km}$ in `Dokki`, `Maadi`, `Zamalek`); (b) Route `New Cairo` and `6th of October` exclusively to Motorcycles/E-Scooters; (c) Set dynamic 55-min customer ETAs for `Fried Chicken` and `Burgers` with kitchen-ready rider dispatch triggers.
5. **Expected Impact (Simulated Potential):** Shifting Bicycle orders in sprawling zones to Motorcycles cuts transit time from `42.0 min` toward `~22 min`, targeting a **+20–25 percentage point lift in SLA adherence** and lower delay cancellations.
6. **Risks:** Motorcycle fleet shortage during peak dinner hours (7–10 PM) in New Cairo; customer conversion dip on 55-min ETAs.
7. **Assumptions:** Assumes sufficient Motorcycle rider supply can be rebalanced from central zones without raising per-order delivery cost above unit economics.
8. **KPI to Monitor:** `SLA Adherence %`, `Cancellation Rate % (Excessive Delay)`, and `Avg Customer Rating`.
9. **How Success Should Be Measured:** A/B pilot in `New Cairo` for 30 days comparing Motorcycle-only dispatch vs. historical baseline; success = `New Cairo` SLA $\ge 65\%$ and cancellations $< 12\%$.

---

## Project 03: PulseFit — Acquisition Channel CAC Audit & Basic-to-Annual Conversion
*(Replaces the unverified "cut TikTok by 50%" claim by explicitly accounting for missing CAC data.)*

1. **Finding:** `TikTok Ads` exhibits `64.96%` churn and `$82.26` avg cumulative paid (`3.84` mos avg tenure), whereas `Corporate Partnership` achieves `6.25%` churn (`$9,540` Active MRR, `$471.32` avg paid) and `Referral` achieves `8.72%` churn (`$4,025` Active MRR).
2. **Supporting Data:** `Subscriptions.csv` (800 users): `Basic Monthly` has `$2,115` Active MRR vs. `$1,800` Churned MRR; `July` showed a sharp `Technical Bugs` churn spike.
3. **Business Interpretation:** Paid social (`TikTok Ads`) acquires high-churn `18–24` users on `Basic Monthly`, creating a leaky bucket. However, **because Customer Acquisition Cost (`CAC`) is absent from the dataset**, true channel profitability ($\text{LTV} : \text{CAC}$) cannot yet be confirmed.
4. **Proposed Action:** (a) Pause incremental `TikTok Ads` scaling pending a 30-day **CAC-to-Payback audit**; (b) Reallocate growth budget toward **Referral incentives** and **Corporate Partnership** outreach; (c) Offer `Basic Monthly` users a discounted **Annual (`Elite`)** upgrade prompt at Month 2.
5. **Expected Impact (Potential):** Shifting 20% of new sign-ups from high-churn (`65%`) to Referral/Corporate (`6%–9%` churn) stabilizes monthly net MRR retention.
6. **Risks:** Corporate sales cycles are slower than paid social ads, potentially slowing top-of-funnel sign-up volume in the short term.
7. **Assumptions:** Assumes `Referral` and `Corporate Partnership` channels have scalable headroom and lower `CAC : LTV` payback than `TikTok Ads`.
8. **KPI to Monitor:** `Net MRR Growth`, `Monthly Churn Rate %` by `AcquisitionChannel`, and `CAC Payback Period (Months)` (once ad spend is integrated).
9. **How Success Should Be Measured:** Track 90-day cohort retention of new sign-ups post-budget shift; success = overall Churn Rate drops from `27.00%` toward $\le 18\%$.

---

## Project 04: SphinxRetail Enterprise — Tiered Discount Cap (10%) & Upper Egypt Fulfillment Hub
1. **Finding:** At `0%` discount cap, theoretical Net Profit reaches `$28.45M` (`+$3.58M` vs. `$24.87M` actuals). At a realistic **`10%` discount cap**, simulated Net Profit reaches **`$25,561,478.20`** (`+$693,498.60` lift), concentrated heavily in `Express` stores. Meanwhile, `Upper Egypt` averages `>3.1` shipping days and `10.6%–11.0%` return rates.
2. **Supporting Data:** `SphinxRetailDW` SQL validation (`100,000` rows): `SimProfit_0Cap = $28.45M`, `SimProfit_10Cap = $25.56M`. `Upper Egypt` missed 2024 target (`96.18%`) and `Assiut Hub` / `Aswan Express` have `10.61%–11.05%` returns vs. `~3%` in Cairo/Alexandria.
3. **Business Interpretation:** The `$3.58M` figure at `0%` cap is a **theoretical zero-elasticity ceiling** (unrealistic in retail). A **`10%` cap** preserves promotional competitiveness while recovering nearly **$700K** in Express store margins. Concurrently, shipping delays from Cairo to Upper Egypt are driving avoidable returns.
4. **Proposed Action:** (a) Enforce a **`10%` max discount cap** in `Express` stores (requiring regional manager approval above 10%); (b) Establish local forward-stocking at `Assiut Hub` for top-selling Electronics/Fashion SKUs to cut Upper Egypt shipping from `4–7 days` to `1–2 days`.
5. **Expected Impact (Simulated Potential):** `+$693.5K` margin recovery at 10% cap (assuming $<5\%$ volume elasticity loss) and potential reduction of Upper Egypt returns from `~11%` toward `~5%`.
6. **Risks:** Express store foot-traffic slowdown if competitors run 15%–20% promos; inventory holding cost at Assiut Hub.
7. **Assumptions:** Assumes customer price elasticity on Express convenience purchases is low enough that capping discounts at 10% retains $\ge 95\%$ of unit volume.
8. **KPI to Monitor:** `Express Store Profit Margin %`, `Target Achievement % (Upper Egypt & Delta)`, `Avg Shipping Days`, and `Return Rate %`.
9. **How Success Should Be Measured:** 90-day pilot in 2 Express stores + Assiut Hub; success = Express margin $+2\text{ pts}$ and Upper Egypt shipping $\le 2.0\text{ days}$.

---

## Project 05: NileBank FinTech — DTI (>45%) Underwriting Gate & Collateralized Subprime Lending
1. **Finding:** Portfolio Default Rate is `17.82%` (`$225.33M` EAD). Borrowers with `DTI > 45%` (`10,137` loans) default at **`34.25%`** (`$89.37M` EAD) vs. **`13.64%`** for `DTI <= 45%` (`2.51×` higher risk). `Poor (<580)` scores default at **`38.34%`**, and `Home Mortgage` (`$96.69M`) + `SME Business Loan` (`$69.36M`) hold `73.7%` of all EAD.
2. **Supporting Data:** `NileBankRiskDW` SQL verification (`50,000` loans): `Freelancers` default at `23.78%` vs. `Salaried` at `13.92%` (though partially confounded by lower Freelancer credit scores and higher DTI).
3. **Business Interpretation:** Unsecured lending to high-DTI (`>45%`) and subprime (`<580`) applicants is the primary controllable driver of capital loss, while 2024 defaults accelerated past `20%` in `Delta` and `Upper Egypt`.
4. **Proposed Action:** (a) Enforce a hard **`45%` DTI ceiling** for unsecured `Personal Loans` and `Credit Lines` (and `40%` for `Home Mortgages`); (b) Require collateral/co-signer for `CreditBand = Poor (<580)`; (c) Require 12-month verified bank-statement cash flow for `Freelancer` & `Self-Employed` applicants in `Delta` and `Upper Egypt`.
5. **Expected Impact (Simulated Potential):** Eliminating or collateralizing the `10,137` high-DTI loans (`$89.37M` EAD) could reduce portfolio default exposure by up to **30%–39% of total EAD** over the next origination cycle.
6. **Risks:** Tighter underwriting will reduce total loan origination volume (`$1.69B` run-rate) and interest income from higher-rate subprime tiers.
7. **Assumptions:** Assumes risk-adjusted net return on subprime (`>22%` interest) does not offset `34%–38%` default principal losses.
8. **KPI to Monitor:** `90-Day Vintage Default Rate %`, `High-Risk Loans (DTI > 45%) Share %`, and `Portfolio EAD ($)`.
9. **How Success Should Be Measured:** Track 6-month and 12-month default cohorts for 2025 originations; success = portfolio Default Rate drops from `17.82%` toward $\le 12\%$ while preserving `Salaried` & `Good+` loan growth.
