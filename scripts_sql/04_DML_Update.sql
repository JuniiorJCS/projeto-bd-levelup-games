/* =====================================================
 ATUALIZAÇÃO DE DADOS (UPDATE)
=====================================================
*/

-- Cenário 1: Marketing (Promoção)
-- Objetivo: O 'Controle DualSense' (ID 3) entrou em promoção.
-- Baixar o preço de R$ 499,90 para R$ 449,90.
UPDATE Produto
SET preco = 449.90
WHERE id = 3;


-- Cenário 2: Recursos Humanos (Promoção)
-- Objetivo: A funcionária 'Maria Oliveira' (ID 2) foi promovida
-- de 'Vendedora (Caixa)' para 'Gerente de Vendas'.
UPDATE Funcionario
SET cargo = 'Gerente de Vendas'
WHERE id = 2;


-- Cenário 3: Correção Cadastral (Cliente)
-- Objetivo: O cliente 'Bruno Costa' (ID 2) informou
-- um novo e-mail de contato.
UPDATE Cliente
SET email = 'bruno.costa.novo@email.com'
WHERE id = 2;