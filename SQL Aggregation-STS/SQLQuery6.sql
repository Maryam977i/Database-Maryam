
-- Wrong: Aggregate alias cannot be used in WHERE
SELECT c.category_id, COUNT(*) AS ticket_count
FROM TICKET_CATEGORY c
JOIN ticket t ON t.category_id = c.category_id
WHERE ticket_count > 1
GROUP BY c.category_id;

--Correct: Use HAVING to filter aggregated groups
SELECT c.category_id, COUNT(*) AS ticket_count
FROM ticket_category c
JOIN ticket t
    ON t.category_id = c.category_id
GROUP BY c.category_id
HAVING COUNT(*) > 1;