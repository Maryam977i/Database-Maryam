--1
SELECT  t.ticket_number,  tm.team_name
FROM TICKET t INNER JOIN TEAM tm
    ON t.team_id = tm.team_id
ORDER BY t.ticket_id;

--2
SELECT t.ticket_number, tm.team_name, d.department_name
FROM TICKET t

INNER JOIN team tm
    ON t.team_id = tm.team_id
INNER JOIN department d
    ON tm.department_id = d.department_id
ORDER BY t.ticket_id;

--3
SELECT tm.team_name, t.ticket_number 
FROM team tm 
LEFT JOIN ticket t
ON tm.team_id = t.team_id
ORDER BY tm.team_id, t.ticket_id;

--4
SELECT tm.team_name, t.ticket_number 
FROM team tm 
LEFT JOIN ticket t
ON tm.team_id = t.team_id
WHERE  t.ticket_id IS NULL
ORDER BY tm.team_id;

--5
SELECT u.email AS technician_email,
ta.ticket_id
FROM ticket_assignment ta 
RIGHT JOIN user1 u
ON ta.ticket_id= u.user_id
ORDER BY u.user_id;

--6
SELECT tm.team_id, tm.team_name,
t.ticket_number
FROM team tm
FULL OUTER JOIN ticket t
ON tm.team_id = tm.team_id
ORDER BY tm.team_id, t.ticket_id;

--7
SELECT  tm.team_name, r.role_name 
FROM team tm
CROSS JOIN role r 
ORDER BY tm.team_id, r.role_id;

--8
SELECT
    u1.email AS first_user_email,
    u2.email AS second_user_email,
    u1.role_id
FROM user1 u1
INNER JOIN user1 u2
ON u1.role_id = u2.role_id
AND u1.user_id < u2.user_id
ORDER BY u1.role_id, u1.user_id;

--9
SELECT
    tm.team_name,
    u.email AS member_email,
    tmem.team_role
FROM TEAM_MEMBER tmem
INNER JOIN TEAM tm
ON tmem.team_id = tm.team_id
INNER JOIN USER1 u
ON tmem.user_id = u.user_id
ORDER BY tm.team_id, u.user_id;

--10 
SELECT
    t.ticket_number,
    tm.team_name,
    u.email AS technician_email,
    ta.responsibility
FROM ticket t
INNER JOIN team tm
ON t.team_id = tm.team_id
INNER JOIN ticket_assignment ta
ON t.ticket_id = ta.ticket_id
INNER JOIN user1 u
ON ta.technician_id = u.user_id
ORDER BY t.ticket_id, u.user_id;

--11
SELECT t.ticket_number, a.asset_tag,
    s.breached
FROM ticket t
LEFT JOIN ASSET a
ON t.asset_id = a.asset_id
LEFT JOIN ticket_sla s
ON t.ticket_id = s.ticket_id
ORDER BY t.ticket_id;

--12
SELECT t.ticket_number, c.comment_id,
    c.content,
    u.email AS author_email
FROM TICKET t
LEFT JOIN TICKET_COMMENT c
ON t.ticket_id = c.ticket_id
AND c.is_internal = 1
LEFT JOIN USER1 u
ON c.user_id = u.user_id
ORDER BY t.ticket_id, c.comment_id;
