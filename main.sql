SELECT DISTINCT c.CustomerID, c.CompanyName, o.OrderID, e.FirstName, e.LastName 
FROM Customers c 
JOIN Orders o ON c.CustomerID = o.CustomerID 
JOIN Employees e ON o.EmployeeID = e.EmployeeID 
JOIN OrderDetails od ON o.OrderID = od.OrderID 
JOIN Products p ON od.ProductID = p.ProductID 
WHERE c.Country = 'USA' AND o.OrderDate > '1996-01-01' 
AND e.Title = 'Sales Representative' AND p.CategoryID = 1 
ORDER BY c.CompanyName, o.OrderID, e.FirstName, e.LastName; 

SELECT COUNT(DISTINCT c.CustomerID) AS JamiCustomer 
FROM Customers c 
JOIN Orders o ON c.CustomerID = o.CustomerID 
JOIN Employees e ON o.EmployeeID = e.EmployeeID 
JOIN OrderDetails od ON o.OrderID = od.OrderID 
JOIN Products p ON od.ProductID = p.ProductID 
WHERE c.Country = 'USA' AND o.OrderDate > '1996-01-01' 
AND e.Title = 'Sales Representative' AND p.CategoryID = 1; 

SELECT AVG(o.Freight) AS OBYoJ 
FROM Orders o 
JOIN Customers c ON o.CustomerID = c.CustomerID 
JOIN Employees e ON o.EmployeeID = e.EmployeeID 
JOIN OrderDetails od ON o.OrderID = od.OrderID 
JOIN Products p ON od.ProductID = p.ProductID 
WHERE c.Country = 'USA' AND o.OrderDate > '1996-01-01' 
AND e.Title = 'Sales Representative' AND p.CategoryID = 1; 

SELECT MAX(o.Freight) AS EngKattaYoJ, MIN(o.Freight) AS EngKichikYoJ 
FROM Orders o 
JOIN Customers c ON o.CustomerID = c.CustomerID 
JOIN Employees e ON o.EmployeeID = e.EmployeeID 
JOIN OrderDetails od ON o.OrderID = od.OrderID 
JOIN Products p ON od.ProductID = p.ProductID 
WHERE c.Country = 'USA' AND o.OrderDate > '1996-01-01' 
AND e.Title = 'Sales Representative' AND p.CategoryID = 1; 

SELECT c.Region, COUNT(DISTINCT c.CustomerID) AS JamiCustomer 
FROM Customers c 
JOIN Orders o ON c.CustomerID = o.CustomerID 
JOIN Employees e ON o.EmployeeID = e.EmployeeID 
JOIN OrderDetails od ON o.OrderID = od.OrderID 
JOIN Products p ON od.ProductID = p.ProductID 
WHERE c.Country = 'USA' AND o.OrderDate > '1996-01-01' 
AND e.Title = 'Sales Representative' AND p.CategoryID = 1 
GROUP BY c.Region 
ORDER BY c.Region; 

SELECT TOP 10 c.CompanyName, SUM(od.UnitPrice * od.Quantity) AS JamiSavdo 
FROM Customers c 
JOIN Orders o ON c.CustomerID = o.CustomerID 
JOIN Employees e ON o.EmployeeID = e.EmployeeID 
JOIN OrderDetails od ON o.OrderID = od.OrderID 
JOIN Products p ON od.ProductID = p.ProductID 
WHERE c.Country = 'USA' AND o.OrderDate > '1996-01-01' 
AND e.Title = 'Sales Representative' AND p.CategoryID = 1 
GROUP BY c.CompanyName 
ORDER BY JamiSavdo DESC;