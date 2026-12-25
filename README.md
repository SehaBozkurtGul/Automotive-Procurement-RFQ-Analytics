# Automotive Procurement & RFQ Analytics

An automotive procurement analytics portfolio project focused on RFQ management, supplier quotation analysis, purchase order activity, supplier evaluation, and delivery performance.

## Project Overview

This project demonstrates an end-to-end procurement analytics workflow using a **synthetic automotive procurement dataset**. SQL Server is used for data exploration, data quality checks, and procurement analysis. Power BI is used to build a three-page interactive report.

> **Data disclaimer:** All records and supplier performance figures are simulated. They do not represent a real company, real suppliers, or actual commercial performance.

## Project Scope

The analysis covers:
- Purchase requisitions and requisition items
- Request for Quotation (RFQ) headers and items
- Supplier quotations and quoted item details
- Purchase orders and purchase order items
- Supplier master data and supplier evaluations
- Material master data and vehicle models
- Supplier delivery performance using simulated actual delivery dates

## Tools

- Microsoft SQL Server 2025 Express
- SQL
- Microsoft Power BI
- DAX
- GitHub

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
│   └── README.md
├── Project_Report.md
└── README.md
```

## SQL Analysis

The SQL folder contains scripts for:
1. Data overview and high-level summaries
2. Data quality checks, including duplicate and relationship checks
3. RFQ and supplier quotation analysis
4. Purchase order and requisition analysis
5. Supplier delivery performance
6. Supplier evaluation scores

## Power BI Report

The report contains three pages:

### 1. RFQ Overview
- Total RFQs, submitted quote responses, no-bid responses, and late responses
- RFQ status distribution
- Supplier response overview
- Monthly RFQ volume
- Purchase requisitions by vehicle model

### 2. Supplier Performance
- Total suppliers, average on-time delivery (OTD), average delay among late deliveries, and evaluated suppliers
- Top 10 suppliers by OTD
- Supplier quality, delivery, and commercial evaluation scores
- Top 10 suppliers by average late-delivery duration

### 3. Procurement Analysis
- Total purchase orders, purchase requisition items, and RFQ items
- Purchase orders by currency
- Purchase requisitions by vehicle model
- RFQ items by applicable vehicle model

## Selected Dataset Figures

| Metric | Value |
|---|---:|
| RFQs | 356 |
| Supplier records | 550 |
| Purchase orders | 547 |
| Purchase requisition items | 4,370 |
| RFQ items | 900 |
| Submitted supplier responses | 3,050 |
| No-bid responses | 351 |
| Late responses | 213 |
| Average OTD (simulated) | 71.1% |
| Average delay among late deliveries (simulated) | 4.51 days |

Purchase orders are recorded in TRY and EUR (375 TRY and 172 EUR records respectively). They are analyzed separately; no combined spend figure is presented because the project does not define a currency-conversion basis.

## Important Data Notes

- The dataset is synthetic and does not represent the actual performance of a real company or supplier.
- `purchase_order_items.actual_delivery_date` was generated for analytical practice. Delivery KPIs such as OTD and average delay are based on simulated delivery dates.
- The field `line_total_try` is checked arithmetically against quantity multiplied by unit price. Its name alone does not prove that non-TRY purchase orders have been converted into TRY.
- Supplier performance should be interpreted alongside the number of purchase order items. Suppliers with very small sample sizes may have unstable OTD percentages.
- The purchase requisition item count and RFQ item count represent different process stages and should not be interpreted as a one-to-one conversion without further business rules.

## Detailed Project Report

See [Project_Report.md](Project_Report.md) for the dataset structure, SQL analysis details, Power BI page descriptions, selected findings, and data limitations.
