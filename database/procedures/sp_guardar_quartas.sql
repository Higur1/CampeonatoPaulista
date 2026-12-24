CREATE PROCEDURE sp_guardar_quartas (@nomeTime VARCHAR(19), @grupo VARCHAR(1))
AS
	INSERT INTO Classificatoria VALUES(@nomeTime, @grupo)
