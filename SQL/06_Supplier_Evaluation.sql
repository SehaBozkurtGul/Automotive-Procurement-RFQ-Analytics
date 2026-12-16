/*
Project: Automotive Procurement & RFQ Analytics
Purpose: Supplier scorecard and evaluation review.
*/

-- 1. Supplier evaluation score distribution
SELECT
    overall_status,
    COUNT(*) AS evaluation_count,
    CAST(AVG(quality_score) AS DECIMAL(5,2)) AS avg_quality_score,
    CAST(AVG(delivery_score) AS DECIMAL(5,2)) AS avg_delivery_score,
    CAST(AVG(commercial_score) AS DECIMAL(5,2)) AS avg_commercial_score
FROM auto.supplier_evaluation
GROUP BY overall_status
ORDER BY evaluation_count DESC;

-- 2. Supplier evaluation details
SELECT
    se.supplier_id,
    s.supplier_name,
    se.evaluation_date,
    se.quality_score,
    se.delivery_score,
    se.commercial_score,
    se.overall_status
FROM auto.supplier_evaluation se
LEFT JOIN auto.suppliers s ON s.supplier_id = se.supplier_id
ORDER BY se.evaluation_date DESC, se.supplier_id;

-- 3. Compare evaluation scorecard with simulated delivery performance.
-- Interpret carefully: actual_delivery_date is simulated and evaluation
-- scores may be generated independently.
WITH DeliveryPerformance AS (
    SELECT
        po.supplier_id,
        COUNT(*) AS total_po_items,
        SUM(CASE WHEN poi.actual_delivery_date IS NOT NULL
                  AND poi.actual_delivery_date <= poi.promised_delivery_date THEN 1 ELSE 0 END) AS on_time_items,
        CAST(
            100.0 * SUM(CASE WHEN poi.actual_delivery_date IS NOT NULL
                              AND poi.actual_delivery_date <= poi.promised_delivery_date THEN 1 ELSE 0 END)
            / NULLIF(SUM(CASE WHEN poi.actual_delivery_date IS NOT NULL THEN 1 ELSE 0 END), 0)
            AS DECIMAL(5,2)
        ) AS otd_percentage
    FROM auto.purchase_orders po
    INNER JOIN auto.purchase_order_items poi ON poi.po_id = po.po_id
    GROUP BY po.supplier_id
)
SELECT
    se.supplier_id,
    s.supplier_name,
    dp.total_po_items,
    dp.otd_percentage,
    se.quality_score,
    se.delivery_score,
    se.commercial_score,
    se.overall_status,
    se.evaluation_date
FROM auto.supplier_evaluation se
INNER JOIN DeliveryPerformance dp ON dp.supplier_id = se.supplier_id
LEFT JOIN auto.suppliers s ON s.supplier_id = se.supplier_id
ORDER BY dp.otd_percentage ASC, dp.total_po_items DESC;
