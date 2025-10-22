create table Employees (
    EmpID int primary key,
    EmpName varchar(100),
    ManagerID int NULL
)
insert into Employees values
(1, 'CEO', NULL),
(2, 'Manager A', 1),
(3, 'Manager B', 1),
(4, 'Employee 1', 2),
(5, 'Employee 2', 2),
(6, 'Employee 3', 3)

declare @InputEmpID int = 4  -- Example input

with Hierarchy AS (
    select 
        EmpID,
        EmpName,
        ManagerID,
        1 AS HierarchyLevel
    from Employees
    where EmpID = @InputEmpID

    union all

    select 
        e.EmpID,
        e.EmpName,
        e.ManagerID,
        h.HierarchyLevel + 1
    from Employees e
    inner join Hierarchy h on e.EmpID = h.ManagerID
)
select 
    h.EmpID,
    h.EmpName,
    m.EmpName AS ManagerName,
    h.HierarchyLevel
from Hierarchy h
LEFT JOIN Employees m ON h.ManagerID = m.EmpID
order by h.HierarchyLevel
