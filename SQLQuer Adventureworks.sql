USE AdventureWorksLT2025

--Select all column data 
SELECT *
FROM SalesLT.SalesOrderDetail;

--Select OrderQty, UnitPrice, UnitPriceDiscount columns where OrderQty is greater than 1
SELECT OrderQty, UnitPrice, UnitPriceDiscount
FROM SalesLT.SalesOrderDetail
WHERE OrderQty > 1;

--Calculated total price
SELECT OrderQty, UnitPrice, OrderQty * UnitPrice AS TotalPrice
FROM SalesLT.SalesOrderDetail


--Remove rows where middleNames are null
SELECT *
FROM SalesLT.Customer
WHERE MiddleName IS NOT NULL
ORDER BY LastName DESC;


--Concatenation function. Joined the names together
SELECT FirstName, MiddleName, LastName, FirstName + ' ' + MiddleName + ' ' + LastName AS FullName
FROM SalesLT.Customer


--Concatenation function. Joined the names together ignoring null 
SELECT FirstName, MiddleName, LastName, CONCAT(FirstName, ' ', MiddleName, ' ', LastName) AS FullName
FROM SalesLT.Customer


--Return data where LastName is either Gee or Harris only
SELECT *
FROM SalesLT.Customer
WHERE LastName IN ('Gee', 'Harris')


--Return data where CustomerID is between 1 and 5
SELECT *
FROM SalesLT.Customer
WHERE CustomerID BETWEEN 1 AND 5

--Returns FirstName that ends with letter O
SELECT *
FROM SalesLT.Customer
WHERE FirstName LIKE '%O'


--Returns FirstName Not starting with letters K or L or D
SELECT Title, FirstName,MiddleName,LastName
FROM SalesLT.Customer
WHERE FirstName LIKE '[^KLD]%'



SELECT OrderQty, UnitPrice, UnitPriceDiscount, LineTotal, ModifiedDate
FROM SalesLT.SalesOrderDetail
ORDER BY LineTotal DESC



SELECT *
FROM SalesLT.Product


INSERT INTO SalesLT.ProductDescription
(ProductDescriptionID,Description,rowguid,ModifiedDate)
VALUES(7,'Newproduct', '3012u302s03d8H930','2026-02-14')


SELECT *
FROM SalesLT.ProductDescription


INSERT INTO SalesLT.Customer
(CustomerID, FirstName, MiddleName)
VALUES (30981, 'DANIEL', 'ARINZE')


SELECT * --FirstName, LOWER(FirstName) 
FROM SalesLT.Customer


--REPLACE FUNCTION
SELECT FirstName, MiddleName, LastName, REPLACE(LastName,'e', 'E')
FROM SalesLT.Customer



SELECT REPLACE('Danuel', 'u', 'i')



--RETURNS LISTPRICE GREATER THAN THE AVERAGE LISTPRICE
SELECT Name, ProductNumber, ListPrice
FROM SalesLT.Product
WHERE ListPrice > (SELECT AVG(ListPrice) FROM SalesLT.Product);



SELECT Name, ProductNumber, ListPrice
FROM SalesLT.Product
WHERE ListPrice < (SELECT AVG(ListPrice) FROM SalesLT.Product);


--COMPARE AVERAGE LISTPRICE AND LISTPRICE
SELECT Name, ProductNumber, ListPrice, (SELECT AVG(ListPrice) FROM SalesLT.Product)
FROM SalesLT.Product;


--JOINING TWO TABLES 
SELECT p.Name, p.ListPrice, p.Weight, pc.Name, p.ProductCategoryID, pc.ParentProductCategoryID
FROM SalesLT.Product AS P
INNER JOIN SalesLT.ProductCategory AS pc
ON p.ProductCategoryID = pc.ProductCategoryID
ORDER BY p.Name;


