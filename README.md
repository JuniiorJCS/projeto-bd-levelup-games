# 🚀 Projeto de Banco de Dados: "Level Up Games"

Este repositório documenta o projeto final da disciplina de Modelagem de Banco de Dados, cobrindo todo o ciclo de vida do design e implementação de um banco de dados relacional para um minimundo de uma loja de videogames.

**Autor:** Everaldo Cosmo dos Santos Junior

---

## 1. O Minimundo: "Level Up Games"

O "Level Up Games" é um sistema de gestão para uma loja física de jogos e consoles. Seu propósito é centralizar o controle de estoque de produtos (jogos, consoles, acessórios), agilizar o processo de venda no caixa (PDV) e gerenciar um cadastro de clientes para fins de fidelização.

### Objetivos Principais
* **Gerenciar** o inventário de produtos.
* **Facilitar** o registro de vendas no ponto de venda (PDV).
* **Otimizar** o relacionamento com o cliente através de um histórico de compras.

### Ferramentas Utilizadas
* **Modelagem Lógica:** `dbdiagram.io`
* **SGBD (Banco de Dados):** PostgreSQL (v. 18.1)
* **Ferramenta de Admin:** PGAdmin 4

---

## 2. Modelo Lógico Final (Normalizado em 3FN)

O modelo foi projetado para estar em conformidade com a Terceira Forma Normal (3FN), garantindo a eliminação de redundâncias e a integridade dos dados.

**Decisões Chave de Modelagem:**
* **Resolução N:N:** O relacionamento Muitos-para-Muitos entre `Venda` e `Produto` foi resolvido pela entidade associativa `Item_Venda`.
* **Integridade Histórica:** A tabela `Item_Venda` armazena o `preco_unitario` no momento da transação, garantindo que o histórico financeiro permaneça correto mesmo que os preços dos produtos mudem.
* **Integridade Referencial:** Foram aplicadas regras de `ON DELETE` (CASCADE, RESTRICT, SET NULL) para proteger os relacionamentos entre as tabelas.

### Diagrama Lógico
![Modelo Lógico do Banco de Dados](diagramas/imagem_do_diagrama.png)

---

## 3. ⚙️ Instruções de Execução e Scripts SQL

Para recriar este projeto, siga os passos abaixo. Os scripts estão localizados na pasta `/scripts_sql/`.

### Pré-requisitos
* Um servidor PostgreSQL instalado (v. 16 ou compatível).
* Uma ferramenta de administração (como o **PGAdmin**).

### Passo 1: Criação do Banco e Tabelas (DDL)

1.  Abra o PGAdmin e conecte-se ao seu servidor (ex: `postgres`).
2.  Abra uma "Query Tool".
3.  Execute **apenas** a seção de criação de banco do script `01_DDL_Criacao.sql` (linhas 1-24) para criar o banco `levelup_games`.
4.  **IMPORTANTE:** Desconecte e reconecte ao servidor, mas desta vez selecionando `levelup_games` como o banco de dados padrão.
5.  Abra uma nova "Query Tool" (agora conectada a `levelup_games`).
6.  Execute o **restante** do script `01_DDL_Criacao.sql` (da linha 25 em diante) para criar todas as 7 tabelas (`Categoria`, `Produto`, `Venda`, etc.).

### Passo 2: Povoamento do Banco (DML - Insert)

1.  Na mesma "Query Tool" (conectada a `levelup_games`), execute o script completo `02_DML_Insert.sql`.
2.  Isso irá povoar as tabelas com dados de exemplo para categorias, fornecedores, produtos, clientes, funcionários e vendas.

### Passo 3: Consultas (DML - Select)

1.  Execute o script `03_DML_Select.sql` para realizar 5 consultas diferentes, incluindo `JOINs`, `WHERE`, `GROUP BY` e `ORDER BY` para extrair informações úteis dos dados.

### Passo 4: Manipulação (DML - Update/Delete)

1.  Execute o script `04_DML_Update_Delete.sql` para testar as regras de manipulação e integridade referencial.
2.  **Nota:** É esperado que o comando `DELETE FROM Produto WHERE id = 1;` **falhe**. Isso é uma prova de que a restrição `ON DELETE RESTRICT` está funcionando corretamente, protegendo o histórico de vendas.

---

## 4. 📚 Documentação Adicional

* A **apresentação de slides** completa do projeto (do conceito à 3FN) está disponível em: `/apresentacao/Apresentacao_Final.pdf`.
* Os relatórios das Sprints 1, 2 e 3 (análise de 1FN, 2FN, 3FN, etc.) foram consolidados no documento de apresentação.