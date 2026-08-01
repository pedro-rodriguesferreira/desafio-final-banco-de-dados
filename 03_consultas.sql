-- ========================================================
-- Rota Norte Logística — Bateria de 10 consultas práticas
-- Rodar APÓS o 01_ddl_schema.sql e o 02_dml_dados.sql
-- ========================================================

-- 1) Pedidos de maior valor (filtro + ORDER BY)
SELECT id_pedido, data_pedido, valor_total
FROM pedido
WHERE valor_total > 1000
ORDER BY valor_total DESC;

-- 2) Clientes de cidades-alvo (filtro IN)
SELECT nome, cidade
FROM cliente
WHERE cidade IN ('Recife', 'Olinda');

-- 3) Cotações de frete "camarada" (filtro BETWEEN)
SELECT id_pedido, id_transportadora, valor_frete, prazo_dias
FROM cotacao
WHERE valor_frete BETWEEN 50 AND 200
ORDER BY valor_frete;

-- 4) Pedidos ainda sem cotação (LEFT JOIN + IS NULL)
SELECT p.id_pedido, p.data_pedido, c.id_transportadora
FROM pedido p
LEFT JOIN cotacao c ON c.id_pedido = p.id_pedido
WHERE c.id_pedido IS NULL;

-- 5) Desempenho de frete por transportadora (agregação + GROUP BY)
SELECT
    t.razao_social,
    COUNT(*)                    AS qtd_cotacoes,
    ROUND(AVG(c.valor_frete),2) AS frete_medio,
    MIN(c.valor_frete)          AS menor_frete
FROM cotacao c
JOIN transportadora t ON t.id_transportadora = c.id_transportadora
GROUP BY t.razao_social
ORDER BY qtd_cotacoes DESC;

-- 6) Cobertura de região, mesmo as vazias (LEFT JOIN + GROUP BY, NULL visível)
SELECT
    r.nome AS regiao,
    COUNT(ar.id_transportadora) AS qtd_transportadoras
FROM regiao r
LEFT JOIN atende_regiao ar ON ar.id_regiao = r.id_regiao
GROUP BY r.nome
ORDER BY qtd_transportadoras DESC;

-- 7) Ficha completa da entrega (JOIN múltiplo)
SELECT
    cl.nome            AS cliente,
    t.razao_social      AS transportadora,
    m.nome              AS motorista,
    e.status,
    e.data_entrega
FROM entrega e
JOIN pedido p         ON p.id_pedido = e.id_pedido
JOIN cliente cl        ON cl.id_cliente = p.id_cliente
JOIN transportadora t  ON t.id_transportadora = e.id_transportadora
JOIN motorista m        ON m.id_motorista = e.id_motorista
ORDER BY e.data_entrega;

-- 8) Transportadora mais barata em média (CTE)
WITH frete_medio_transp AS (
    SELECT
        t.id_transportadora,
        t.razao_social,
        ROUND(AVG(c.valor_frete),2) AS frete_medio
    FROM cotacao c
    JOIN transportadora t ON t.id_transportadora = c.id_transportadora
    GROUP BY t.id_transportadora, t.razao_social
)
SELECT *
FROM frete_medio_transp
ORDER BY frete_medio ASC
LIMIT 1;

-- 9) Ranking de cotações por pedido (Window Function)
SELECT
    id_pedido,
    id_transportadora,
    valor_frete,
    RANK() OVER (PARTITION BY id_pedido ORDER BY valor_frete ASC) AS posicao
FROM cotacao
ORDER BY id_pedido, posicao;

-- 10) Cotação vencedora de cada pedido (CTE + Window Function)
WITH ranking_cotacoes AS (
    SELECT
        id_pedido,
        id_transportadora,
        valor_frete,
        prazo_dias,
        ROW_NUMBER() OVER (PARTITION BY id_pedido ORDER BY valor_frete ASC) AS rn
    FROM cotacao
)
SELECT id_pedido, id_transportadora, valor_frete, prazo_dias
FROM ranking_cotacoes
WHERE rn = 1
ORDER BY id_pedido;
