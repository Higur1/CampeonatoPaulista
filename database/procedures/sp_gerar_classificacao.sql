CREATE PROC sp_gerar_classificacao
AS
	DECLARE @count int
	SET @count = 1
	WHILE @count <= 16
	BEGIN
		INSERT INTO Classificacao(codigoTime, pontos, vitorias, empates, derrotas, golsPro, golsContra, saldoGols)
		VALUES((SELECT TOP 1 codigoTime FROM Grupos WHERE codigoTime NOT IN(SELECT TOP (@count) codigoTime From Classificacao)), 0,0,0,0,0,0,0)
		SET @count += 1
	END
