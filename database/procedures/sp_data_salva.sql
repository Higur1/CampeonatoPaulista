CREATE PROC sp_data_salva(@data Date, @cod int)
AS
	DECLARE @dataInici Date,
			@dataFim Date
	SET @dataInici = '2021-02-28'
	SET @dataFim = '2021-04-07'
	IF (@data >= @dataInici and @data <= @dataFim)
	BEGIN
		IF (@cod = 1)	
		BEGIN
			EXEC sp_inserir_data @data
		END
		IF (@cod = 2)
		BEGIN
			SET @data = DATEADD(Day, 7, @data)
			IF @data <= @dataFim
			BEGIN
				EXEC sp_inserir_data @data
			END
			EXEC sp_inserir_data @data
		END
		IF (@cod = 3)
		BEGIN
			SET @data = DATEADD(Day,-7, @data)
			IF @data >= @dataInici
			BEGIN
				EXEC sp_inserir_data @data
			END
		END
	END
