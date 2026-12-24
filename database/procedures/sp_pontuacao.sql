CREATE PROC sp_pontuacao
AS
	DECLARE @pontos INT, @jogo INT, @query VARCHAR(max), @golsContra INT
	DECLARE @golsPro INT, @golsProAtual INT, @golsContraAtual INT
	EXEC sp_reset_pontuacao
	SET @jogo = 1
	WHILE @jogo <= 96
		BEGIN
			SET @pontos = 
				CASE 
					WHEN (SELECT golsTimeA FROM Jogos WHERE id = @jogo) > (SELECT golsTimeB FROM Jogos WHERE id = @jogo) THEN 3
					WHEN (SELECT golsTimeA FROM Jogos WHERE id = @jogo) = (SELECT golsTimeB FROM Jogos WHERE id = @jogo) THEN 1
					WHEN (SELECT golsTimeA FROM Jogos WHERE id = @jogo) < (SELECT golsTimeB FROM Jogos WHERE id = @jogo) THEN 0
				END
			IF @pontos = 3
				BEGIN
					UPDATE Grupos
						SET pontos += 3
						WHERE codigoTime = (SELECT codigoTimeA FROM Jogos WHERE id = @jogo)
					UPDATE Grupos
						SET vitorias +=1
						WHERE codigoTime = (SELECT codigoTimeA FROM Jogos WHERE id = @jogo)
					UPDATE Grupos
						SET derrotas += 1 
						WHERE codigoTime = (SELECT codigoTimeB FROM Jogos WHERE id = @jogo)
				END
			IF @pontos = 1
				BEGIN
					UPDATE Grupos
						SET pontos += 1
						WHERE codigoTime = (SELECT codigoTimeA FROM Jogos WHERE id = @jogo)
					UPDATE Grupos
						SET pontos += 1
						WHERE codigoTime = (SELECT codigoTimeB FROM Jogos WHERE id = @jogo)
					UPDATE Grupos
						SET empates +=1
						WHERE codigoTime = (SELECT codigoTimeA FROM Jogos WHERE id = @jogo)
					UPDATE Grupos
						SET empates +=1
						WHERE codigoTime = (SELECT codigoTimeB FROM Jogos WHERE id = @jogo)
				END
			IF @pontos = 0
				BEGIN 
					UPDATE Grupos
						SET pontos += 3
						WHERE codigoTime = (SELECT codigoTimeB FROM Jogos WHERE id = @jogo)
					UPDATE Grupos
						SET vitorias +=1
						WHERE codigoTime = (SELECT codigoTimeB FROM Jogos WHERE id = @jogo)
					UPDATE Grupos
						SET derrotas += 1 
						WHERE codigoTime = (SELECT codigoTimeA FROM Jogos WHERE id = @jogo)
				ENd
				UPDATE Grupos
					SET golsPro += (SELECT golsTimeA FROM Jogos WHERE id = @jogo)
					WHERE codigoTime = (SELECT codigoTimeA FROM Jogos WHERE id = @jogo)
					
				UPDATE Grupos
					SET golsContra += (SELECT golsTimeB FROM Jogos WHERE id = @jogo)
					WHERE codigoTime = (SELECT codigoTimeA FROM Jogos WHERE id = @jogo)

				UPDATE Grupos
					SET saldoGols = (SELECT golsPro FROM Grupos WHERE codigoTime = (SELECT codigoTimeA From Jogos WHERE id = @jogo))
														-
									(SELECT golsContra FROM Grupos WHERE codigoTime = (SELECT codigoTimeA From Jogos WHERE id = @jogo)) 
					WHERE codigoTime = (SELECT codigoTimeA FROM Jogos WHERE id = @jogo)

					UPDATE Grupos
					SET golsPro += (SELECT golsTimeB FROM Jogos WHERE id = @jogo)
					WHERE codigoTime = (SELECT codigoTimeB FROM Jogos WHERE id = @jogo)
					
				UPDATE Grupos
					SET golsContra += (SELECT golsTimeA FROM Jogos WHERE id = @jogo)
					WHERE codigoTime = (SELECT codigoTimeB FROM Jogos WHERE id = @jogo)

				UPDATE Grupos
					SET saldoGols = (SELECT golsPro FROM Grupos WHERE codigoTime = (SELECT codigoTimeB From Jogos WHERE id = @jogo))
														-
									(SELECT golsContra FROM Grupos WHERE codigoTime = (SELECT codigoTimeB From Jogos WHERE id = @jogo)) 
					WHERE codigoTime = (SELECT codigoTimeB FROM Jogos WHERE id = @jogo)


			SET @jogo += 1
		END
