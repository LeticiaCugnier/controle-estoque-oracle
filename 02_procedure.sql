CREATE OR REPLACE PROCEDURE registrar_movimentacao (
  p_produto_id IN NUMBER,
  p_tipo IN VARCHAR2,
  p_quantidade IN NUMBER,
  p_observacao IN VARCHAR2 DEFAULT NULL
) AS
  v_estoque NUMBER;
BEGIN
  IF p_quantidade <= 0 THEN
    RAISE_APPLICATION_ERROR(-20001, 'Quantidade deve ser maior que zero.');
  END IF;
  IF p_tipo NOT IN ('ENTRADA','SAIDA') THEN
    RAISE_APPLICATION_ERROR(-20002, 'Tipo deve ser ENTRADA ou SAIDA.');
  END IF;

  SELECT estoque_atual INTO v_estoque
    FROM produtos WHERE id = p_produto_id FOR UPDATE;

  IF p_tipo = 'SAIDA' AND v_estoque < p_quantidade THEN
    RAISE_APPLICATION_ERROR(-20004,
      'Saldo insuficiente. Estoque atual: ' || v_estoque);
  END IF;

  INSERT INTO movimentacoes (produto_id, tipo, quantidade, observacao)
  VALUES (p_produto_id, p_tipo, p_quantidade, p_observacao);

  UPDATE produtos
     SET estoque_atual = estoque_atual +
         CASE WHEN p_tipo = 'ENTRADA' THEN p_quantidade ELSE -p_quantidade END
   WHERE id = p_produto_id;

  COMMIT;
EXCEPTION
  WHEN NO_DATA_FOUND THEN
    RAISE_APPLICATION_ERROR(-20003, 'Produto não encontrado.');
END;
/
