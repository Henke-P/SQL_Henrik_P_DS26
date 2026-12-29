USE AdventureWorks2025

SELECT sum(LineTotal)  AS TotalSums FROM Sales.SalesOrderDetail 



SELECT 
    COUNT(sod.SalesOrderID) AS OrderLineCount,
    COUNT(DISTINCT soh.CustomerID) AS UniqueCustomerCount

FROM Sales.SalesOrderDetail AS sod
INNER JOIN Sales.SalesOrderHeader AS soh
      on sod.SalesOrderID  = soh.SalesOrderID
INNER JOIN Sales.SalesTerritory AS ST
    on soh.TerritoryID = ST.TerritoryID
WHERE  ST.Name = 'Central'

EXEC sp_helpindex 'Sales.SalesOrderHeader';