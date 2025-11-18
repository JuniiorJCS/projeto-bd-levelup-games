/* =====================================================
 CONSULTAS (SELECT)
=====================================================
*/

-- Consulta 1: Simples (WHERE e ORDER BY)
-- Objetivo: Encontrar todos os produtos (jogos) caros (acima de R$ 250),
-- ordenados do mais caro para o mais barato.
SELECT 
    nome, 
    plataforma, 
    preco
FROM Produto
WHERE 
    preco > 250.00 
    AND categoria_id = 1 -- (ID da Categoria 'Jogos PS5')
ORDER BY 
    preco DESC;


-- Consulta 2: JOIN Simples (INNER JOIN)
-- Objetivo: Listar o nome de todos os produtos e o nome de suas respectivas categorias.
SELECT 
    P.nome AS Nome_Produto,
    C.nome AS Nome_Categoria,
    P.preco
FROM Produto AS P
INNER JOIN Categoria AS C 
    ON P.categoria_id = C.id;


-- Consulta 3: JOIN Múltiplo (INNER JOIN e LEFT JOIN)
-- Objetivo: Mostrar os detalhes de UMA venda específica (ID da Venda = 1),
-- incluindo o nome do cliente e o nome do funcionário.
SELECT 
    V.id AS ID_Venda,
    V.data_hora,
    V.valor_total,
    C.nome AS Nome_Cliente, -- LEFT JOIN (cliente pode ser nulo)
    F.nome AS Nome_Funcionario
FROM Venda AS V
INNER JOIN Funcionario AS F 
    ON V.funcionario_id = F.id
LEFT JOIN Cliente AS C -- Usei LEFT JOIN pois o cliente pode ser nulo (Venda 3)
    ON V.cliente_id = C.id
WHERE 
    V.id = 1;


-- Consulta 4: Agregação (GROUP BY, SUM, JOIN)
-- Objetivo: Mostrar o total de unidades vendidas de cada produto,
-- ordenado pelo mais vendido (útil para o gerente de estoque).
SELECT
    P.nome AS Produto,
    SUM(IV.quantidade) AS Total_Unidades_Vendidas
FROM Item_Venda AS IV
INNER JOIN Produto AS P 
    ON IV.produto_id = P.id
GROUP BY
    P.nome
ORDER BY
    Total_Unidades_Vendidas DESC;


-- Consulta 5: Subconsulta ou Filtro Avançado (WHERE, ORDER BY, LIMIT)
-- Objetivo: Encontrar os 5 clientes mais recentes que se cadastraram.
SELECT 
    nome,
    email,
    created_at AS Data_Cadastro
FROM Cliente
ORDER BY
    created_at DESC
LIMIT 5;