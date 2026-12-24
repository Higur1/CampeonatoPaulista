/*PROCEDURE gerar novo campeonato*/
CREATE PROCEDURE sp_gerar_novo_campeonato
AS
	DELETE Datas
	DELETE Jogos
	DELETE Grupos
	DELETE Classificacao
	EXEC sp_data_salva '2021-02-28', 1
	EXEC sp_gerar_grupos
	EXEC sp_gerar_classificacao
	EXEC sp_armazena_jogos
