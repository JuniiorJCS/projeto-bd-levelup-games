/* =====================================================
 CRIAÇÃO DO BANCO E DAS TABELAS
=====================================================
*/

-- (Opcional) Deleta o banco se ele já existir
DROP DATABASE IF EXISTS levelup_games;

-- 1. Cria o banco de dados
CREATE DATABASE levelup_games
    ENCODING 'UTF8'
    LC_COLLATE 'pt_BR.UTF-8'
    LC_CTYPE 'pt_BR.UTF-8'
    TEMPLATE template0;

-- =====================================================
-- ANTES DE RODAR O RESTO DO SCRIPT:
-- No PGAdmin, você deve DESCONECTAR do seu servidor
-- e RECONECTAR, mas agora selecionando o banco
-- 'levelup_games' que você acabou de criar.
-- Só depois disso você pode rodar os 'CREATE TABLE' abaixo.
-- =====================================================

-- 3. Criação das tabelas (Pais / Sem dependências)
CREATE TABLE Categoria (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL UNIQUE,
    descricao TEXT
);

CREATE TABLE Fornecedor (
    id SERIAL PRIMARY KEY,
    razao_social VARCHAR(255) NOT NULL,
    cnpj VARCHAR(18) NOT NULL UNIQUE,
    contato_email VARCHAR(100)
);

CREATE TABLE Cliente (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    email VARCHAR(100) UNIQUE,
    data_nascimento DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Funcionario (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    cargo VARCHAR(100),
    data_admissao DATE
);

-- 4. Criação de tabelas (Filhas / Com dependências)
CREATE TABLE Produto (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    descricao TEXT,
    plataforma VARCHAR(50),
    preco DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    qtd_estoque INT NOT NULL DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    categoria_id INT,
    fornecedor_id INT,
    
    FOREIGN KEY (categoria_id) REFERENCES Categoria(id)
        ON DELETE SET NULL
        ON UPDATE CASCADE,
        
    FOREIGN KEY (fornecedor_id) REFERENCES Fornecedor(id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

CREATE TABLE Venda (
    id SERIAL PRIMARY KEY,
    data_hora TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    valor_total DECIMAL(10, 2) NOT NULL,
    forma_pagamento VARCHAR(50),
    
    cliente_id INT, 
    funcionario_id INT NOT NULL,
    
    FOREIGN KEY (cliente_id) REFERENCES Cliente(id)
        ON DELETE SET NULL 
        ON UPDATE CASCADE,
        
    FOREIGN KEY (funcionario_id) REFERENCES Funcionario(id)
        ON DELETE RESTRICT 
        ON UPDATE CASCADE
);

-- 5. Criação da tabela associativa (N:N)
CREATE TABLE Item_Venda (
    id SERIAL PRIMARY KEY,
    venda_id INT NOT NULL,
    produto_id INT NOT NULL,
    
    quantidade INT NOT NULL DEFAULT 1,
    preco_unitario DECIMAL(10, 2) NOT NULL,
    
    FOREIGN KEY (venda_id) REFERENCES Venda(id)
        ON DELETE CASCADE,
        
    FOREIGN KEY (produto_id) REFERENCES Produto(id)
        ON DELETE RESTRICT,
        
    UNIQUE(venda_id, produto_id)
);