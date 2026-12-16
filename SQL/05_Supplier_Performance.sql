/*
Project: Automotive Procurement & RFQ Analytics
Purpose: Supplier delivery performance.

IMPORTANT DATA NOTE:
purchase_order_items.actual_delivery_date was generated for this project.
Delivery KPIs calculated from this field are based on simulated dates,
not verified real-world delivery records.
*/

-- 1. Overall delivery performance
SELECT
    COUNT(*) AS total_po_items,
    SUM(CASE WHEN actual_delivery_date IS NOT NULL
              AND actual_delivery_date <= promised_delivery_date THEN 1 ELSE 0 END) AS on_time_items,
    SUM(CASE WHEN actual_delivery_date > promised_delivery_date THEN 1 ELSE 0 END) AS late_items,
    CAST(
        100.0 * SUM(CASE WHEN actual_delivery_date IS NOT NULL
                          AND actual_delivery_date <= promised_delivery_date THEN 1 ELSE 0 END)
        / NULLIF(SUM(CASE WHEN actual_delivery_date IS NOT NULL THEN 1 ELSE 0 END), 0)
        AS DECIMAL(5,2)
    ) AS otd_percentage,
    CAST(AVG(CASE WHEN actual_delivery_date > promised_delivery_date
                  THEN 1.0 * DATEDIFF(DAY, promised_delivery_date, actual_delivery_date)
             END) AS DECIMAL(10,2)) AS avg_delay_days_late_only
FROM auto.purchase_order_items;

-- 2. Supplier-level delivery performance
SELECT
    po.supplier_id,
    s.supplier_name,
    COUNT(*) AS total_po_items,
    SUM(CASE WHEN poi.actual_delivery_date IS NOT NULL
              AND poi.actual_delivery_date <= poi.promised_delivery_date THEN 1 ELSE 0 END) AS on_time_items,
    SUM(CASE WHEN poi.actual_delivery_date > poi.promised_delivery_date THEN 1 ELSE 0 END) AS late_items,
    CAST(
        100.0 * SUM(CASE WHEN poi.actual_delivery_date IS NOT NULL
                          AND poi.actual_delivery_date <= poi.promised_delivery_date THEN 1 ELSE 0 END)
        / NULLIF(SUM(CASE WHEN poi.actual_delivery_date IS NOT NULL THEN 1 ELSE 0 END), 0)
        AS DECIMAL(5,2)
    ) AS otd_percentage,
    CAST(AVG(CASE WHEN poi.actual_delivery_date > poi.promised_delivery_date
                  THEN 1.0 * DATEDIFF(DAY, poi.promised_delivery_date, poi.actual_delivery_date)
             END) AS DECIMAL(10,2)) AS avg_delay_days_late_only
FROM auto.purchase_orders po
INNER JOIN auto.purchase_order_items poi ON poi.po_id = po.po_id
LEFT JOIN auto.suppliers s ON s.supplier_id = po.supplier_id
GROUP BY po.supplier_id, s.supplier_name
ORDER BY otd_percentage ASC, total_po_items DESC;

-- 3. Supplier performance with a minimum sample size of 3 PO items
SELECT
    po.supplier_id,
    s.supplier_name,
    COUNT(*) AS total_po_items,
    CAST(
        100.0 * SUM(CASE WHEN poi.actual_delivery_date IS NOT NULL
                          AND poi.actual_delivery_date <= poi.promised_delivery_date THEN 1 ELSE 0 END)
        / NULLIF(SUM(CASE WHEN poi.actual_delivery_date IS NOT NULL THEN 1 ELSE 0 END), 0)
        AS DECIMAL(5,2)
    ) AS otd_percentage,
    CAST(AVG(CASE WHEN poi.actual_delivery_date > poi.promised_delivery_date
                  THEN 1.0 * DATEDIFF(DAY, poi.promised_delivery_date, poi.actual_delivery_date)
             END) AS DECIMAL(10,2)) AS avg_delay_days_late_only
FROM auto.purchase_orders po
INNER JOIN auto.purchase_order_items poi ON poi.po_id = po.po_id
LEFT JOIN auto.suppliers s ON s.supplier_id = po.supplier_id
GROUP BY po.supplier_id, s.supplier_name
HAVING COUNT(*) >= 3
ORDER BY otd_percentage ASC, total_po_items DESC;
