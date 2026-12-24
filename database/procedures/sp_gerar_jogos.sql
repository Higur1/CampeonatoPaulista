CREATE PROC sp_gerar_jogos(@nomeGrupoRival CHAR(1), @timeA INT, @cod INT)
AS
	DECLARE @jogos INT, @fora INT, @casa INT, @data DATE, @timeB INT
	SET @jogos = 0
	SET @casa = 1
	SET @fora = 1
	WHILE @jogos <= 3
	BEGIN
		SET @timeB = (SELECT TOP 1 codigoTime FROM Grupos WHERE (nomeGrupo = @nomeGrupoRival) and codigoTime NOT IN(SELECT TOP (@jogos) codigoTime FROM Grupos WHERE nomeGrupo = @nomeGrupoRival))
		IF @cod = 1 
		BEGIN
			IF @casa <= 2
			BEGIN
				INSERT INTO Jogos(codigoTimeA, codigoTimeB, golsTimeA, golsTimeB, estadio) 
				VALUES (@timeA, @timeB, (SELECT CAST(RAND()*4 AS INT)), (SELECT CAST(RAND()*4 AS INT)),(SELECT estadio FROM Times WHERE codigoTime = @timeA))
				SET @casa += 1
			END
			ELSE
				IF @fora <= 2
				BEGIN
					INSERT INTO Jogos (codigoTimeA, codigoTimeB, golsTimeA, golsTimeB, estadio) 
					VALUES(@timeB, @timeA,(SELECT CAST(RAND()*4 AS INT)), (SELECT CAST(RAND()*4 AS INT)),(SELECT estadio FROM Times WHERE codigoTime = @timeB))
					SET @fora +=1
				END
		END
		ELSE
			IF @cod = 2
			BEGIN
				IF @fora <= 2
				BEGIN
					INSERT INTO Jogos(codigoTimeA, codigoTimeB, golsTimeA, golsTimeB, estadio) 
					VALUES (@timeB, @timeA, (SELECT CAST(RAND()*4 AS INT)), (SELECT CAST(RAND()*4 AS INT)),(SELECT estadio FROM Times WHERE codigoTime = @timeB))
					SET @fora += 1
				END
				ELSE
					IF @casa <=2
					BEGIN
						INSERT INTO Jogos (codigoTimeA, codigoTimeB, golsTimeA, golsTimeB, estadio) 
						VALUES(@timeA, @timeB,(SELECT CAST(RAND()*4 AS INT)), (SELECT CAST(RAND()*4 AS INT)),(SELECT estadio FROM Times WHERE codigoTime = @timeA))
						SET @casa +=1
					END
			END
		SET @jogos +=1
	END
