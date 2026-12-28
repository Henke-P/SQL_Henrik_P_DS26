USE AdventureWorks2025



SELECT * FROM Production.ProductCategory
SELECT * FROM Production.ProductSubcategory
SELECT * FROM Production.Product


SELECT 
    pc.Name AS CategoryName,
     SUM(sod.LineTotal) as TotalSumCategory
FROM Sales.SalesOrderDetail AS sod
LEFT JOIN Production.Product AS p
    ON p.ProductID = sod.ProductID
LEFT JOIN Production.ProductSubcategory AS psc
    ON psc.ProductSubcategoryID = p.ProductSubcategoryID
LEFT JOIN Production.ProductCategory AS pc
    ON pc.ProductCategoryID = psc.ProductCategoryID
GROUP BY pc.Name
ORDER BY TotalSumCategory DESC



SELECT SUM(LineTotal) AS TotalAll
FROM Sales.SalesOrderDetail;



