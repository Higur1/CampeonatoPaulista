CREATE PROC sp_inserir_data_jogo 
AS
	DECLARE @data DATE, @jogos INT
	SET @jogos = 1
	WHILE @jogos <= 96
	BEGIN
		SET @data =
			CASE
				WHEN @jogos IN ( 1,  6, 11, 16, 17, 22, 27, 32) THEN '2021-02-28' /*Rodada 1*/
				WHEN @jogos IN ( 2,  7, 12, 13, 18, 23, 28, 29) THEN '2021-03-03'  /*Rodada 2*/ 
				WHEN @jogos IN ( 3,  8,  9, 14, 19, 24, 25, 30) THEN '2021-03-07'  /*Rodada 3*/ 
				WHEN @jogos IN ( 4,  5, 10, 15, 20, 21, 26, 31) THEN '2021-03-10' /*Rodada 4*/ 
				WHEN @jogos IN (33, 38, 43, 48, 49, 54, 59, 64) THEN '2021-03-14' /*Rodada 5*/ 
				WHEN @jogos IN (34, 39, 44, 45, 50, 55, 60, 61) THEN '2021-03-17' /*Rodada 6*/ 
				WHEN @jogos IN (35, 40, 41, 46, 51, 56, 57, 62) THEN '2021-03-21' /*Rodada 7*/ 
				WHEN @jogos IN (36, 37, 42, 47, 52, 53, 58, 63) THEN '2021-03-24' /*Rodada 8*/ 
				WHEN @jogos IN (65, 70, 75, 80, 81, 86, 91, 96) THEN '2021-03-28' /*Rodada 9*/ 
				WHEN @jogos IN (66, 71, 76, 77, 82, 87, 92, 93) THEN '2021-03-31' /*Rodada 10*/ 
				WHEN @jogos IN (67, 72, 73, 78, 83, 88, 89, 94) THEN '2021-04-04' /*Rodada 11*/ 
				WHEN @jogos IN (68, 69, 74, 79, 84, 85, 90, 95) THEN '2021-04-07' /*Rodada 12*/ 
			END
			UPDATE Jogos
				SET dataJogo = @data
				WHERE id = @jogos
			
			SET @jogos += 1
	END
