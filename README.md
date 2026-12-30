# Controle de Estoque — Oracle APEX / PL/SQL

Mini projeto de estoque feito por Letícia Cúgnier no Oracle APEX, para mostrar habilidades em Oracle PL/SQL, SQL e modelagem de dados.

## O que tem

- **PRODUTOS** — nome, SKU único, preço, estoque atual e mínimo
- **MOVIMENTACOES** — entradas e saídas ligadas ao produto
- **PEDIDOS** — vendas ligadas ao produto, com status
- **registrar_movimentacao** — procedure PL/SQL que valida saldo, grava a movimentação e atualiza o estoque
- **vw_estoque_baixo** — relatório de produtos abaixo do mínimo
- Aplicação **Controle de Estoque** no Oracle APEX, com telas de produtos, movimentações e pedidos

## Como rodar

1. Rode `01_tabelas.sql`
2. Rode `02_procedure.sql`
3. Rode `03_view_estoque_baixo.sql`
4. Teste: `SELECT * FROM vw_estoque_baixo;`
