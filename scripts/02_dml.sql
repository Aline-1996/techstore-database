-- TechStore - Script DML (3FN)
-- Inserção de dados de exemplo respeitando a ordem das Foreign Keys

INSERT INTO categoria (id_categoria, nome_categoria) VALUES
    (1, 'Periféricos'),
    (2, 'Monitores'),
    (3, 'Armazenamento');

INSERT INTO cliente (id_cliente, nome_completo, email, telefone, data_cadastro) VALUES
    (1, 'Aline Carneiro', 'aline.carneiro@email.com', '41999990001', '2026-11-10'),
    (2, 'Lucas Mendes', 'lucas.mendes@email.com', '41999990002', '2026-11-15');

INSERT INTO produto (id_produto, id_categoria, nome_produto, preco_unitario, estoque_atual) VALUES
    (101, 1, 'Teclado Mecânico ABNT2', 289.90, 15),
    (102, 1, 'Mouse Sem Fio Ergonômico', 149.00, 25),
    (103, 2, 'Monitor Full HD 24 Polegadas', 899.00, 8),
    (104, 3, 'SSD NVMe 1TB', 420.00, 12);

INSERT INTO pedido (id_pedido, id_cliente, data_pedido, status_pedido) VALUES
    (1001, 1, '2026-12-01 10:30:00', 'Pago'),
    (1002, 2, '2026-12-05 16:15:00', 'Pendente');

INSERT INTO item_pedido (id_pedido, id_produto, quantidade, preco_venda) VALUES
    (1001, 101, 1, 289.90),
    (1001, 102, 1, 149.00),
    (1002, 104, 2, 420.00);

-- Exemplos de atualização e exclusão com filtro WHERE
UPDATE pedido
SET status_pedido = 'Enviado'
WHERE id_pedido = 1001;

DELETE FROM item_pedido
WHERE id_pedido = 1002 AND id_produto = 104;
