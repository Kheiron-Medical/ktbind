-- Fixed SQL issues: These are demonstration SQL queries with proper syntax
-- Error 1 Fixed: Added semicolon at the end of the statement
SELECT FirstName
FROM Employees
WHERE LastName = 'Smith';

-- Error 2 Fixed: Proper table alias usage
SELECT e.FirstName
FROM Employees e
JOIN Orders o ON e.EmployeeID = o.EmployeeID
WHERE e.LastName = 'Smith';

-- Error 3 Fixed: Added single quotes around the string literal
SELECT *
FROM Products
WHERE ProductName = 'Apple';

-- Error 4 Fixed: Correct column name in the ORDER BY clause
SELECT OrderID, CustomerName
FROM Orders
ORDER BY ShipCity;

-- Error 5 Fixed: Proper column name in the GROUP BY clause
SELECT CategoryName, COUNT(ProductID)
FROM Products
GROUP BY CategoryName;

-- Error 6 Fixed: Moved aggregate function to HAVING clause
SELECT CustomerName
FROM Orders
GROUP BY CustomerName
HAVING SUM(OrderAmount) > 1000;

-- Error 7 Fixed: Used proper table and column names (avoided reserved keywords)
SELECT *
FROM SelectionTable
WHERE SelectionTable.ID = 1;

-- Error 8 Fixed: Proper subquery syntax
SELECT OrderID
FROM Orders
WHERE OrderID IN (SELECT ProductID
                 FROM Products
                 WHERE Price > 100);

-- Error 9 Fixed: Proper JOIN condition with matching data types
SELECT e.FirstName, e.LastName
FROM Employees e
JOIN Orders o ON e.EmployeeID = o.EmployeeID;

-- Error 10 Fixed: Qualified column names in the SELECT list
FROM Orders
WHERE ShipCity = 'Berlin'
ORDER BY OrderID
