CREATE PROC sp_reset_pontuacao
AS
	UPDATE Grupos
	SET pontos = 0

	UPDATE Grupos
	SET vitorias = 0

	UPDATE Grupos
	SET derrotas = 0
	
	UPDATE Grupos
	SET empates = 0	

	UPDATE Grupos
	SET golsPro = 0

	UPDATE Grupos
	SET golsContra = 0

	UPDATE Grupos
	SET saldoGols = 0
