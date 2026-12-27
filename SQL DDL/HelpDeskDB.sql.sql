CREATE DATABASE HelpDeskDB;


USE HelpDeskDB;


-- 1. Role
CREATE TABLE role (
    role_id INT IDENTITY(1,1) PRIMARY KEY,
    role_name NVARCHAR(50) NOT NULL UNIQUE,
    description NVARCHAR(255),
    created_at DATETIME2 DEFAULT SYSDATETIME()
);


-- 2. Department
CREATE TABLE department (
    department_id INT IDENTITY(1,1) PRIMARY KEY,
    department_name NVARCHAR(100) NOT NULL UNIQUE,
    location NVARCHAR(100),
    created_at DATETIME2 DEFAULT SYSDATETIME()
);


-- 3. User
CREATE TABLE user1 (
    user_id INT IDENTITY(1,1) PRIMARY KEY,
    role_id INT NOT NULL,
    department_id INT NOT NULL,
    first_name NVARCHAR(50) NOT NULL,
    last_name NVARCHAR(50) NOT NULL,
    email NVARCHAR(100) NOT NULL UNIQUE,
    password_hash NVARCHAR(255) NOT NULL,
    phone NVARCHAR(20),
    is_active BIT NOT NULL DEFAULT 1,
    created_at DATETIME2 DEFAULT SYSDATETIME(),
    CONSTRAINT fk_user_role FOREIGN KEY (role_id) REFERENCES role(role_id),
    CONSTRAINT fk_user_department FOREIGN KEY (department_id) REFERENCES department(department_id)
);


-- 4. Team
CREATE TABLE team (
    team_id INT IDENTITY(1,1) PRIMARY KEY,
    department_id INT NOT NULL,
    team_name NVARCHAR(100) NOT NULL UNIQUE,
    description NVARCHAR(255),
    created_at DATETIME2 DEFAULT SYSDATETIME(),
    CONSTRAINT fk_team_department FOREIGN KEY (department_id) REFERENCES department(department_id)
);


-- 5. Team Member
CREATE TABLE team_member (
    team_member_id INT IDENTITY(1,1) PRIMARY KEY,
    team_id INT NOT NULL,
    user_id INT NOT NULL,
    team_role NVARCHAR(50),
    joined_at DATE DEFAULT CAST(GETDATE() AS DATE),
    is_active BIT NOT NULL DEFAULT 1,
    CONSTRAINT fk_team_member_team FOREIGN KEY (team_id) REFERENCES team(team_id),
    CONSTRAINT fk_team_member_user FOREIGN KEY (user_id) REFERENCES user1(user_id),
    CONSTRAINT uq_team_member_pair UNIQUE (team_id, user_id)
);


-- 7. Ticket
CREATE TABLE ticket (
    ticket_id INT IDENTITY(1,1) PRIMARY KEY,
    ticket_number NVARCHAR(30) NOT NULL UNIQUE,
    requester_id INT NOT NULL,
    team_id INT NOT NULL,
    asset_id INT NULL,
    title NVARCHAR(255) NOT NULL,
    description NVARCHAR(MAX),
    category NVARCHAR(50),
    priority NVARCHAR(20) NOT NULL DEFAULT 'Medium',
    status NVARCHAR(30) NOT NULL DEFAULT 'Open',
    created_at DATETIME2 DEFAULT SYSDATETIME(),
    updated_at DATETIME2 DEFAULT SYSDATETIME(),
    closed_at DATETIME2 NULL,
    CONSTRAINT fk_ticket_requester FOREIGN KEY (requester_id) REFERENCES user1(user_id),
    CONSTRAINT fk_ticket_team FOREIGN KEY (team_id) REFERENCES team(team_id),
    CONSTRAINT fk_ticket_asset FOREIGN KEY (asset_id) REFERENCES asset(asset_id)
        ON DELETE SET NULL
);

CREATE TABLE ticket_sla (
    sla_id INT IDENTITY(1,1) PRIMARY KEY,
    ticket_id INT NOT NULL UNIQUE,
    target_response_min INT NOT NULL,
    target_resolution_min INT NOT NULL,
    first_response_at DATETIME2 NULL,
    resolved_at DATETIME2 NULL,
    breached BIT NOT NULL DEFAULT 0,
    CONSTRAINT fk_ticket_sla_ticket FOREIGN KEY (ticket_id) REFERENCES ticket(ticket_id),
    CONSTRAINT ck_sla_response CHECK (target_response_min > 0),
    CONSTRAINT ck_sla_resolution CHECK (target_resolution_min > 0)
);


-- 9. Ticket Assignment
CREATE TABLE ticket_assignment (
    assignment_id INT IDENTITY(1,1) PRIMARY KEY,
    ticket_id INT NOT NULL,
    technician_id INT NOT NULL,
    assigned_by INT NOT NULL,
    assigned_at DATETIME2 DEFAULT SYSDATETIME(),
    responsibility NVARCHAR(50),
    status NVARCHAR(50),
    CONSTRAINT fk_assignment_ticket FOREIGN KEY (ticket_id) REFERENCES ticket(ticket_id),
    CONSTRAINT fk_assignment_technician FOREIGN KEY (technician_id) REFERENCES user1(user_id),
    CONSTRAINT fk_assignment_assigned_by FOREIGN KEY (assigned_by) REFERENCES user1(user_id),
    CONSTRAINT uq_ticket_technician UNIQUE (ticket_id, technician_id)
);


- 10. Ticket Comment
CREATE TABLE ticket_comment (
    comment_id INT IDENTITY(1,1) PRIMARY KEY,
    ticket_id INT NOT NULL,
    user_id INT NOT NULL,
    content NVARCHAR(MAX) NOT NULL,
    is_internal BIT NOT NULL DEFAULT 0,
    created_at DATETIME2 DEFAULT SYSDATETIME(),
    updated_at DATETIME2 NULL,
    CONSTRAINT fk_comment_ticket FOREIGN KEY (ticket_id) REFERENCES ticket(ticket_id),
    CONSTRAINT fk_comment_user FOREIGN KEY (user_id) REFERENCES user1(user_id)
);


