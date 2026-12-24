CREATE PROC sp_selecionar_por_data(@data DATE)
AS
	SELECT dataJogo, 
	       (SELECT nomeTime FROM Times WHERE codigoTime = codigoTimeA) AS TimeA, 
		   golsTimeA,golsTimeB,
		   (SELECT nomeTime FROM Times WHERE codigoTime = codigoTimeB) AS TimeB, 
		   estadio
	FROM Jogos
	WHERE dataJogo = @data
