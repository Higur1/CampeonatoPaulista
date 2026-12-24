CREATE PROC sp_atualizar_jogos(@id int, @gols int, @cod int)
AS
	IF(@cod = 1)
	BEGIN
		UPDATE Jogos	
		SET golsTimeA = @gols
		WHERE id = @id
	END
	IF(@cod = 2)
	BEGIN
		UPDATE Jogos
		SET golsTimeB = @gols
		WHERE id = @id 
	END
	EXEC sp_gerar_pontuacao @id

	EXEC sp_atualizar_jogos 7, 4, 2
