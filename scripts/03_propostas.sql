USE AnaliseCreditoV2;
GO

SELECT DB_NAME() AS AnaliseCreditoV2;

CREATE TABLE financeiro.Propostas(
    Id INT IDENTITY PRIMARY KEY,                 -- Identificador da Proposta
    ClienteId INT NOT NULL,                      -- Cliente que fez a Proposta
    ValorSolicitado DECIMAL(10,2) NOT NULL,      -- Valor que o cliente solicitou
    Status VARCHAR(20) NOT NULL,                 -- EM_ANALISE, APROVADO, REPROVADO
    CriadoEm DATETIME2 DEFAULT SYSDATETIME(),    -- Data de criação

    -- Chave estrangeira garantindo integridade
    CONSTRAINT FK_Propostas_Clientes FOREIGN KEY (ClienteId) REFERENCES financeiro.Clientes(Id)
);
GO

-- Propostas de exemplo
INSERT INTO financeiro.Propostas(ClienteId, ValorSolicitato, Status) VALUES
(1, 20000.00, 'EM_ANALISE'),
(2, 15000.00, 'APROVADO'),
(3, 350000.00, 'REPROVADO'),
(4, 2300.00, 'APROVADO');
GO