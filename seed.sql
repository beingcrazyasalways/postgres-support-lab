INSERT INTO sla_policies VALUES ('P1', 15, 4), ('P2', 60, 24), ('P3', 240, 72);
INSERT INTO customers (name, plan) VALUES ('Acme Retail','Pro'), ('Northwind Cafe','Starter'), ('Globex Logistics','Enterprise');
INSERT INTO tickets (customer_id, subject, category, priority, status, csat, resolved_at) VALUES
(1,'Login failing after password reset','Account Access','P2','Resolved',5, now() - interval '2 hours'),
(2,'Invoice total mismatch','Billing','P3','Resolved',4, now() - interval '1 day'),
(3,'API timeouts on checkout','API Integration','P1','Resolved',5, now() - interval '3 hours'),
(1,'Slow dashboard load','Performance','P2','Open',NULL,NULL);
