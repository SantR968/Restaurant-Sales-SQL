START TRANSACTION;

INSERT INTO menu_items VALUES
(1,'Coffee',4500),
(2,'Chilaquiles',12000),
(3,'Soup',7000);

INSERT INTO tickets VALUES
(101,'2026-12-01','morning'),
(102,'2026-12-01','morning'),
(103,'2026-12-01','evening'),
(104,'2026-12-02','morning');

INSERT INTO ticket_lines VALUES
(101,1,1,2,4000),
(101,2,2,1,12000),
(102,1,2,2,12000),
(103,1,3,2,7000),
(104,1,1,1,4500);

INSERT INTO payments VALUES
(1,101,'cash',8000,0),
(2,101,'card',12000,2000),
(3,102,'card',24000,2400),
(4,103,'cash',10000,0);

COMMIT;
