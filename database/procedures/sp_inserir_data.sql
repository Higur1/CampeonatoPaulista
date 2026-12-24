CREATE PROCEDURE sp_inserir_data(@data Date)
AS
	DELETE Datas
	INSERT INTO Datas VALUES(@data)

