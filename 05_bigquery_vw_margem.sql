-- Versão BigQuery da view de margem por produto (rodar no console do BigQuery)
-- Pré-requisito: tabelas carregadas a partir dos CSVs da pasta dados/
-- Nome completo no BigQuery: projeto.conjunto.tabela, entre crases
CREATE OR REPLACE VIEW `zaptutil-estudo.loja_zaptutil.vw_margem_produto` AS
SELECT
    p.nome,
    SUM(i.quantidade)                                AS unidades_vendidas,  -- unidades que saíram
    SUM(i.quantidade * i.preco_unitario)             AS receita,            -- quanto entrou
    SUM(i.quantidade * (i.preco_unitario - p.custo)) AS lucro,              -- receita menos custo
    ROUND(100 * SAFE_DIVIDE(                         -- SAFE_DIVIDE evita erro de divisão por zero
        SUM(i.quantidade * (i.preco_unitario - p.custo)),
        SUM(i.quantidade * i.preco_unitario)), 1)    AS margem_percentual   -- lucro como % da receita
FROM `zaptutil-estudo.loja_zaptutil.itens_pedido` i
JOIN `zaptutil-estudo.loja_zaptutil.produtos` p ON p.id = i.produto_id
GROUP BY p.nome;

-- Conferência: deve bater com o MySQL (SSD 1TB com lucro 350)
SELECT * FROM `zaptutil-estudo.loja_zaptutil.vw_margem_produto` ORDER BY lucro DESC;