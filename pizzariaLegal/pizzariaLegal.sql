DROP DATABASE IF EXISTS db_pizzaria_legal;
CREATE DATABASE db_pizzaria_legal;

USE db_pizzaria_legal;

CREATE TABLE tb_categorias(
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    tipo VARCHAR(255) NOT NULL
);

SELECT * FROM tb_categorias;

INSERT INTO tb_categorias (nome, tipo) VALUES
("Tradicional", "Salgada"),
("Especial", "Salgada"),
("Premium", "Salgada"),
("Doce Tradicional", "Doce"),
("Doce Especial", "Doce");

SELECT * FROM tb_categorias;

CREATE TABLE tb_pizzas(
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    tamanho VARCHAR(50) NOT NULL,
    borda VARCHAR(50),
    preco DECIMAL(6,2) NOT NULL,
    categoriaid BIGINT,
    FOREIGN KEY (categoriaid) REFERENCES tb_categorias(id)
);

SELECT * FROM tb_pizzas;

INSERT INTO tb_pizzas (nome, tamanho, borda, preco, categoriaid) VALUES
("Mussarela", "Grande", "Tradicional", 45.00, 1),
("Calabresa", "Grande", "Catupiry", 48.00, 1),
("Frango com Catupiry", "Média", "Catupiry", 55.00, 2),
("Portuguesa", "Grande", "Cheddar", 62.00, 2),
("Margherita", "Grande", "Tradicional", 58.00, 3),
("Chocolate", "Grande", "Chocolate", 39.90, 4),
("Morango com Nutella", "Grande", "Chocolate", 72.00, 5),
("M&M", "Média", "Chocolate", 60.00, 4);

SELECT * FROM tb_pizzas ORDER BY nome ASC;

SELECT * FROM tb_pizzas WHERE preco > 45.00;

SELECT * FROM tb_pizzas WHERE preco BETWEEN 50.00 AND 100.00;

SELECT * FROM tb_pizzas WHERE nome LIKE "%m%";

SELECT tb_pizzas.nome, tb_pizzas.preco, tb_categorias.nome AS categoria, tb_categorias.tipo
FROM tb_pizzas INNER JOIN tb_categorias
ON tb_categorias.id = tb_pizzas.categoriaid;

SELECT tb_pizzas.nome, tb_pizzas.preco, tb_categorias.nome AS categoria
FROM tb_pizzas INNER JOIN tb_categorias
ON tb_categorias.id = tb_pizzas.categoriaid
WHERE tb_categorias.tipo = "Doce";
