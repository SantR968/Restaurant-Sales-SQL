-- Daily sales by shift
SELECT business_day, shift_name,
COUNT(*) AS ticket_count,
SUM(billed) AS billed_cents,
SUM(collected) AS collected_cents,
SUM(tips) AS tips_cents,
SUM(balance) AS balance_cents
FROM ticket_summary
GROUP BY business_day, shift_name
ORDER BY business_day, shift_name;

-- Outstanding balances
SELECT ticket_id, balance
FROM ticket_summary
WHERE balance <> 0
ORDER BY ticket_id;

-- Payment reconciliation
SELECT t.business_day, p.method,
SUM(p.sale_cents) AS sales,
SUM(p.tip_cents) AS tips,
SUM(p.sale_cents+p.tip_cents) AS received
FROM payments p
JOIN tickets t ON t.ticket_id=p.ticket_id
GROUP BY t.business_day,p.method
ORDER BY t.business_day,p.method;

-- Best-selling products
SELECT m.item_name,
SUM(l.quantity) AS units,
SUM(l.quantity*l.unit_cents) AS revenue
FROM ticket_lines l
JOIN menu_items m ON m.item_id=l.item_id
GROUP BY m.item_id,m.item_name
ORDER BY revenue DESC,m.item_id;
