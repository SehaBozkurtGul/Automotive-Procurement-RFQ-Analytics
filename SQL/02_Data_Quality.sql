/*
Project: Automotive Procurement & RFQ Analytics
Purpose: Basic data-quality checks.
*/

-- 1. Duplicate purchase order IDs
SELECT po_id, COUNT(*) AS record_count
FROM auto.purchase_orders
GROUP BY po_id
HAVING COUNT(*) > 1;

-- 2. Duplicate purchase order item IDs
SELECT po_item_id, COUNT(*) AS record_count
FROM auto.purchase_order_items
GROUP BY po_item_id
HAVING COUNT(*) > 1;

-- 3. Check whether line totals equal quantity multiplied by unit price.
-- Note: line_total_try is checked arithmetically only. The schema does not
-- establish that EUR purchase orders have been converted into TRY.
SELECT
    po_item_id,
    ordered_quantity,
    unit_price,
    line_total_try,
    CAST(ordered_quantity * unit_price AS DECIMAL(18,2)) AS recalculated_total
FROM auto.purchase_order_items
WHERE line_total_try <> CAST(ordered_quantity * unit_price AS DECIMAL(18,2));

-- 4. Purchase orders without a matching item
SELECT po.po_id
FROM auto.purchase_orders po
LEFT JOIN auto.purchase_order_items poi ON poi.po_id = po.po_id
WHERE poi.po_id IS NULL;

-- 5. Orphan supplier references
SELECT po.supplier_id
FROM auto.purchase_orders po
LEFT JOIN auto.suppliers s ON s.supplier_id = po.supplier_id
WHERE s.supplier_id IS NULL;

-- 6. Delivery-date validation
SELECT
    po_item_id,
    promised_delivery_date,
    actual_delivery_date
FROM auto.purchase_order_items
WHERE actual_delivery_date IS NOT NULL
  AND actual_delivery_date < promised_delivery_date
  AND DATEDIFF(DAY, actual_delivery_date, promised_delivery_date) > 365;
