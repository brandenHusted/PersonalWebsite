-- Query to find the second highest salary from an Employees table only show top 2
SELECT TOP 2 MAX(Salary) AS SecondHighestSalary
FROM Employees
WHERE Salary < (SELECT MAX(Salary) FROM Employees);


-- inner join brings back all the matching columns from employees.salary and e2.salary.
SELECT * FROM Employees
INNER JOIN Employees AS e2 ON Employees.salary = e2.salary
WHERE e2.salary < (SELECT MAX(salary) FROM Employees); -- all salary returned but max salary (top one)

-- left join brings back all the matching columns from employees.salary and e2.salary, but also brings back all the rows from the left table (Employees) even if there is no match in the right table (e2).
-- left table is employees, right table is e2. (left is first right is second)
-- left and right join is all about what table to do want to keep al lthe data in left and right full join is all of both tabless. 
SELECT * FROM Employees
LEFT JOIN Employees AS e2 ON Employees.salary = e2.Salary
WHERE e2.salary < (SELECT MAX(salary) FROM Employees);

SELECT * FROM Employees
WHERE department = "Sales" AND name LIKE 'B%' AND salary > 50000
ORDER BY salary DESC;

SELECT * FROM Employees
WHERE department = "IT" AND name LIKE 'B%' AND salary > 50000
ORDER BY salary DESC;

SELECT Department, COUNT(*) AS EmployeeCount, AVG(Salary) AS AverageSalary
FROM Employees
-- where filters rows before grouping
WHERE Salary > 50000
GROUP BY Department
-- having filters groups after grouping
HAVING AVG(Salary) > 60000
ORDER BY AverageSalary DESC;
-- no duplicates
SELECT DISTINCT Department
FROM Employees

-- combines department and avg salary from employees and removes duplicates UNION ALL keeps duplicates
UNION SELECT Department, COUNT(*) AS EmployeeCount, AVG(Salary) AS AverageSalary
FROM Employees

UNION ALL SELECT Department, COUNT(*) AS EmployeeCount, AVG(Salary) AS AverageSalary
FROM Employees

-- write a query to find the total spending of each customer who has spent more than $300, sorted by total spending in descending order. Use LEFT JOIN to include customers who have not placed any orders.
SELECT Customers.CustomerName,
SUM(d3.Quantity * d3.Price) AS TotalSpending
 from Customers
LEFT JOIN Orders AS c2 ON Customers.CustomerID = c2.CustomerID
LEFT JOIN OrderDetails as d3 ON c2.OrderID = d3.OrderID
GROUP BY Customers.CustomerID, Customer.CustomerName
Having SUM(d3.Quantity * d3.Price) > 300
ORDER BY TotalSpending DESC;

-- writes a query to find the total spending of each customer who has spent more than $300, sorted by total spending in descending order. Use INNER JOIN to only include customers who have placed orders.
SELECT Customers.CustomerName, Customers.State, SUM(d3.Quantity * d3.Price) AS TotalSpending
FROM Customers
INNER JOIN Orders AS c2 ON Customers.CustomerID = c2.CustomerID -- no NULL values in the join column, so INNER JOIN is appropriate
INNER JOIN OrderDetails AS d3 ON c2.OrderID = d3.OrderID
WHERE Customers.State = 'MI'
GROUP BY Customers.CustomerID, Customers.CustomerName, Customers.State
HAVING SUM(d3.Quantity * d3.Price) > 300
ORDER BY TotalSpending DESC;


SELECT CustomerID, COUNT(OrderAmount) AS OCount 
FROM ORDERS 
GROUP BY CustomerID 
HAVING OCount > 1

CREATE TABLE departments (
  id INT PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
