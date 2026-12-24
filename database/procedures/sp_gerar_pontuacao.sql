/*PROCEDURE que gera a pontuacao para a classificacao com base nos jogos*/
CREATE PROCEDURE sp_gerar_pontuacao(@id int)
AS
	DECLARE @golsA int,
			@golsB int
	SET @golsA = (SELECT golsTimeA FROM Jogos WHERE id = @id)
	SET @golsB = (SELECT golsTimeB FROM Jogos WHERE id = @id)
	IF(@golsA > -1 and @golsB > -1)
	BEGIN
		IF(@golsA > @golsB)
		BEGIN
			UPDATE Classificacao
			SET pontos +=  3,
				vitorias += 1,
				golsPro += @golsA,
				golsContra += @golsB,
				saldoGols += (@golsA - @golsB)
			WHERE codigoTime = (SELECT codigoTimeA FROM Jogos WHERE id = @id)
			UPDATE Classificacao
			SET  derrotas += 1,
				golsPro += @golsB,
				golsContra += @golsA,
				saldoGols += (@golsB - @golsA)
			WHERE codigoTime = (SELECT codigoTimeB FROM Jogos WHERE id = @id)
		END
		IF(@golsA < @golsB)
		BEGIN
			UPDATE Classificacao
			SET pontos +=  3,
				vitorias += 1,
				golsPro += @golsB,
				golsContra += @golsA,
				saldoGols += (@golsB - @golsA)
			WHERE codigoTime = (SELECT codigoTimeB FROM Jogos WHERE id = @id)
			UPDATE Classificacao
			SET  derrotas += 1,
				golsPro += @golsA,
				golsContra += @golsB,
				saldoGols += (@golsA - @golsB)
			WHERE codigoTime = (SELECT codigoTimeA FROM Jogos WHERE id = @id)
		END
		IF(@golsA = @golsB)
		BEGIN
				UPDATE Classificacao
			SET pontos +=  1,
				empates += 1,
				golsPro += @golsA,
				golsContra += @golsB,
				saldoGols += (@golsA - @golsB)
			WHERE codigoTime = (SELECT codigoTimeA FROM Jogos WHERE id = @id)
			UPDATE Classificacao
			SET pontos += 1, 
				empates += 1,
				golsPro += @golsB,
				golsContra += @golsA,
				saldoGols += (@golsA - @golsB)
			WHERE codigoTime = (SELECT codigoTimeB FROM Jogos WHERE id = @id)
		END
	END
