-- ATENÇÃO: rodar apenas UMA vez, depois de 01 e 02. Rodar de novo duplica os dados.
USE zaptutil_estudo;  -- schema de estudo

-- Mais clientes
INSERT INTO clientes (nome, email, cidade, uf) VALUES
  ('Bruno Costa', 'bruno@email.com', 'Joinville', 'SC'),
  ('Carla Souza', 'carla@email.com', 'Curitiba',  'PR');

-- Mais produtos (categoria_id 1 = Periféricos, 2 = Armazenamento)
INSERT INTO produtos (nome, preco_venda, custo, estoque, categoria_id) VALUES
  ('Headset Gamer',  300.00, 190.00, 12, 1),
  ('HD Externo 2TB', 450.00, 360.00,  6, 2);

-- Mais pedidos, com datas diferentes para analisar por mês
INSERT INTO pedidos (cliente_id, data_pedido) VALUES
  (2, '2026-10-05 10:00:00'),
  (3, '2026-10-20 15:30:00'),
  (2, '2026-11-10 09:15:00'),
  (1, '2026-11-18 18:40:00');

-- Itens desses pedidos
INSERT INTO itens_pedido (pedido_id, produto_id, quantidade, preco_unitario) VALUES
  (2, 4, 2, 300.00),
  (2, 1, 1, 120.00),
  (3, 5, 1, 450.00),
  (3, 3, 2, 400.00),
  (4, 2, 2, 250.00),
  (4, 4, 1, 300.00),
  (5, 1, 3, 120.00);

-- Conferência: deve mostrar 10
SELECT COUNT(*) AS total_itens FROM itens_pedido;