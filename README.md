# Automotive Procurement & RFQ Analytics

An automotive procurement analytics portfolio project focused on RFQ management, supplier quotation analysis, purchase order activity, supplier evaluation, and delivery performance.

## Project Scope

The project uses a synthetic automotive procurement dataset in SQL Server. It covers:

- Purchase requisitions and requisition items
- Request for Quotation (RFQ) headers and items
- Supplier quotations and quoted item details
- Purchase orders and purchase order items
- Supplier master data and supplier evaluations
- Material master data and vehicle models

## Tools

- Microsoft SQL Server
- SQL
- Power BI (dashboard development)

## Repository Structure

```text
.
├── SQL/
│   ├── 01_Data_Overview.sql
│   ├── 02_Data_Quality.sql
│   ├── 03_RFQ_Analysis.sql
│   ├── 04_Purchase_Order_Analysis.sql
│   ├── 05_Supplier_Performance.sql
│   └── 06_Supplier_Evaluation.sql
├── PowerBI/
└── README.md
```

## Important Data Notes

- The dataset is synthetic and does not represent the actual performance of a real company or supplier.
- `purchase_order_items.actual_delivery_date` was generated for analytical practice. Delivery KPIs such as On-Time Delivery (OTD) and average delay are therefore based on simulated delivery dates.
- The field `line_total_try` is checked arithmetically against quantity multiplied by unit price. Its name alone does not prove that non-TRY purchase orders have been converted into TRY. Currency comparisons and totals should be handled carefully.
- Supplier performance should be interpreted alongside the number of purchase order items. Suppliers with very small sample sizes may have unstable OTD percentages.

## SQL Analysis

The SQL folder contains scripts for:
1. Data overview
2. Data quality checks
3. RFQ and quotation analysis
4. Purchase order analysis
5. Supplier delivery performance
6. Supplier evaluation

## Power BI

Dashboard pages and screenshots will be added after the Power BI model and visuals are completed.
