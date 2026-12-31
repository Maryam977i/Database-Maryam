--1
SELECT COUNT(*) FROM TICKET;

SELECT COUNT(*) AS ticket_count
FROM TICKET;

--2
SELECT COUNT(*) FROM TICKET 
WHERE status= 'Open';

--3
SELECT COUNT(DISTINCT requester_id)
FROM TICKET;

--4
SELECT COUNT(*), team_id
FROM TICKET
GROUP BY team_id
ORDER BY COUNT(*) DESC, team_id ASC; 

--5
SELECT
    MIN(target_response_min) AS min_response,
    MAX(target_response_min) AS max_response
FROM TICKET_SLA;

--6
SELECT ticket_id, COUNT(*) AS assignment_count
FROM ticket_assignment
GROUP BY ticket_id
HAVING COUNT(*) > 1;

--7
SELECT team_id, COUNT(*) AS ticket_count
FROM TICKET WHERE priority IN ('High', 'Critical')
GROUP BY team_id;

--8
SELECT team_id,
    COUNT(*) AS ticket_count
FROM TICKET GROUP BY team_id
HAVING COUNT(*) > 1;

--9
SELECT team_id,
    COUNT(*) AS ticket_count
FROM TICKET GROUP BY team_id
ORDER BY ticket_count DESC, team_id ASC;

--10 
SELECT  t.team_id,
    COUNT(tk.ticket_id) AS ticket_count
FROM TEAM t LEFT JOIN TICKET tk
ON t.team_id = tk.team_id
WHERE tk.status = 'Open'
GROUP BY t.team_id;


SELECT t.team_id,
    COUNT(tk.ticket_id) AS ticket_count
FROM TEAM t
LEFT JOIN TICKET tk
ON t.team_id = tk.team_id
AND tk.status = 'Open'
GROUP BY t.team_id;

--11
SELECT TOP 2 team_id,
    COUNT(*) AS ticket_count
FROM TICKET GROUP BY team_id
ORDER BY ticket_count DESC, team_id ASC;

--12
SELECT t.team_id,
    COUNT(*) AS ticket_count
FROM TICKET t GROUP BY t.team_id
HAVING COUNT(*) > 1;
