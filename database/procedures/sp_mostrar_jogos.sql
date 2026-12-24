CREATE PROC sp_mostrar_jogos
AS
	SELECT dataJogo,
	       (SELECT nomeTime FROM Times WHERE codigoTime = codigoTimeA) AS TimeA, 
		   golsTimeA,golsTimeB,
		   (SELECT nomeTime FROM Times WHERE codigoTime = codigoTimeB) AS TimeB, 
		   estadio
	FROM Jogos
	ORDER BY dataJogo
