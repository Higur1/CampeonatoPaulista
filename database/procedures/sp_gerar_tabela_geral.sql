CREATE PROC sp_gerar_tabela_geral
AS
	SELECT tm.nomeTime, gp.pontos, gp.vitorias, gp.empates, gp.derrotas, gp.golsPro, gp.golsContra, gp.saldoGols 
	FROM Grupos gp 
	INNER JOIN Times tm
	ON gp.codigoTime = tm.codigoTime 
	ORDER BY gp.pontos DESC, gp.vitorias DESC, gp.saldoGols DESC
