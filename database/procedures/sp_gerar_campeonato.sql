CREATE PROC sp_gerar_campeonato
AS
	DELETE Grupos
	DELETE Jogos

	EXEC sp_gerar_grupos
	EXEC sp_armazena_jogos
	EXEC sp_inserir_data_jogo
	EXEC sp_pontuacao
	EXEC sp_gerar_tabela_geral
