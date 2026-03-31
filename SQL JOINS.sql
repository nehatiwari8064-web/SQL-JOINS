DROP DATABASE assignment_db;
CREATE DATABASE assignment_db;
USE assignment_db;
CREATE TABLE Customers (
CustomerID INT PRIMARY KEY,
CustomerName VARCHAR(100),
City VARCHAR(50)
);
CREATE TABLE Orders (
OrderID INT PRIMARY KEY,
CustomerID INT,
OrderDate Date,
Amount INT
);
CREATE TABLE Payments (
PaymentID VARCHAR(10) PRIMARY KEY,
CustomerID INT,
PaymentDate DATE,
Amount INT
);
CREATE TABLE Employees (
EmployeeID INT PRIMARY KEY,
EmployeeName VARCHAR(100),
ManagerID INT 
);
INSERT INTO Customers VALUES
(1,'John Smith','New York'),
(2,'Mary Johnson','Chicago'),
(3,'Peter Adams','Los Angeles'),
(4,'Nancy Miller','Houston'),
(5,'Robert White','Miami');
INSERT INTO Orders VALUES
(101,1,'2024-10-01',250),
(102,2,'2024-10-05',300),
(103,1,'2024-10-07',150),
(104,3,'2024-10-10',450),
(105,6,'2024-10-12',400);
INSERT INTO Payments VALUES
('P001',1,'2024-10-02',250),
('P002',2,'2024-10-06',300),
('P003',3,'2024-10-11',450),
('P004',4,'2024-10-15',200);
INSERT INTO Employees VALUES
(1,'Alex Green',NULL),
(2,'Brian Lee',1),
(3,'Carol Ray',1),
(4,'David Kim',2),
(5,'Eva Smith',2);
SELECT DISTINCT c.*
FROM Customers c
INNER JOIN Orders o
ON c.CustomerID = o.CustomerID;
SELECT c.*,o.*
FROM Customers c
LEFT JOIN Orders o
ON c.CustomerID=o.CustomerID;
SELECT o.ORDERID,o.CustomerID,
o.OrderDate, o.Amount,
c.CustomerName,c.City
FROM Orders o
LEFT JOIN Customers c 
ON o.CustomerID=c.CustomerID;
SELECT c.CustomerID,c.CustomerName,
o.OrderID, o.OrderDate, o.Amount
FROM Customers c
LEFT JOIN Orders o
ON c.CustomerID=o.CustomerID
UNION
SELECT c.CustomerID,c.CustomerName,
o.OrderID,o.OrderDate,o.Amount
FROM Customers c
RIGHT JOIN Orders o 
ON c.CustomerID=O.CustomerID;
SELECT c.*
FROM Customers c 
LEFT JOIN Orders o 
ON c.CustomerID=o.CustomerID
WHERE o.CustomerID IS NULL;
SELECT DISTINCT c.*
FROM Customers c
INNER JOIN Payments p ON c.CustomerID=
p.CustomerID
LEFT JOIN Orders o ON c.CustomerID=o.CustomerID
WHERE o.CustomerID IS NULL;
SELECT c.*,o.*
FROM Customers c
CROSS JOIN Orders o;
SELECT c.CustomerName,
o.Amount AS OrderAmount,
p.Amount AS PaymentAmount
FROM Customers c 
LEFT JOIN Orders o ON c.CustomerID=o.CustomerID
LEFT JOIN Payments p ON c.CustomerID=p.CustomerID;
SELECT DISTINCT c.*
FROM Customers c
INNER JOIN Orders o ON c.CustomerID=o.CustomerID
INNER JOIN Payments p ON c.CustomerID=p.CustomerID;
