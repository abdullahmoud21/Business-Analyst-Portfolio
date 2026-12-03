# Phase 3 — Business Process Analysis (AS-IS & TO-BE)

## 1. QuickBite Delivery Operations — AS-IS vs. TO-BE Process

### AS-IS Process (Current Bottlenecked Workflow)
In the current state, order dispatch does not account for cuisine prep duration or zone-to-vehicle distance compatibility, resulting in `44.82%` SLA adherence and `18.00%` cancellations (`92.59%` from Excessive Delay).

```mermaid
flowchart LR
    A["Customer Places Order"] --> B["Flat 45-Min SLA Promised"]
    B --> C["Unrestricted Rider Dispatch (Bicycles sent to New Cairo 7.8km)"]
    B --> D["Kitchen Prep Starts (Fried Chicken/Burgers ~30+ min)"]
    C --> E["Rider Waits / Slow Bicycle Transit (42.0 min avg)"]
    D --> E
    E --> F{"Total Time <= 45 min?"}
    F -- "No (55.18%)" --> G["Late Delivery (>58 min) -> 18% Cancellation / 1-2 Star Rating"]
    F -- "Yes (44.82%)" --> H["Order Completed"]
```

### Identified Bottlenecks
1. **Unsegmented Vehicle Dispatch:** Assigning Bicycles (`42.0 min` avg transit) to sprawling zones (`New Cairo`, `6th of October`).
2. **Static SLA Promise:** Promising 45 minutes regardless of `Fried Chicken`/`Burgers` kitchen prep times.

### TO-BE Process (Optimized Target Workflow)

```mermaid
flowchart LR
    A["Customer Places Order"] --> B{"Cuisine Prep Tier?"}
    B -- "Fast (Sushi/Desserts)" --> C["Standard 40-Min SLA"]
    B -- "Slow (Fried Chicken/Burgers)" --> D["Dynamic 55-Min ETA + Kitchen-Ready Trigger"]
    C --> E{"Zone Radius Check"}
    D --> E
    E -- "Dense Short-Radius (Dokki/Zamalek <= 4km)" --> F["Bicycle / E-Scooter Allowed"]
    E -- "Sprawling Zone (New Cairo / 6th Oct)" --> G["Motorcycle Dispatch Only"]
    F --> H["Target >= 80% SLA Adherence & Lower Delay Cancellations"]
    G --> H
```

---

## 2. SphinxRetail Enterprise — Reporting & Fulfillment AS-IS vs. TO-BE

### AS-IS Data & Discount Governance Process

```mermaid
flowchart TD
    A["Raw SQL Server Tables (Dirty Channel/Status Casing, NULL Discounts)"] --> B["Manual / Unstandardized Reporting"]
    C["Express Stores Apply Uncapped 15-20% Discounts"] --> D["Margin Erosion ($3.58M Theoretical Gap)"]
    E["Upper Egypt Online Orders Shipped from Cairo Hub (4-7 Days)"] --> F["High Return Rate (10.6%-11.0%)"]
```

### TO-BE Governed BI & Operational Process

```mermaid
flowchart TD
    A["SQL Server View (vw_CleanSales) + FK Constraints"] --> B["Power BI Galaxy Schema (Actuals + Targets + RLS)"]
    B --> C["CFO Discount Cap Policy (Express Stores Capped at 10%)"]
    B --> D["Regional Hub Fulfillment Optimization for Upper Egypt"]
    B --> E["Regional Managers View Isolated Data via RLS"]
```
