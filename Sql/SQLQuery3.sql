CREATE TABLE SensitiveData (
    ID INT PRIMARY KEY,
    Name VARCHAR(100),
    Secret AS (CONVERT(INT, 'NotAllowed'))
)
GO
INSERT INTO SensitiveData (ID, Name) VALUES (1, 'Alice'), (2, 'Bob')
GO

SELECT ID, Name FROM SensitiveData


SELECT * FROM SensitiveData --error
SELECT Secret FROM SensitiveData
