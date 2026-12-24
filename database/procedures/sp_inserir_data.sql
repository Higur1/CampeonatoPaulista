CREATE PROCEDURE sp_inserir_data(@data Date)
AS
	DELETE Datas
	INSERT INTO Datas VALUES(@data)

/*PROCEDURE que gera a pontuacao para a classificacao com base nos jogos*/
