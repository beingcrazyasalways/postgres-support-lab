CREATE TABLE customers (id SERIAL PRIMARY KEY, name TEXT, plan TEXT, created_at TIMESTAMPTZ DEFAULT now());
CREATE TABLE sla_policies (priority TEXT PRIMARY KEY, first_response_minutes INT, resolution_hours INT);
CREATE TABLE tickets (id SERIAL PRIMARY KEY, customer_id INT REFERENCES customers(id), subject TEXT, category TEXT, priority TEXT REFERENCES sla_policies(priority), status TEXT, csat INT, created_at TIMESTAMPTZ DEFAULT now(), resolved_at TIMESTAMPTZ);
CREATE TABLE ticket_events (id SERIAL PRIMARY KEY, ticket_id INT REFERENCES tickets(id), event_type TEXT, note TEXT, created_at TIMESTAMPTZ DEFAULT now());
