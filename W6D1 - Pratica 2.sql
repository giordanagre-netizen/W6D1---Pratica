SELECT * FROM adventureworksdw2020.dimemployee;
SELECT
    EmployeeKey AS CodiceImpiegato,
    FirstName AS Nome,
    LastName AS Cognome,
    Title AS Titolo,
    SalespersonFlag AS Agente
FROM DimEmployee
WHERE SalespersonFlag = 1;
SELECT
    SalesOrderNumber AS NumeroOrdine,
    SalesOrderLineNumber AS RigaOrdine,
    ProductKey AS CodiceProdotto,
    OrderDate AS DataOrdine,
    SalesAmount AS ImportoVendita,
    TotalProductCost AS CostoTotaleProdotto,
    (SalesAmount - TotalProductCost) AS Profitto
FROM FactResellerSales
WHERE OrderDate >= '2020-01-01'
  AND ProductKey IN (597, 598, 477, 214);
