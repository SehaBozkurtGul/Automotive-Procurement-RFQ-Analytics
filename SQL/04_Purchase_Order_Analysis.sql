/*
Project: Automotive Procurement & RFQ Analytics
Purpose: Purchase order and spend profile.
*/

-- 1. PO volume by month, status and currency
SELECT
    YEAR(po_date) AS po_year,
    MONTH(po_date) AS po_month,
    po_status,
    po_currency,
    COUNT(*) AS po_count
FROM auto.purchase_orders
GROUP BY YEAR(po_date), MONTH(po_date), po_status, po_currency
ORDER BY po_year, po_month, po_status, po_currency;

-- 2. PO counts and line values by supplier and currency.
-- Values are kept grouped by currency to avoid invalid cross-currency totals.
SELECT
    po.supplier_id,
    s.supplier_name,
    po.po_currency,
    COUNT(DISTINCT po.po_id) AS po_count,
    SUM(poi.line_total_try) AS sum_of_line_total_field
FROM auto.purchase_orders po
INNER JOIN auto.purchase_order_items poi ON poi.po_id = po.po_id
LEFT JOIN auto.suppliers s ON s.supplier_id = po.supplier_id
GROUP BY po.supplier_id, s.supplier_name, po.po_currency
ORDER BY po.po_currency, sum_of_line_total_field DESC;

-- 3. PO volume by material category
SELECT
    m.material_category,
    m.commodity_group,
    COUNT(DISTINCT po.po_id) AS po_count,
    SUM(poi.ordered_quantity) AS total_ordered_quantity
FROM auto.purchase_order_items poi
INNER JOIN auto.purchase_orders po ON po.po_id = poi.po_id
INNER JOIN auto.material_master m ON m.material_id = poi.material_id
GROUP BY m.material_category, m.commodity_group
ORDER BY po_count DESC;

-- 4. PO volume by vehicle model
SELECT
    vm.vehicle_model_id,
    vm.vehicle_model_name,
    vm.vehicle_segment,
    COUNT(DISTINCT pr.pr_id) AS requisition_count
FROM auto.vehicle_models vm
LEFT JOIN auto.purchase_requisitions pr
    ON pr.vehicle_model_id = vm.vehicle_model_id
GROUP BY vm.vehicle_model_id, vm.vehicle_model_name, vm.vehicle_segment
ORDER BY requisition_count DESC;
