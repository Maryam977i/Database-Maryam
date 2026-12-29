

-- 1
SELECT *FROM ticket;


-- 2
SELECT
    ticket_number AS ticket_no
FROM ticket ORDER BY ticket_number ASC;


-- 3
SELECT * FROM ticket
WHERE status = 'Open';


--4
SELECT * FROM ticket
WHERE status = 'Open' AND (priority = 'High' OR priority = 'Critical');


--5
SELECT * FROM ticket
WHERE asset_id IS NULL;


-- 6
SELECT * FROM ticket
WHERE ticket_number LIKE 'INC%';


--7
SELECT *FROM asset
WHERE asset_tag LIKE '%02';


--8
SELECT * FROM user1
WHERE first_name LIKE '%a%' OR last_name LIKE '%a%';


--9
SELECT * FROM asset
WHERE status = 'Active' AND assigned_to IS NULL;


-- 10
SELECT
    sla_id,
    target_response_min,
    target_resolution_min
FROM ticket_sla WHERE breached = 1;


--11
SELECT TOP 2 * FROM ticket
ORDER BY ticket_id DESC;


--12
SELECT TOP 1
    sla_id,
    target_response_min,
    target_resolution_min
FROM ticket_sla WHERE target_response_min IS NOT NULL
ORDER BY target_response_min ASC;