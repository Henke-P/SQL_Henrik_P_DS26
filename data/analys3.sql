
USE AdventureWorks2025


SELECT * FROM Sales.SalesOrderDetail 
SELECT * FROM Sales.SalesOrderHeader  
SELECT * FROM Sales.SalesTerritory  

SELECT 
    ST.Name AS TerritoryName,
    SUM(sod.LineTotal) AS SalesAmount,
    COUNT(DISTINCT soh.CustomerID) AS UniqueCustomerCount

FROM Sales.SalesOrderDetail AS sod
INNER JOIN Sales.SalesOrderHeader AS soh
      on sod.SalesOrderID  = soh.SalesOrderID
INNER JOIN Sales.SalesTerritory AS ST
    on soh.TerritoryID = ST.TerritoryID
GROUP BY ST.Name
ORDER BY SalesAmount DESC



