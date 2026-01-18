USE AnaliseCreditoV2;
GO

WITH ClientesFaixa AS (
    SELECT
        Id,
        Nome,
        Renda,
        CASE
            WHEN Renda < 3000 THEN 'BAIXA'
            WHEN Renda BETWEEN 3000 AND 7000 THEN 'MEDIA'
            ELSE 'ALTA'
        END AS FaixaRenda
    FROM financeiro.Clientes
)
SELECT c.Nome,
       c.FaixaRenda,
       p.ValorSolicitado
FROM ClientesFaixa c JOIN financeiro.Propostas p ON p.ClienteId = c.Id;