# Loja ZaptUtil: modelagem e análise em SQL

Projeto de estudo em banco de dados para uma loja fictícia de informática (periféricos e armazenamento), feito em **MySQL**.

## O que o projeto mostra
- Modelagem relacional com chaves primárias e estrangeiras
- Normalização até a 3FN (categorias separadas de produtos)
- Consultas com `JOIN`, `GROUP BY` e funções de agregação
- View com análise de **lucro e margem por produto**
- Window functions: ranking de produtos (`RANK`), participação no lucro total e receita acumulada por mês (`SUM() OVER`)
- CTE (`WITH`) para organizar consultas em etapas

## Modelo de dados
- `clientes` 1:N `pedidos`
- `pedidos` 1:N `itens_pedido`
- `produtos` 1:N `itens_pedido`
- `categorias` 1:N `produtos`

## Resultado: margem por produto
![Margem por produto](imagens/margem_por_produto.png)

Insight: o SSD 1TB tem a maior receita, mas a menor margem (17,5%).

## Como executar
1. Rode `01_loja_zaptutil.sql` (schema, tabelas, dados e view).
2. Rode `02_normalizacao.sql` **uma única vez**.
3. Rode `03_dados_extras.sql` **uma única vez**.
4. Rode `04_window_functions.sql` quantas vezes quiser.

## Próximos passos
- Dashboard no Power BI conectado ao MySQL
- Migração dos dados para BigQuery

## Autor
Erickson Fernandes, Blumenau/SC. Estudante de Banco de Dados, com 4 anos de experiência em rotinas fiscais e contábeis, em transição para análise de dados.