CREATE PROC sp_armazena_jogos
AS
	DECLARE @totalDeJogosEmGrupo INT, @nomeGrupo CHAR(1), @nomeGrupoRival VARCHAR(1), @timeA INT, @timeB INT, @JogosTimeA INT, @cod INT

	DELETE Jogos
	DBCC CHECKIDENT (Jogos, RESEED, 0);
	SET @totalDeJogosEmGrupo = 0
	
	/*Escolhe o nome do grupo baseado no contador @totalDejogosEmGrupo
			A X B // C X D // A X C // B X D // A X D // B X C */
	WHILE @totalDeJogosEmGrupo <= 5
	BEGIN	
		SET @nomeGrupo = 
		CASE 
			WHEN @totalDeJogosEmGrupo = 0 THEN 'A'
			WHEN @totalDeJogosEmGrupo = 1 THEN 'C'
			WHEN @totalDeJogosEmGrupo = 2 THEN 'A'
			WHEN @totalDeJogosEmGrupo = 3 THEN 'B'
			WHEN @totalDeJogosEmGrupo = 4 THEN 'A'
			WHEN @totalDeJogosEmGrupo = 5 THEN 'B'
		END
		SET @nomeGrupoRival =
		CASE
			WHEN @totalDeJogosEmGrupo = 0 THEN 'B'
			WHEN @totalDeJogosEmGrupo = 1 THEN 'D'
			WHEN @totalDeJogosEmGrupo = 2 THEN 'C'
			WHEN @totalDeJogosEmGrupo = 3 THEN 'D'
			WHEN @totalDeJogosEmGrupo = 4 THEN 'D'
			WHEN @totalDeJogosEmGrupo = 5 THEN 'C'
		END
