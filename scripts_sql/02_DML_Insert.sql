/* =====================================================
 POVOAMENTO DAS TABELAS (INSERT)
=====================================================
*/

-- 1. Inserir Categorias
INSERT INTO Categoria (nome, descricao) VALUES
('Jogos PS5', 'Jogos da plataforma PlayStation 5'),
('Consoles', 'Aparelhos de videogame e hardware'),
('Acessórios', 'Controles, headsets e outros periféricos');

-- 2. Inserir Fornecedores
INSERT INTO Fornecedor (razao_social, cnpj, contato_email) VALUES
('Sony Brasil Ltda.', '00.111.222/0001-33', 'contato@sony.com.br'),
('Microsoft do Brasil', '00.222.333/0001-44', 'pedidos@microsoft.com'),
('Nintendo of America (Import.)', '00.333.444/0001-55', 'imports@nintendo.com');

-- 3. Inserir Clientes
INSERT INTO Cliente (nome, cpf, email, data_nascimento) VALUES
('Ana Silva', '111.111.111-11', 'ana.silva@email.com', '1995-03-10'),
('Bruno Costa', '222.222.222-22', 'bruno.c@email.com', '1990-11-20'),
('Carla Dias', '333.333.333-33', 'carla.dias@email.com', '2001-07-05');

-- 4. Inserir Funcionários
INSERT INTO Funcionario (nome, cpf, cargo, data_admissao) VALUES
('João Pereira', '777.777.777-77', 'Gerente de Estoque', '2020-01-15'),
('Maria Oliveira', '888.888.888-88', 'Vendedora (Caixa)', '2021-05-10');

-- 5. Inserir Produtos (Referenciando Categorias e Fornecedores pelos IDs)
INSERT INTO Produto (nome, plataforma, preco, qtd_estoque, categoria_id, fornecedor_id) VALUES
('God of War Ragnarok', 'PS5', 299.90, 50, 1, 1),
('Console Xbox Series X', 'Xbox', 4499.00, 15, 2, 2),
('Controle DualSense', 'PS5', 499.90, 30, 3, 1),
('Elden Ring', 'PS5', 249.90, 40, 1, 1),
('Console Nintendo Switch OLED', 'Switch', 2199.00, 20, 2, 3);

-- 6. Inserir Vendas (Registrando o Valor Total)
-- Venda 1: Ana (ID 1) foi atendida por Maria (ID 2). Valor total: 299.90 + 499.90 = 799.80
INSERT INTO Venda (valor_total, forma_pagamento, cliente_id, funcionario_id) VALUES
(799.80, 'Cartão de Crédito', 1, 2);

-- Venda 2: Bruno (ID 2) foi atendido por Maria (ID 2). Valor total: 4499.00
INSERT INTO Venda (valor_total, forma_pagamento, cliente_id, funcionario_id) VALUES
(4499.00, 'PIX', 2, 2);

-- Venda 3: Cliente anônimo (NULL) atendido por Maria (ID 2). Valor total: 249.90
INSERT INTO Venda (valor_total, forma_pagamento, cliente_id, funcionario_id) VALUES
(249.90, 'Dinheiro', NULL, 2);

-- 7. Inserir Itens da Venda (Resolvendo o N:N)
-- Itens da Venda 1 (ID 1)
INSERT INTO Item_Venda (venda_id, produto_id, quantidade, preco_unitario) VALUES
(1, 1, 1, 299.90), -- 1x God of War (ID 1) pelo preço de 299.90
(1, 3, 1, 499.90); -- 1x Controle DualSense (ID 3) pelo preço de 499.90

-- Itens da Venda 2 (ID 2)
INSERT INTO Item_Venda (venda_id, produto_id, quantidade, preco_unitario) VALUES
(2, 2, 1, 4499.00); -- 1x Xbox Series X (ID 2) pelo preço de 4499.00

-- Itens da Venda 3 (ID 3)
INSERT INTO Item_Venda (venda_id, produto_id, quantidade, preco_unitario) VALUES
(3, 4, 1, 249.90); -- 1x Elden Ring (ID 4) pelo preço de 249.90