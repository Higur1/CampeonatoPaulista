CREATE FUNCTION f_quartas_de_final()
RETURNS @quartas TABLE(
	codigoTime INT,
	nomeGrupo VARCHAR(1)
) 
AS BEGIN

	DECLARE @count int, @grupo CHAR(1), @nomeTime VARCHAR(19), @aux int
	SET @count = 1
	WHILE @count <= 4 
	BEGIN
		SET @aux = 0
		SET @grupo =
			CASE
				WHEN @count = 1 THEN 'A'
				WHEN @count = 2 THEN 'B'
				WHEN @count = 3 THEN 'C'
				WHEN @count = 4 THEN 'D'
			END
		WHILE @aux <= 1
		BEGIN
			SET @nomeTime = 
				(SELECT TOP 1 cl.codigoTime from Classificacao cl INNER JOIN Grupos gp 
				ON cl.codigoTime = gp.codigoTime
				WHERE gp.nomeGrupo = @grupo and cl.codigoTime NOT IN(SELECT codigoTime FROM @quartas)
				ORDER BY cl.pontos DESC)
			INSERT INTO @quartas
			VALUES(@nomeTime, @grupo)
			SET @aux += 1
		END
		SET @count += 1
	END
	RETURN
END

/*PROCEDURE gerar novo campeonato*/
