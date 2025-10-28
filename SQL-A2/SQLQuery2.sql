CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    DeptID INT,
    Salary DECIMAL(10,2),
    ManagerID INT NULL,
    FOREIGN KEY (ManagerID) REFERENCES Employees(EmpID)
);

INSERT INTO Employees (EmpID, EmpName, DeptID, Salary, ManagerID) VALUES
(1, 'John', 10, 90000, NULL),
(2, 'Mary', 10, 75000, 1),
(3, 'Sam', 10, 72000, 1),
(4, 'David', 20, 85000, NULL),
(5, 'Tina', 20, 70000, 4),
(6, 'Leo', 20, 68000, 4),
(7, 'Sara', 30, 95000, NULL),
(8, 'Arjun', 30, 88000, 7),
(9, 'Meena', 30, 86000, 7),
(10, 'Rohit', 10, 68000, 2);

--2nd highest salary
select * from employees order by salary desc offset 1 row  fetch first 1 row only;


