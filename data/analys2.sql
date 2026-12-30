
USE AdventureWorks2025


SELECT
    YEAR(soh.OrderDate)  AS OrderYear,
    MONTH(soh.OrderDate) AS OrderMonth,
    SUM(sod.LineTotal)   AS SalesAmount
FROM Sales.SalesOrderDetail AS sod
INNER JOIN Sales.SalesOrderHeader AS soh
    on sod.SalesOrderID  = soh.SalesOrderID
GROUP BY
    YEAR(soh.OrderDate),
    MONTH(soh.OrderDate)
ORDER BY
    OrderYear,
    OrderMonth;

SELECT
    MIN(OrderDate) AS FörstaOrder,
    MAX(OrderDate) AS SistaOrder
FROM Sales.SalesOrderHeader;

select * from sales.SalesOrderHeader