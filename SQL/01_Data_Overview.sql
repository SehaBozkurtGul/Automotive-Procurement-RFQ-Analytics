/*
Project: Automotive Procurement & RFQ Analytics
Purpose: Initial data overview.
Schema: auto
*/

-- 1. Row counts for all project tables
SELECT 'material_master' AS table_name, COUNT(*) AS row_count FROM auto.material_master
UNION ALL SELECT 'purchase_order_items', COUNT(*) FROM auto.purchase_order_items
UNION ALL SELECT 'purchase_orders', COUNT(*) FROM auto.purchase_orders
UNION ALL SELECT 'purchase_requisition_items', COUNT(*) FROM auto.purchase_requisition_items
UNION ALL SELECT 'purchase_requisitions', COUNT(*) FROM auto.purchase_requisitions
UNION ALL SELECT 'quote_items', COUNT(*) FROM auto.quote_items
UNION ALL SELECT 'rfq_header', COUNT(*) FROM auto.rfq_header
UNION ALL SELECT 'rfq_items', COUNT(*) FROM auto.rfq_items
UNION ALL SELECT 'supplier_evaluation', COUNT(*) FROM auto.supplier_evaluation
UNION ALL SELECT 'supplier_quotes', COUNT(*) FROM auto.supplier_quotes
UNION ALL SELECT 'suppliers', COUNT(*) FROM auto.suppliers
UNION ALL SELECT 'vehicle_models', COUNT(*) FROM auto.vehicle_models
ORDER BY table_name;

-- 2. Purchase order volume by status and currency
SELECT
    po_status,
    po_currency,
    COUNT(*) AS po_count
FROM auto.purchase_orders
GROUP BY po_status, po_currency
ORDER BY po_status, po_currency;

-- 3. Supplier master overview
SELECT
    supplier_status,
    supplier_tier,
    COUNT(*) AS supplier_count
FROM auto.suppliers
GROUP BY supplier_status, supplier_tier
ORDER BY supplier_status, supplier_tier;
