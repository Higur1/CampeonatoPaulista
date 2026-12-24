CREATE PROC sp_selecionar_grupos
AS
	SELECT gp.nomeGrupo, tm.nomeTime, gp.pontos, gp.vitorias, gp.empates, gp.derrotas, gp.golsPro, gp.golsContra, gp.saldoGols
	FROM Grupos gp INNER JOIN Times tm 
	ON gp.codigoTime = tm.codigoTime
	ORDER BY nomeGrupo, pontos DESC
