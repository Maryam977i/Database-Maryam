--1
SELECT COUNT(*) AS document_count
FROM DOCUMENT;

--2
SELECT COUNT(*) AS document_count
FROM document
WHERE current_version_no > 0;

--3
SELECT COUNT(DISTINCT created_by) AS user_count
FROM document

--4
SELECT folder_id, COUNT(*) AS document_count
FROM document
GROUP BY folder_id
ORDER BY document_count, folder_id;

--5
SELECT
    MIN(current_version_no) AS min_version,
    MAX(current_version_no) AS max_version,
    (SELECT AVG(version_number)
     FROM document_version) AS average_version
FROM document;

--6
SELECT document_id,
    AVG(CAST(version_number AS DECIMAL(10,2))) AS average_version
FROM document_version
GROUP BY document_id
HAVING AVG(CAST(version_number AS DECIMAL(10,2))) > 1; 

--7
SELECT document_id, COUNT(*) AS version_count
FROM document_version
WHERE version_number >= 2
GROUP BY document_id;

--8
SELECT document_id, COUNT(*) AS version_count
FROM document_version
GROUP BY document_id
HAVING COUNT(*) > 1;

--9
SELECT folder_id, COUNT(*) AS document_count
FROM document
GROUP BY folder_id
ORDER BY document_count DESC, folder_id;

--10 
SELECT f.folder_id, d.title
FROM folder f
LEFT JOIN document d
ON f.folder_id = d.folder_id
WHERE d.title LIKE 'A%';

SELECT f.folder_id, d.title
FROM folder f
LEFT JOIN document d
ON f.folder_id = d.folder_id
AND d.title LIKE 'A%';

--11
SELECT TOP 2 folder_id,
    COUNT(*) AS document_count
FROM document
GROUP BY folder_id
ORDER BY document_count DESC, folder_id ASC;

--12
-- Error: WHERE cannot use the document_count alias
SELECT d.folder_id, COUNT(*) AS document_count
FROM document d
WHERE document_count > 0
GROUP BY d.folder_id;

-- Correct: GROUP BY groups rows by folder_id.
-- HAVING filters groups after GROUP BY.
SELECT d.folder_id, COUNT(*) AS document_count
FROM document d
GROUP BY d.folder_id
HAVING COUNT(*) > 0;
