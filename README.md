# Loja ZaptUtil: modelagem e análise em SQL

Projeto de estudo em banco de dados para uma loja fictícia de informática (periféricos e armazenamento), feito em **MySQL**, com dashboard em **Power BI** e migração para **BigQuery**.

## O que o projeto mostra
- Modelagem relacional com chaves primárias e estrangeiras
- Normalização até a 3FN (categorias separadas de produtos)
- Consultas com `JOIN`, `GROUP BY` e funções de agregação
- View com análise de **lucro e margem por produto**
- Window functions: ranking de produtos (`RANK`), participação no lucro total e receita acumulada por mês (`SUM() OVER`)
- CTE (`WITH`) para organizar consultas em etapas
- Dashboard no Power BI conectado ao MySQL, com medidas em DAX

## Modelo de dados
- `clientes` 1:N `pedidos`
- `pedidos` 1:N `itens_pedido`
- `produtos` 1:N `itens_pedido`
- `categorias` 1:N `produtos`

## Resultado: margem por produto
![Margem por produto](imagens/margem_por_produto.png)

Insight: o SSD 1TB tem a maior receita, mas a menor margem (17,5%).

## Dashboard no Power BI
![Dashboard Power BI](imagens/dashboard_powerbi.png)

Painel conectado ao MySQL com medidas em DAX (Receita, Lucro, Margem %), filtro por categoria e evolução mensal da receita. Arquivo: `dashboard_loja.pbix`.

## Como executar
1. Rode `01_loja_zaptutil.sql` (schema, tabelas, dados e view).
2. Rode `02_normalizacao.sql` **uma única vez**.
3. Rode `03_dados_extras.sql` **uma única vez**.
4. Rode `04_window_functions.sql` quantas vezes quiser.
5. Para o dashboard, abra `dashboard_loja.pbix` no Power BI Desktop e aponte a conexão para o seu MySQL local (`localhost:3306`, banco `zaptutil_estudo`).
6. Para o BigQuery, carregue os CSVs da pasta `dados/` em um conjunto de dados e rode `05_bigquery_vw_margem.sql`.

## Migração para BigQuery (Google Cloud)
Os dados foram exportados do MySQL em CSV (pasta `dados/`) e carregados no BigQuery (modo Sandbox, sem custo). A view `vw_margem_produto` foi recriada em `05_bigquery_vw_margem.sql` e o resultado bate com o do MySQL.

| | MySQL | BigQuery |
|---|---|---|
| Escolher o banco | `USE banco;` | nome completo `projeto.conjunto.tabela` entre crases |
| Chaves primária e estrangeira | impostas pelo banco | não impostas na carga por CSV; colunas aceitam vazio (NULLABLE) |
| Como os dados entram | `INSERT` e scripts | carga de arquivos (CSV) |

## Próximos passos
- Conectar o painel ao BigQuery (Power BI ou Looker Studio)
- Consultas com window functions no BigQuery

## Autor
Erickson Fernandes, Blumenau/SC. Estudante de Banco de Dados, com 4 anos de experiência em rotinas fiscais e contábeis, em transição para análise de dados.