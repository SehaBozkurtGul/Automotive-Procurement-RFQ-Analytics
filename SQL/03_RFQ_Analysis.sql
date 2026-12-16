/*
Project: Automotive Procurement & RFQ Analytics
Purpose: RFQ activity, supplier response and quotation analysis.
*/

-- 1. RFQ volume by status and type
SELECT
    rfq_status,
    rfq_type,
    COUNT(*) AS rfq_count
FROM auto.rfq_header
GROUP BY rfq_status, rfq_type
ORDER BY rfq_status, rfq_type;

-- 2. Supplier response status by RFQ
SELECT
    sq.rfq_id,
    sq.response_status,
    COUNT(*) AS supplier_count
FROM auto.supplier_quotes sq
GROUP BY sq.rfq_id, sq.response_status
ORDER BY sq.rfq_id, sq.response_status;

-- 3. Quotation response summary by supplier
SELECT
    s.supplier_id,
    s.supplier_name,
    COUNT(sq.quote_id) AS quote_count,
    SUM(CASE WHEN sq.response_status = 'Submitted' THEN 1 ELSE 0 END) AS submitted_count
FROM auto.suppliers s
LEFT JOIN auto.supplier_quotes sq ON sq.supplier_id = s.supplier_id
GROUP BY s.supplier_id, s.supplier_name
ORDER BY quote_count DESC, s.supplier_name;

-- 4. Quoted prices by RFQ item.
-- Keep currency in the output; do not compare different currencies directly.
SELECT
    ri.rfq_id,
    ri.rfq_item_id,
    ri.material_id,
    qi.quote_id,
    sq.supplier_id,
    s.supplier_name,
    qi.unit_price,
    qi.price_currency,
    qi.lead_time_days,
    qi.technical_compliance,
    qi.incoterm,
    qi.payment_term_days
FROM auto.rfq_items ri
INNER JOIN auto.quote_items qi ON qi.rfq_item_id = ri.rfq_item_id
INNER JOIN auto.supplier_quotes sq ON sq.quote_id = qi.quote_id
INNER JOIN auto.suppliers s ON s.supplier_id = sq.supplier_id
ORDER BY ri.rfq_id, ri.rfq_item_id, qi.price_currency, qi.unit_price;

-- 5. RFQ item counts
SELECT
    rfq_id,
    COUNT(*) AS rfq_item_count,
    COUNT(DISTINCT material_id) AS distinct_material_count
FROM auto.rfq_items
GROUP BY rfq_id
ORDER BY rfq_id;
