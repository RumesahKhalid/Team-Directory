CREATE TABLE IF NOT EXISTS Employees (
    ID INTEGER PRIMARY KEY AUTOINCREMENT,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Role VARCHAR(100) NOT NULL
);

INSERT INTO Employees (FirstName, LastName, Role) VALUES 
('John', 'Doe', 'Software Developer'),
('Jane', 'Smith', 'Project Manager'),
('Robert', 'Johnson', 'UI/UX Designer'),
('Emily', 'Davis', 'Quality Assurance'),
('Michael', 'Wilson', 'DevOps Engineer'),
('Sarah', 'Brown', 'Business Analyst'),
('David', 'Miller', 'Team Lead');
