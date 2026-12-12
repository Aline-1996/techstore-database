
-- TechStore - Script DQL (3FN)
-- Consultas e relatórios relacionais

-- 1. Listar produtos com o respectivo nome da categoria
SELECT
    p.id_produto,
    p.nome_produto,
    c.nome_categoria,
    p.preco_unitario,
    p.estoque_atual
FROM produto p
INNER JOIN categoria c
    ON p.id_categoria = c.id_categoria
ORDER BY p.id_produto;

-- 2. Listar pedidos com nome do cliente e status
SELECT
    pe.id_pedido,
    pe.data_pedido,
    cl.nome_completo AS cliente,
    pe.status_pedido
FROM pedido pe
INNER JOIN cliente cl
    ON pe.id_cliente = cl.id_cliente
ORDER BY pe.data_pedido DESC;

-- 3. Detalhar os itens de cada pedido com valor total por item
SELECT
    pe.id_pedido,
    cl.nome_completo AS cliente,
    pr.nome_produto,
    ip.quantidade,
    ip.preco_venda,
    (ip.quantidade * ip.preco_venda) AS subtotal_item
FROM item_pedido ip
INNER JOIN pedido pe
    ON ip.id_pedido = pe.id_pedido
INNER JOIN cliente cl
    ON pe.id_cliente = cl.id_cliente
INNER JOIN produto pr
    ON ip.id_produto = pr.id_produto
ORDER BY pe.id_pedido, pr.nome_produto;

-- 4. Consultar total gasto por pedido
SELECT
    pe.id_pedido,
    cl.nome_completo AS cliente,
    SUM(ip.quantidade * ip.preco_venda) AS total_pedido
FROM pedido pe
INNER JOIN cliente cl
    ON pe.id_cliente = cl.id_cliente
INNER JOIN item_pedido ip
    ON pe.id_pedido = ip.id_pedido
GROUP BY pe.id_pedido, cl.nome_completo
ORDER BY total_pedido DESC;
