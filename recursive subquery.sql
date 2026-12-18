create schema rsq;
use rsq;

CREATE TABLE Employees (
EmployeeID INT PRIMARY KEY,
Name VARCHAR(100),
ManagerID INT
);

INSERT INTO Employees (EmployeeID, Name, ManagerID) VALUES
(1, 'Alice Johnson', NULL),        -- CEO
(2, 'Bob Smith', 1),               -- Reports to Alice
(3, 'Carol Williams', 1),         -- Reports to Alice
(4, 'David Miller', 2),           -- Reports to Bob
(5, 'Eva Brown', 2),              -- Reports to Bob
(6, 'Frank Wilson', 3),           -- Reports to Carol
(7, 'Grace Davis', 4),            -- Reports to David
(8, 'Henry Moore', 4),            -- Reports to David
(9, 'Ivy Taylor', 6);             -- Reports to Frank


WITH RECURSIVE EmployeeHierarchy AS (
-- Anchor: Direct reports to ManagerID = 1
SELECT EmployeeID, Name, ManagerID, 1 AS Level
FROM Employees
WHERE ManagerID = 1
UNION ALL
-- Recursive: Indirect reports
SELECT e.EmployeeID, e.Name, e.ManagerID, eh.Level + 1

FROM Employees e
INNER JOIN EmployeeHierarchy eh ON e.ManagerID = eh.EmployeeID
)
SELECT * FROM EmployeeHierarchy;