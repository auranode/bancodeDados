DROP DATABASE IF EXISTS db_farmacia_bem_estar;

CREATE DATABASE db_farmacia_bem_estar;

USE db_farmacia_bem_estar;

CREATE TABLE tb_categorias(
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    descricao VARCHAR(255) NOT NULL
);

CREATE TABLE tb_produtos(
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    preco DECIMAL(6,2) NOT NULL,
    fabricante VARCHAR(255) NOT NULL,
    quantidade INT NOT NULL,
    categoriaid BIGINT,
    PRIMARY KEY (id),
    FOREIGN KEY (categoriaid) REFERENCES tb_categorias (id)
);

INSERT INTO tb_categorias (nome, descricao) VALUES
("Farmácia", "Fármacos, remédios e pomadas"),
("Perfumaria", "Produtos de higiene e beleza"),
("Dermocosméticos", "Produtos para tratamento estético e pele"),
("Vitaminas", "Suplementos vitamínicos e minerais"),
("Infantil", "Produtos para cuidados infantis");

INSERT INTO tb_produtos (nome, preco, fabricante, quantidade, categoriaid) VALUES
("Dipirona", 12.90, "Neo Química", 300, 1),
("Amoxicilina", 45.00, "EMS", 150, 1),
("Pomada Nebacetin", 32.00, "Takeda", 100, 1),
("Shampoo Anticaspa", 55.90, "Clear", 200, 2),
("Creme Hidratante", 29.90, "Nivea", 180, 2),
("Protetor Solar FPS 50", 89.00, "La Roche-Posay", 90, 3),
("Vitamina C", 75.00, "Sundown", 140, 4),
("Talco Infantil", 17.50, "Granado", 120, 5);

SELECT * FROM tb_produtos WHERE preco > 50.00;

SELECT * FROM tb_produtos WHERE preco BETWEEN 5.00 AND 60.00;

SELECT * FROM tb_produtos WHERE nome LIKE "%C%";

SELECT * FROM tb_produtos INNER JOIN tb_categorias
ON tb_categorias.id = tb_produtos.categoriaid;

SELECT * FROM tb_produtos INNER JOIN tb_categorias
ON tb_categorias.id = tb_produtos.categoriaid
WHERE tb_categorias.nome = "Perfumaria";
