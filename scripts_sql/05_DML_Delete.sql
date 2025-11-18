/* =====================================================
 DELEÇÃO DE DADOS (DELETE) E TESTE DE INTEGRIDADE
=====================================================
*/

-- Cenário 1: Testando ON DELETE SET NULL
-- Objetivo: O 'Console Nintendo Switch OLED' (ID 5) é fornecido
-- pelo 'Nintendo of America' (ID 3). Vamos demitir este fornecedor.
-- Impacto Esperado: O 'Fornecedor' (ID 3) será deletado. Na tabela 'Produto',
-- o 'produto_id' 5 terá seu 'fornecedor_id' atualizado para NULL.
DELETE FROM Fornecedor
WHERE id = 3;


-- Cenário 2: Testando ON DELETE RESTRICT (FALHA ESPERADA)
-- Objetivo: Tentar deletar o produto 'God of War Ragnarok' (ID 1).
-- Impacto Esperado: O banco de dados deve REJEITAR esta operação.
-- Justificativa: Este produto (ID 1) existe na tabela 'Item_Venda' (na Venda 1).
-- Nossa regra "ON DELETE RESTRICT" protege o histórico de vendas.
DELETE FROM Produto
WHERE id = 1;

-- (Após executar o comando acima, você verá um erro de violação de chave estrangeira,
-- o que prova que a regra de negócio está funcionando!)


-- Cenário 3: Testando ON DELETE CASCADE
-- Objetivo: Deletar a Venda nº 3 (compra anônima do 'Elden Ring').
-- Impacto Esperado: A 'Venda' (ID 3) será deletada. Automaticamente,
-- o registro correspondente na tabela 'Item_Venda' (que liga a Venda 3
-- ao Produto 4) também será deletado.
DELETE FROM Venda
WHERE id = 3;