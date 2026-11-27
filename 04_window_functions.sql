-- Consultas com window functions. Pode rodar quantas vezes quiser.
-- Requer: 01, 02 e 03 já executados.
USE zaptutil_estudo;  -- schema de estudo

-- 1) Ranking de produtos por lucro + participação de cada um no lucro total
SELECT
    nome,
    lucro,
    RANK() OVER (ORDER BY lucro DESC) AS posicao,                    -- 1 = produto mais lucrativo
    ROUND(100 * lucro / SUM(lucro) OVER (), 1) AS participacao_pct   -- OVER () = soma de TODAS as linhas
FROM vw_margem_produto                                               -- reaproveita a view que já existe
ORDER BY posicao;

-- 2) Receita por mês e receita acumulada
-- CTE (WITH): uma "tabela temporária" com a receita de cada mês
WITH vendas_mes AS (
    SELECT
        DATE_FORMAT(p.data_pedido, '%Y-%m') AS mes,        -- formata a data como 2026-11
        SUM(i.quantidade * i.preco_unitario) AS receita     -- soma a receita do mês
    FROM pedidos p
    JOIN itens_pedido i ON i.pedido_id = p.id
    GROUP BY mes
)
SELECT
    mes,
    receita,
    SUM(receita) OVER (ORDER BY mes) AS receita_acumulada   -- soma corrida, mês a mês
FROM vendas_mes
ORDER BY mes;