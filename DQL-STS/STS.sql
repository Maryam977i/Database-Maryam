--1
SELECT * FROM ticket;

--2
SELECT  company_name AS company_name
FROM customer_profile ORDER BY company_name ASC;

--3
SELECT * FROM ticket
WHERE status = 'Open';

--4
SELECT * FROM ticket
WHERE channel = 'Email' OR channel = 'Chat';

--5
SELECT *FROM ticket_category
WHERE parent_category_id IS NULL;

--6
SELECT * FROM ticket_comment
WHERE ticket_id = 2 ORDER BY created_at ASC;

--7
SELECT * FROM ticket_comment
WHERE is_internal = 1;

--8
SELECT * FROM ticket_category
WHERE category_name LIKE 'L%';

--9 
SELECT * FROM customer_profile
WHERE company_name LIKE '%e%';

--10
SELECT * FROM ticket_attachment
WHERE file_name LIKE '%.png';

--11
SELECT TOP 2 * FROM ticket
ORDER BY ticket_number DESC;

--12

SELECT TOP 3
    user_id, first_name,
    last_name
FROM user2 ORDER BY first_name ASC, last_name ASC;



