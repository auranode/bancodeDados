DROP DATABASE IF EXISTS db_ecommerce; 
CREATE DATABASE db_ecommerce;
USE db_ecommerce;

CREATE TABLE tb_produtos(
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    categoria VARCHAR(50),
    cor VARCHAR(20),
    quantidade INT NOT NULL,
    preco DECIMAL(8,2) NOT NULL,
    PRIMARY KEY (id)
);

INSERT INTO tb_produtos(nome, categoria, cor, quantidade, preco)
VALUES
("Viola", "Cordas", "Madeira", 30, 200.00),
("Piano", "Cordas", "Preto", 4, 15000.00),
("Flauta", "Sopro", "Branco", 29, 49.90),
("Bateria", "Percurssao", "Cinza", 3, 6995.00),
("Saxofone", "Sopro", "Única", 8, 798.00),
("Baixo", "Cordas", "Azul", 13, 2995.00),
("Guitarra", "Cordas", "Preto", 22, 1199.00),
("Cuica", "Sopro", "Madeira", 11, 130.00);

SELECT * FROM tb_produtos;

SELECT * FROM tb_produtos WHERE preco > 500.00;

SELECT * FROM tb_produtos WHERE preco < 500.00;

UPDATE tb_produtos SET preco = 15500.00 WHERE id = 2;


