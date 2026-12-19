-- SLA breaches: tickets resolved after policy window
SELECT t.id, t.subject, t.priority, t.created_at, t.resolved_at,
  EXTRACT(EPOCH FROM (t.resolved_at - t.created_at))/3600 AS hours_taken, p.resolution_hours
FROM tickets t JOIN sla_policies p ON p.priority = t.priority
WHERE t.resolved_at IS NOT NULL AND EXTRACT(EPOCH FROM (t.resolved_at - t.created_at))/3600 > p.resolution_hours;
-- CSAT by category
SELECT category, AVG(csat) AS avg_csat, COUNT(*) AS tickets FROM tickets WHERE csat IS NOT NULL GROUP BY category ORDER BY avg_csat DESC;
-- Top issue categories this month
SELECT category, COUNT(*) AS volume FROM tickets WHERE created_at >= date_trunc('month', now()) GROUP BY category ORDER BY volume DESC LIMIT 5;
