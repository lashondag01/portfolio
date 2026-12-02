-- Fictional data. Run in a scratch database only (SQL Server or SQLite).
CREATE TABLE ClientSourceData (ProductID INT PRIMARY KEY, RegularPrice DECIMAL(8,2), SalePrice DECIMAL(8,2));
CREATE TABLE LoadedProductData (ProductID INT PRIMARY KEY, SalePrice DECIMAL(8,2));
CREATE TABLE GeneratedTagOutput (ProductID INT PRIMARY KEY, PrintedPrice DECIMAL(8,2));
INSERT INTO ClientSourceData VALUES (1001,5.99,4.99),(1002,9.99,8.49),(1003,4.29,3.29),(1004,12.99,10.99);
INSERT INTO LoadedProductData VALUES (1001,4.99),(1002,8.49),(1003,3.79),(1004,10.99);
INSERT INTO GeneratedTagOutput VALUES (1001,4.99),(1002,9.99),(1003,3.79),(1004,10.99);

SELECT c.ProductID, c.SalePrice AS SourcePrice,
       d.SalePrice AS LoadedPrice, t.PrintedPrice,
       CASE WHEN c.SalePrice <> d.SalePrice THEN 'Data load discrepancy'
            WHEN d.SalePrice <> t.PrintedPrice THEN 'Output discrepancy'
            ELSE 'Match' END AS ValidationStatus
FROM ClientSourceData c
INNER JOIN LoadedProductData d ON c.ProductID = d.ProductID
INNER JOIN GeneratedTagOutput t ON c.ProductID = t.ProductID
ORDER BY c.ProductID;
