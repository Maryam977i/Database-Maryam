--1
SELECT
  document.title AS document_title,
   folder.folder_name AS folder_name
FROM document
INNER JOIN folder
ON document.folder_id = folder.folder_id
ORDER BY document.title;

--2
SELECT
  document.title AS document_title,
  folder.folder_name AS folder_name,
  department.department_name AS department_name
FROM document
INNER JOIN folder
ON document.folder_id = folder.folder_id
INNER JOIN department
ON folder.department_id = department.department_id
ORDER BY document.title

--3
SELECT
  document.title AS document_title,
  folder.folder_name AS folder_name
  
FROM folder
LEFT JOIN document
ON folder.folder_id = document.folder_id
ORDER BY folder.folder_name;

--4
SELECT
f.folder_id,
f.folder_name 
FROM folder f
LEFT JOIN document d
ON f.folder_id = d.folder_id
ORDER BY f.folder_name;

--5
SELECT
u.email AS u_email,
document_share.permission_level AS permission_level
FROM document_share
RIGHT JOIN userr u
ON document_share.user_id = u.user_id
ORDER BY u.email;

--6
SELECT 
f.folder_name AS folder_name,
d.title AS document_title
FROM folder f
FULL OUTER JOIN document d
ON f.folder_id = d.folder_id
ORDER BY f.folder_name;

--7
SELECT 
r.role_name AS role_name,
d.department_name AS department_name
FROM role r
CROSS JOIN department d
ORDER BY r.role_name, d.department_name;

--8

SELECT
child.folder_name AS child_folder,
parent.folder_name AS parent_folder

FROM folder child
INNER JOIN folder parent
ON child.parent_folder_id = parent.folder_id
ORDER BY parent.folder_name, child.folder_name;

--9
SELECT
user_group.group_name AS group_name,
u.email AS member_email,
g.group_role AS group_role
FROM group_member g
INNER JOIN user_group 
ON g.group_id = user_group.group_id
INNER JOIN userr u
ON g.user_id = u.user_id
ORDER BY user_group.group_name, u.email;

--10 
SELECT
    d.title AS document_title,
    document_version.version_number AS version_number,
    u.email AS uploader_email,
    department.department_name AS department_name
FROM document_version
INNER JOIN document d
ON document_version.document_id = d.document_id
INNER JOIN userr u
ON document_version.uploaded_by = u.user_id
INNER JOIN department
ON u.department_id = department.department_id
ORDER BY d.title, document_version.version_number;

--11
SELECT
    d.title AS document_title,
    ShareUser.email AS share_recipient_email,
    LockUser.email AS lock_holder_email
FROM document d
LEFT JOIN document_share s
ON d.document_id = s.document_id
LEFT JOIN userr AS ShareUser
ON s.user_id = ShareUser.user_id
LEFT JOIN document_lock k
ON d.document_id = k.document_id
LEFT JOIN userr AS LockUser
ON k.locked_by = LockUser.user_id
ORDER BY d.title;

--12
SELECT
    d.title AS document_title,
    u.email AS recipient_email,
    document_share.permission_level AS permission_level
FROM document d
LEFT JOIN document_share
ON d.document_id = document_share.document_id
AND document_share.is_active = 1
LEFT JOIN userr u
ON document_share.user_id= u.user_id
ORDER BY d.title;
