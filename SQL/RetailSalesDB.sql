-- 1. DATABASE TABLE CREATION

CREATE TABLE Customers
(
    Cust_ID VARCHAR(10) NOT NULL PRIMARY KEY,
    Custname VARCHAR(100) NOT NULL,
    Email VARCHAR(255) NOT NULL,
    City VARCHAR(50) NOT NULL
);

CREATE TABLE Products
(
    Prod_ID VARCHAR(10) NOT NULL PRIMARY KEY,
    ProdName VARCHAR(100) NOT NULL,
    Category VARCHAR(50) NOT NULL,
    Price DECIMAL(10,2) NOT NULL
);

CREATE TABLE Orders
(
    OrderID VARCHAR(10) NOT NULL PRIMARY KEY,
    OrderDate DATE NOT NULL,
    Cust_ID VARCHAR(10) NOT NULL,

    CONSTRAINT FK_Orders_Customers
    FOREIGN KEY (Cust_ID)
    REFERENCES Customers (Cust_ID)
);

CREATE TABLE OrderDetails
(
    OrderDetail_ID VARCHAR(10) NOT NULL PRIMARY KEY,
    Quantity INT NOT NULL,
    UnitPrice DECIMAL(10,2) NOT NULL,
    OrderID VARCHAR(10) NOT NULL,
    Prod_ID VARCHAR(10) NOT NULL,

    CONSTRAINT FK_OrderDetails_Orders
    FOREIGN KEY (OrderID)
    REFERENCES Orders (OrderID),

    CONSTRAINT FK_OrderDetails_Products
    FOREIGN KEY (Prod_ID)
    REFERENCES Products (Prod_ID)
);

-- 2. SAMPLE DATA INSERTION

-- Customer details --
INSERT INTO Customers (Cust_ID, Custname,	Email,	City )
VALUES ('C001','Sarah','sarah@email.com','Polokwane'),
('C002','John','john@email.com','Pretoria'),
('C003','Mary','mary@email.com','Johannesburg'),
('C004','David','david@email.com','Cape Town'),
('C005','Peter','peter@email.com','Durban');
SELECT * 
FROM Customers;

-- Products details --
INSERT INTO Products(Prod_ID, ProdName,	Category, Price)
VALUES ('P001','Laptop','Electronics',8500.00),
('P002','Mouse','Accessories',250.00),
('P003','Keyboard','Accessories',450.00),
('P004','Monitor','Electronics',3200.00),
('P005','Headphones','Accessories', 750.00 );
SELECT * 
FROM Products;

-- Orders details --
INSERT INTO Orders(OrderID, OrderDate,	Cust_ID)
VALUES ('O001','2026-12-01','C001'),
('O002','2026-12-02','C002'),
('O003','2026-12-03','C003'),
('O004','2026-12-04','C001'),
('O005','2026-12-05','C005');
SELECT * 
FROM Orders;

-- OrderDetails details --
INSERT INTO OrderDetails(OrderDetail_ID, Quantity,UnitPrice,OrderID,Prod_ID)
VALUES ('OD001',1,8500.00, 'O001','P001'),
('OD002',2,250.00,'O001','P002'),
('OD003',1,450.00,'O002','P003'),
('OD004',2,3200.00,'O003','P004'),
('OD005',1,750.00,'O004','P005'),
('OD006',3,250.00,'O005','P002');
SELECT * 
FROM OrderDetails;


-- 3. BUSINESS ANALYSIS QUERIES
-- Display product names and their prices
SELECT ProdName, Price
FROM Products;

-- Generate a sales overview using customer,
-- order, product and order detail information
SELECT
    O.OrderID,
    O.OrderDate,
    C.Custname,
    P.ProdName,
    OD.Quantity,
    OD.UnitPrice
FROM Orders O
INNER JOIN Customers C
    ON O.Cust_ID = C.Cust_ID
INNER JOIN OrderDetails OD
    ON O.OrderID = OD.OrderID
INNER JOIN Products P
    ON OD.Prod_ID = P.Prod_ID;

	
SELECT
    O.OrderID,
    O.OrderDate,
    C.Custname,
    C.City,
    P.ProdName,
    P.Category,
    OD.Quantity,
    OD.UnitPrice,
    (OD.Quantity * OD.UnitPrice) AS LineTotal
FROM Orders O
INNER JOIN Customers C
    ON O.Cust_ID = C.Cust_ID
INNER JOIN OrderDetails OD
    ON O.OrderID = OD.OrderID
INNER JOIN Products P
    ON OD.Prod_ID = P.Prod_ID;

--- Total Revenue Generated --- 
	SELECT
    SUM(Quantity * UnitPrice) AS TotalRevenue
FROM OrderDetails;

--- Revenue by product ---
SELECT
    P.ProdName,
    SUM(OD.Quantity * OD.UnitPrice) AS TotalRevenue
FROM Products P
INNER JOIN OrderDetails OD
    ON P.Prod_ID = OD.Prod_ID
GROUP BY P.ProdName
ORDER BY TotalRevenue DESC;

--- Revenue by customer --- 
SELECT
    C.Cust_ID,
    C.Custname,
    SUM(OD.Quantity * OD.UnitPrice) AS TotalSpent
FROM Customers C
INNER JOIN Orders O
    ON C.Cust_ID = O.Cust_ID
INNER JOIN OrderDetails OD
    ON O.OrderID = OD.OrderID
GROUP BY
    C.Cust_ID,
    C.Custname
ORDER BY TotalSpent DESC;

-- Revenue by city -- 
SELECT
    C.City,
    SUM(OD.Quantity * OD.UnitPrice) AS TotalRevenue
FROM Customers C
INNER JOIN Orders O
    ON C.Cust_ID = O.Cust_ID
INNER JOIN OrderDetails OD
    ON O.OrderID = OD.OrderID
GROUP BY C.City
ORDER BY TotalRevenue DESC;

-- Monthly sales performance --
SELECT
    YEAR(O.OrderDate) AS SalesYear,
    MONTH(O.OrderDate) AS SalesMonth,
    SUM(OD.Quantity * OD.UnitPrice) AS MonthlyRevenue
FROM Orders O
INNER JOIN OrderDetails OD
    ON O.OrderID = OD.OrderID
GROUP BY
    YEAR(O.OrderDate),
    MONTH(O.OrderDate)
ORDER BY
    SalesYear,
    SalesMonth;

-- Best-selling product -- 
SELECT
    P.Prod_ID,
    P.ProdName,
    SUM(OD.Quantity) AS TotalUnitsSold
FROM Products P
INNER JOIN OrderDetails OD
    ON P.Prod_ID = OD.Prod_ID
GROUP BY
    P.Prod_ID,
    P.ProdName
ORDER BY TotalUnitsSold DESC;

--Revenue by product category ---
SELECT
    P.Category,
    SUM(OD.Quantity * OD.UnitPrice) AS CategoryRevenue
FROM Products P
INNER JOIN OrderDetails OD
    ON P.Prod_ID = OD.Prod_ID
GROUP BY P.Category
ORDER BY CategoryRevenue DESC; 

-- Identifing customers who have not placed any orders. --
SELECT
    C.Cust_ID,
    C.Custname,
    C.City
FROM Customers C
LEFT JOIN Orders O
    ON C.Cust_ID = O.Cust_ID
WHERE O.OrderID IS NULL;

-- Data integrity constraints --
ALTER TABLE OrderDetails
ADD CONSTRAINT CK_OrderDetails_Quantity
CHECK (Quantity > 0);

ALTER TABLE OrderDetails
ADD CONSTRAINT CK_OrderDetails_UnitPrice
CHECK (UnitPrice >= 0);

--Protect product prices -- 
ALTER TABLE Products
ADD CONSTRAINT CK_Products_Price
CHECK (Price >= 0); 

-- 4. DATA QUALITY AND VALIDATION

SELECT 'Customers' AS TableName, COUNT(*) AS TotalRecords
FROM Customers

UNION ALL

SELECT 'Products', COUNT(*)
FROM Products

UNION ALL

SELECT 'Orders', COUNT(*)
FROM Orders

UNION ALL

SELECT 'OrderDetails', COUNT(*)
FROM OrderDetails;