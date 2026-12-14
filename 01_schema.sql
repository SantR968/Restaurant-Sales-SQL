CREATE TABLE menu_items (
    item_id INT PRIMARY KEY,
    item_name VARCHAR(80) NOT NULL UNIQUE,
    current_cents INT NOT NULL CHECK (current_cents > 0)
);

CREATE TABLE tickets (
    ticket_id INT PRIMARY KEY,
    business_day DATE NOT NULL,
    shift_name VARCHAR(12) NOT NULL
    CHECK (shift_name IN ('morning','evening'))
);

CREATE INDEX by_day_shift
ON tickets(business_day, shift_name);

CREATE TABLE ticket_lines (
    ticket_id INT NOT NULL,
    line_number INT NOT NULL,
    item_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_cents INT NOT NULL CHECK (unit_cents > 0),
    PRIMARY KEY (ticket_id, line_number),
    FOREIGN KEY (ticket_id) REFERENCES tickets(ticket_id),
    FOREIGN KEY (item_id) REFERENCES menu_items(item_id)
);

CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    ticket_id INT NOT NULL,
    method VARCHAR(8) NOT NULL
    CHECK (method IN ('cash','card')),
    sale_cents INT NOT NULL CHECK (sale_cents > 0),
    tip_cents INT NOT NULL DEFAULT 0 CHECK (tip_cents >= 0),
    FOREIGN KEY (ticket_id) REFERENCES tickets(ticket_id)
);

CREATE VIEW ticket_summary AS
SELECT
    t.ticket_id,
    t.business_day,
    t.shift_name,
    COALESCE(l.total,0) AS billed,
    COALESCE(p.paid,0) AS collected,
    COALESCE(p.tips,0) AS tips,
    COALESCE(l.total,0)-COALESCE(p.paid,0) AS balance
FROM tickets t
LEFT JOIN (
    SELECT ticket_id, SUM(quantity*unit_cents) AS total
    FROM ticket_lines GROUP BY ticket_id
) l ON l.ticket_id=t.ticket_id
LEFT JOIN (
    SELECT ticket_id, SUM(sale_cents) AS paid,
    SUM(tip_cents) AS tips
    FROM payments GROUP BY ticket_id
) p ON p.ticket_id=t.ticket_id;
