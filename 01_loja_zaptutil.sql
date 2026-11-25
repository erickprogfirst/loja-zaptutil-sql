CREATE DATABASE IF NOT EXISTS zaptutil_estudo;
USE zaptutil_estudo;  -- a partir daqui, tudo acontece dentro deste schema

-- CLIENTES: quem compra na loja
CREATE TABLE clientes (
    id            INT AUTO_INCREMENT PRIMARY KEY,  -- identificador único gerado automaticamente
    nome          VARCHAR(100) NOT NULL,           -- obrigatório
    email         VARCHAR(120) UNIQUE,             -- não repete entre clientes
    cidade        VARCHAR(60),
    uf            CHAR(2),                         -- sigla do estado
    data_cadastro DATE DEFAULT (CURRENT_DATE)      -- no MySQL o default precisa de parênteses
);

-- PRODUTOS: catálogo da loja
CREATE TABLE produtos (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    nome        VARCHAR(120) NOT NULL,
    categoria   VARCHAR(50),
    preco_venda DECIMAL(10,2) NOT NULL,            -- DECIMAL guarda dinheiro com exatidão
    custo       DECIMAL(10,2) NOT NULL,            -- permite calcular a margem
    estoque     INT DEFAULT 0
);

-- PEDIDOS: cabeçalho da compra (quem e quando)
CREATE TABLE pedidos (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    cliente_id  INT NOT NULL,
    data_pedido DATETIME DEFAULT CURRENT_TIMESTAMP, -- data e hora atuais se não informar
    status      VARCHAR(20) DEFAULT 'novo',
    FOREIGN KEY (cliente_id) REFERENCES clientes(id) -- só aceita cliente que existe
);

-- ITENS_PEDIDO: linhas da compra (o quê e quanto)
CREATE TABLE itens_pedido (
    id             INT AUTO_INCREMENT PRIMARY KEY,
    pedido_id      INT NOT NULL,
    produto_id     INT NOT NULL,
    quantidade     INT NOT NULL CHECK (quantidade > 0),  -- nunca zero ou negativo
    preco_unitario DECIMAL(10,2) NOT NULL,               -- preço no dia da venda
    FOREIGN KEY (pedido_id)  REFERENCES pedidos(id),
    FOREIGN KEY (produto_id) REFERENCES produtos(id)
);

-- Dados de exemplo
INSERT INTO clientes (nome, email, cidade, uf) VALUES ('Ana Silva', 'ana@email.com', 'Blumenau', 'SC');
INSERT INTO produtos (nome, categoria, preco_venda, custo, estoque) VALUES
  ('Mouse Gamer',      'Periféricos',   120.00,  70.00, 15),
  ('Teclado Mecânico', 'Periféricos',   250.00, 160.00, 10),
  ('SSD 1TB',          'Armazenamento', 400.00, 330.00,  8);
INSERT INTO pedidos (cliente_id) VALUES (1);
INSERT INTO itens_pedido (pedido_id, produto_id, quantidade, preco_unitario) VALUES
  (1, 1, 2, 120.00),
  (1, 2, 1, 250.00),
  (1, 3, 3, 400.00);

-- View: margem por produto (consulta salva, usada como tabela)
CREATE VIEW vw_margem_produto AS
SELECT
    p.nome,
    SUM(i.quantidade)                                   AS unidades_vendidas,
    SUM(i.quantidade * i.preco_unitario)                AS receita,
    SUM(i.quantidade * (i.preco_unitario - p.custo))    AS lucro,
    ROUND(100 * SUM(i.quantidade * (i.preco_unitario - p.custo))
          / SUM(i.quantidade * i.preco_unitario), 1)    AS margem_percentual
FROM itens_pedido i
JOIN produtos p ON p.id = i.produto_id   -- liga cada item ao seu produto
GROUP BY p.nome;

-- Resultado: do mais lucrativo para o menos
SELECT * FROM vw_margem_produto ORDER BY lucro DESC;