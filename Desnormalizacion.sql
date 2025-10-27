USE DivisionPolitica;
GO


IF COL_LENGTH('Pais', 'MonedaNombre') IS NULL
    ALTER TABLE Pais ADD MonedaNombre VARCHAR(100);
IF COL_LENGTH('Pais', 'MonedaSigla') IS NULL
    ALTER TABLE Pais ADD MonedaSigla VARCHAR(10);
IF COL_LENGTH('Pais', 'MonedaImagen') IS NULL
    ALTER TABLE Pais ADD MonedaImagen VARBINARY(MAX);
IF COL_LENGTH('Pais', 'Mapa') IS NULL
    ALTER TABLE Pais ADD Mapa VARBINARY(MAX);
IF COL_LENGTH('Pais', 'Bandera') IS NULL
    ALTER TABLE Pais ADD Bandera VARBINARY(MAX);

PRINT('Campos agregados correctamente a la tabla Pais.');
GO


UPDATE Pais
SET 
    MonedaNombre = Moneda;  
PRINT('Datos de moneda copiados correctamente a MonedaNombre.');
GO


SELECT 
    Id, 
    Nombre, 
    Moneda AS MonedaOriginal,
    MonedaNombre, 
    MonedaSigla, 
    Mapa, 
    Bandera
FROM Pais;
GO