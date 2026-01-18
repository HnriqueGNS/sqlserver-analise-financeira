USE AnaliseCreditoV2;
GO

-- Consultas básicas
SELECT * FROM financeiro.Clientes;

-- Clientes com renda acima de 3 mil
SELECT Nome, Renda FROM financeiro.Clientes WHERE Renda > 3000;

-- Atualizar Renda de um Clientes
UPDATE financeiro.Clientes SET Renda = 5000.00 WHERE Id = 1;

-- Média da Renda dos Clientes
SELECT AVG(Renda) AS MediaRenda FROM financeiro.Clientes;

-- Soma total da renda
SELECT SUM(Renda) AS TotalRenda FROM financeiro.Clientes;

-- Quantidade de clientes por renda
SELECT Renda, COUNT(*) AS Quantidade FROM financeiro.Clientes GROUP BY Renda;