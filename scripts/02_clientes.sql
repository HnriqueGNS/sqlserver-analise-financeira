USE AnaliseCreditoV2;
GO

-- Tabela Clientes do sistema
CREATE TABLE financeiro.Clientes(
    Id INT IDENTITY PRIMARY KEY,               -- Identificador único
    Nome VARCHAR(100) NOT NULL,                -- Nome do cliente
    Email VARCHAR(100) UNIQUE NOT NULL,        -- E-mail único por cliente
    CPF CHAR(11) UNIQUE NOT NULL,              -- CPF único
    Renda DECIMAL(10,2) NOT NULL,              -- Renda mensal
    CriadoEm DATETIME2 DEFAULT SYSDATETIME()   -- Data de Criação
);
GO

-- Inserção de clientes exemplo
INSERT INTO financeiro.Clientes (Nome, Email, CPF, Renda) VALUES
('Luiz Henrique', 'henrique_devjr@teste.com', '16385678321', 4500.00),
('Mariana Silva', 'marianakl@teste.com', '18983654321', 3200.00),
('Carlos Eduardo', 'carlossl@teste.com', '1118345457', 2870.00),
('Ana Paula', 'anapaulateste@teste.com', '66558433123', 5900.00),
('Fernanda Gomes', 'fernandateste@teste.com', '99183566524', 1570.00)
GO