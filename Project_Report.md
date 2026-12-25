# Automotive Procurement & RFQ Analytics

## Project Overview

This project demonstrates an end-to-end procurement analytics workflow using a simulated automotive procurement dataset. It focuses on RFQ activity, supplier responses, supplier evaluation, delivery performance, purchase requisitions, and purchase orders.

The project was built as a portfolio exercise to demonstrate practical SQL analysis and Power BI reporting skills in an automotive procurement context.

> **Data disclaimer:** All records and supplier performance figures in this project are simulated. They do not represent a real company, real suppliers, or actual commercial performance.

## Business Objectives

The analysis is designed to help answer the following questions:

- How many RFQs are being managed, and how does RFQ activity change over time?
- How do suppliers respond to RFQs?
- Which suppliers have stronger on-time delivery performance?
- How do supplier quality, delivery, and commercial evaluation scores compare?
- How many purchase requisition items progress into the RFQ process?
- How are purchase orders distributed across currencies and vehicle models?

## Tools and Technologies

- **SQL Server 2025 Express** – relational database and SQL analysis
- **Microsoft Power BI** – data model, DAX measures, and interactive reporting
- **SQL** – data quality checks, joins, aggregations, and procurement analysis
- **GitHub** – version control and project documentation

## Dataset Overview

The database is named `ProcurementCI` and uses the `auto` schema. It contains 12 related tables:

| Table | Purpose |
|---|---|
| `material_master` | Material descriptions, categories, vehicle applicability, and standard prices |
| `purchase_order_items` | Ordered quantities, promised dates, and simulated actual delivery dates |
| `purchase_orders` | Purchase order headers, suppliers, RFQ references, and currencies |
| `purchase_requisition_items` | Requested materials, quantities, and required delivery dates |
| `purchase_requisitions` | Purchase requisition headers, vehicle models, departments, and priorities |
| `quote_items` | Supplier quote line details, prices, lead times, and technical compliance |
| `rfq_header` | RFQ dates, deadlines, statuses, and types |
| `rfq_items` | Materials and quantities included in RFQs |
| `supplier_evaluation` | Supplier quality, delivery, and commercial scores |
| `supplier_quotes` | Supplier responses to RFQs and response statuses |
| `suppliers` | Supplier profiles, countries, categories, tiers, and historical attributes |
| `vehicle_models` | Vehicle model names, segments, and model years |

## SQL Analysis

The SQL scripts are organized by analysis topic:

1. **Data Overview** – table row counts and high-level procurement summaries.
2. **Data Quality** – duplicate checks, arithmetic validation, missing relationships, and delivery-date checks.
3. **RFQ Analysis** – RFQ status, supplier response activity, quote coverage, and quote comparisons.
4. **Purchase Order Analysis** – purchase order trends, currency distribution, supplier activity, material categories, and vehicle-model demand.
5. **Supplier Performance** – on-time delivery and delivery-delay analysis.
6. **Supplier Evaluation** – quality, delivery, and commercial score analysis.

## Power BI Report

The Power BI report contains three pages.

### 1. RFQ Overview

This page provides a high-level view of RFQ activity and supplier responses.

It includes:
- Total RFQs
- Submitted quote responses
- No-bid responses
- Late responses
- RFQ status distribution
- Supplier response overview
- Monthly RFQ volume
- Purchase requisitions by vehicle model

Key dataset figures:
- **356** RFQs
- **3,050** submitted responses
- **351** no-bid responses
- **213** late responses

### 2. Supplier Performance

This page focuses on supplier delivery performance and evaluation results.

It includes:
- Total suppliers
- Average on-time delivery rate
- Average delay among late deliveries
- Evaluated supplier count
- Top 10 suppliers by on-time delivery
- Supplier quality, delivery, and commercial evaluation scores
- Top 10 suppliers by average late-delivery duration

Key dataset figures:
- **550** suppliers
- **71.1%** average on-time delivery rate
- **4.51 days** average delay among late deliveries
- **550** evaluated suppliers

The delivery measures use simulated actual delivery dates. They are included to demonstrate the analytical approach and should not be interpreted as real supplier performance.

### 3. Procurement Analysis

This page summarizes purchasing activity and demand.

It includes:
- Total purchase orders
- Total purchase requisition items
- Total RFQ items
- Purchase orders by currency
- Purchase requisitions by vehicle model
- RFQ items by applicable vehicle model

Key dataset figures:
- **547** purchase orders
- **4,370** purchase requisition items
- **900** RFQ items
- Purchase orders by currency: **375 TRY** and **172 EUR**
- Purchase requisitions by vehicle model:
  - **VM001 UrbanVan:** 1,193
  - **VM002 RoadPro:** 1,177
  - **VM003 E-Motion:** 1,130

TRY and EUR purchase orders are shown separately. Their values are not combined into a single spend figure because no currency-conversion basis is defined in this project.

## Selected Findings

- The dataset contains 356 RFQs and 3,614 supplier response records across submitted, no-bid, and late response statuses.
- Submitted responses account for 3,050 records; 351 responses are marked as no-bid and 213 as late.
- The purchase requisition item table contains 4,370 records, while the RFQ item table contains 900. This shows that not every requisition item in the simulated dataset appears in the RFQ item table.
- Purchase orders are recorded in two currencies: TRY and EUR. Currency groups are therefore analyzed separately.
- The simulated delivery data produces an overall on-time delivery rate of 71.1%. For late deliveries, the average delay is 4.51 days.

## Important Data Limitations

- The dataset is synthetic and intended for demonstration and portfolio purposes.
- `actual_delivery_date` values in `purchase_order_items` are simulated. All delivery performance metrics are therefore illustrative.
- The `line_total_try` field should not be treated as a verified converted TRY amount for EUR-denominated purchase orders. No currency conversion logic is established in this project.
- The report is intended to demonstrate data preparation, SQL analysis, data modeling, DAX measures, and visualization—not to provide operational conclusions about a real automotive company.

## Repository Structure

```text
Automotive-Procurement-RFQ-Analytics/
│
├── SQL/
│   ├── 01_Data_Overview.sql
│   ├── 02_Data_Quality.sql
│   ├── 03_RFQ_Analysis.sql
│   ├── 04_Purchase_Order_Analysis.sql
│   ├── 05_Supplier_Performance.sql
│   └── 06_Supplier_Evaluation.sql
│
├── PowerBI/
│   └── [Power BI report file]
│
├── README.md
└── Project_Report.md
```

## Conclusion

This project brings together procurement data from requisitions, RFQs, supplier quotes, supplier evaluations, and purchase orders. SQL is used to inspect data quality and derive analysis-ready results, while Power BI presents the findings through three report pages.

The project demonstrates a practical approach to procurement reporting and supplier analysis, while clearly identifying the limitations of a simulated dataset.
