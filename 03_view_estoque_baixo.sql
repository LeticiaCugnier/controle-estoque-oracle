CREATE OR REPLACE VIEW vw_estoque_baixo AS
SELECT id, nome, sku, preco, estoque_atual, estoque_minimo,
       (estoque_minimo - estoque_atual) AS faltam
  FROM produtos
 WHERE estoque_atual <= estoque_minimo;
