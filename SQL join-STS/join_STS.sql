--1
SELECT t.ticket_number, c.category_name
FROM ticket t
INNER JOIN  ticket_category c
ON t.category_id = c.category_id
ORDER BY t.ticket_number;

--2
SELECT t.ticket_number,
    u.email AS agent_email,
    ta.responsibility
FROM ticket t
INNER JOIN ticket_assignment ta
ON t.ticket_id = ta.ticket_id
INNER JOIN user2 u
ON ta.agent_id = u.user_id
ORDER BY t.ticket_number, u.email;

--3
SELECT c.category_id,c.category_name,
t.ticket_number
FROM ticket_category c
LEFT JOIN ticket t
ON c.category_id = t.category_id
ORDER BY c.category_id;

--4
SELECT c.category_id,c.category_name
FROM ticket_category c
LEFT JOIN ticket t
ON c.category_id = t.category_id
WHERE t.ticket_id IS NULL
ORDER BY c.category_id;

--5
SELECT tg.tag_id, tg.tag_name,tt.ticket_id
FROM ticket_tag tt
RIGHT JOIN tag tg
ON tt.tag_id = tg.tag_id 
ORDER BY tg.tag_id;

--6
SELECT c.category_id, c.category_name,
t.ticket_id, t.ticket_number
FROM ticket_category c
FULL OUTER JOIN ticket t
ON c.category_id = t.category_id
ORDER BY c.category_id, t.ticket_id;

--7
SELECT tg.tag_name,r.role_name
FROM tag tg 
CROSS JOIN role r
ORDER BY tg.tag_name, r.role_name;

--8
SELECT 
child.category_name AS child_category,
parent.category_name AS parent_category
FROM ticket_category child 
INNER JOIN ticket_category parent
ON child.parent_category_id = parent.category_id
ORDER BY parent.category_name, child.category_name;

--9
SELECT t.ticket_number, tg.tag_name
FROM ticket t
INNER JOIN ticket_tag tt
ON t.ticket_id = tt.ticket_id
INNER JOIN tag tg 
ON tt.tag_id = tg.tag_id
ORDER BY t.ticket_number, tg.tag_name;

--10
SELECT t.ticket_number,
    u.email AS customer_email,
    cp.company_name,
    c.category_name
FROM ticket t
INNER JOIN user2 u
ON t.requester_id = u.user_id
INNER JOIN customer_profile cp
ON u.user_id = cp.user_id
INNER JOIN ticket_category c
ON t.category_id = c.category_id
ORDER BY t.ticket_number;

--11
SELECT t.ticket_number,
u.email AS author_email,
m.message_body, a.file_name
FROM ticket_message m
INNER JOIN ticket t
ON m.ticket_id = t.ticket_id
INNER JOIN user2 u
ON m.author_id = u.user_id
LEFT JOIN ticket_attachment a
ON m.message_id = a.message_id
ORDER BY t.ticket_number, m.message_id;

--12
SELECT t.ticket_number,
m.message_id,
m.message_body,
m.is_internal
FROM ticket t
LEFT JOIN ticket_message m
ON t.ticket_id = m.ticket_id
AND m.is_internal = 0
ORDER BY t.ticket_number, m.message_id;