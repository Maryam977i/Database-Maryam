--1
SELECT *FROM userr;

--2
SELECT folder_name AS folder_name
FROM FOLDER ORDER BY folder_name ASC;

--3
SELECT *FROM folder
WHERE parent_folder_id IS NULL;

--4
SELECT * FROM folder
WHERE department_id = 1;

--5
SELECT document_id, title, created_by
FROM DOCUMENT WHERE created_by = 7
ORDER BY title ASC;

--6
SELECT * FROM document
WHERE current_version_no > 0;

--7
SELECT * FROM document
WHERE title LIKE 'A%';

--8
SELECT * FROM document
WHERE title LIKE '%o%';

--9
SELECT * FROM userr
WHERE first_name LIKE '%n';

--10
SELECT * FROM document_share
WHERE permission_level = 'View'
ORDER BY document_id ASC;

--11
SELECT TOP 2 * FROM document
ORDER BY current_version_no DESC;

--12
SELECT TOP 1 * FROM DOCUMENT_VERSION WHERE document_id = 10
ORDER BY version_number DESC;
