-- =========================================
-- CRIAR BANCO
-- =========================================

CREATE DATABASE Loja;
GO

USE Loja;
GO

-- =========================================
-- CRIAR TABELA
-- =========================================

CREATE TABLE Produto (
    id INT PRIMARY KEY IDENTITY(1,1),
    nome VARCHAR(100) NOT NULL,
    valor_custo DECIMAL(10,2) NOT NULL,
    preco_venda DECIMAL(10,2) NOT NULL
);
GO

-- =========================================
-- INSERIR PRODUTOS EXEMPLO
-- =========================================

INSERT INTO Produto (nome, valor_custo, preco_venda)
VALUES
('Café', 8.00, 12.00),
('Notebook', 2500.00, 3500.00),
('Mouse', 40.00, 80.00),
('Teclado', 70.00, 120.00),
('Monitor', 500.00, 900.00),
('Fone de Ouvido', 60.00, 150.00);
GO

-- =========================================
-- 1) ADICIONAR SMARTPHONE
-- =========================================

INSERT INTO Produto (nome, valor_custo, preco_venda)
VALUES ('Smartphone', 200.00, 400.00);
GO

-- =========================================
-- 2) ATUALIZAR PREÇO DO CAFÉ
-- =========================================

UPDATE Produto
SET preco_venda = 15.00
WHERE nome = 'Café';
GO

-- =========================================
-- 3) MOSTRAR 5 PRODUTOS MAIS CAROS
-- =========================================

SELECT TOP 5
    nome,
    preco_venda
FROM Produto
ORDER BY preco_venda DESC;
GO

-- =========================================
-- 4) EXCLUIR PRODUTOS COM PREJUÍZO
-- =========================================

DELETE FROM Produto
WHERE preco_venda < valor_custo;
GO

-- =========================================
-- MOSTRAR TODOS OS PRODUTOS
-- =========================================

SELECT * FROM Produto;
GO