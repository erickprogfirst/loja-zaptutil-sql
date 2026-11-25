USE zaptutil_estudo;  -- schema de estudo

-- 1) Tabela de categorias: cada nome existe uma única vez
CREATE TABLE categorias (
    id   INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL UNIQUE
);

-- 2) Preenche categorias com os nomes já existentes em produtos
INSERT INTO categorias (nome)
SELECT DISTINCT categoria FROM produtos WHERE categoria IS NOT NULL;

-- 3) Coluna nova em produtos para apontar para a categoria
ALTER TABLE produtos ADD COLUMN categoria_id INT;

-- 4) Liga cada produto à sua categoria (desliga a trava só durante o UPDATE)
SET SQL_SAFE_UPDATES = 0;
UPDATE produtos p
JOIN categorias c ON c.nome = p.categoria
SET p.categoria_id = c.id;
SET SQL_SAFE_UPDATES = 1;

-- 5) Cria a chave estrangeira e remove a coluna de texto antiga
ALTER TABLE produtos
    ADD FOREIGN KEY (categoria_id) REFERENCES categorias(id),
    DROP COLUMN categoria;

-- 6) Conferência
SELECT p.nome, c.nome AS categoria
FROM produtos p
JOIN categorias c ON c.id = p.categoria_id;