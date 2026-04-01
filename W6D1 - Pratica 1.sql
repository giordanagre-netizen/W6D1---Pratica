SELECT * FROM adventureworksdw2020.dimproduct;
SELECT  
    ProductKey AS CodiceProdotto,
    ProductAlternateKey AS CodiceModello,
    EnglishProductName AS NomeProdotto,
    Color AS Colore,
    StandardCost AS CostoStandard,
    FinishedGoodsFlag AS ProdottoFinito
FROM DimProduct;
SELECT  
    ProductKey AS CodiceProdotto,
    ProductAlternateKey AS CodiceModello,
    EnglishProductName AS NomeProdotto,
    Color AS Colore,
    StandardCost AS CostoStandard,
    FinishedGoodsFlag AS ProdottoFinito
FROM DimProduct
WHERE FinishedGoodsFlag = 1;
SELECT
    ProductKey AS CodiceProdotto,
    ProductAlternateKey AS CodiceModello,
    EnglishProductName AS NomeProdotto,
    StandardCost AS CostoStandard,
    ListPrice AS PrezzoListino
FROM DimProduct
WHERE ProductAlternateKey LIKE 'FR%' 
   OR ProductAlternateKey LIKE 'BK%';
SELECT  
    ProductKey AS CodiceProdotto,
    ProductAlternateKey AS CodiceModello,
    EnglishProductName AS NomeProdotto,
    Color AS Colore,
    StandardCost AS CostoStandard,
    ListPrice AS PrezzoListino,
    (ListPrice - StandardCost) AS MarkupAziendale,
    FinishedGoodsFlag AS ProdottoFinito
FROM DimProduct;
SELECT
    ProductKey AS CodiceProdotto,
    ProductAlternateKey AS CodiceModello,
    EnglishProductName AS NomeProdotto,
    ListPrice AS PrezzoListino
FROM DimProduct
WHERE FinishedGoodsFlag = 1
  AND ListPrice BETWEEN 1000 AND 2000;