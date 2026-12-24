CREATE PROC sp_gerar_grupos
AS
	DECLARE @count INT, @letra CHAR(1),@query VARCHAR(MAX)
	
	DELETE Grupos
	INSERT INTO Grupos VALUES
		('A', 2, 0, 0, 0, 0, 0, 0, 0),	
		('B', 9, 0, 0, 0, 0, 0, 0, 0),
		('C', 13, 0, 0, 0, 0, 0, 0, 0),
		('D', 16, 0, 0, 0, 0, 0, 0, 0)

	SET @count = 1
	WHILE @count <= 12
	BEGIN
		SET @letra = 
			CASE 
				WHEN (@count >= 1 and @count < 4) THEN 'A'
				WHEN (@count >= 4 and @count < 7) THEN 'B'
				WHEN (@count >= 7 and @count < 10) THEN 'C'
				WHEN (@count >= 10) THEN 'D'
			END
		SET @query = 'INSERT INTO Grupos VALUES('''+@letra+''', (SELECT TOP 1 codigoTime FROM Times WHERE codigoTime NOT IN (SELECT codigoTime FROM Grupos) ORDER BY NEWID()), 0, 0, 0, 0, 0, 0, 0)'
		EXEC(@query)
		SET @count = @count + 1
	END
