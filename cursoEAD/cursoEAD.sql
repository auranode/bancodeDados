DROP DATABASE IF EXISTS db_curso_da_minha_vida;

CREATE DATABASE db_curso_da_minha_vida;

USE db_curso_da_minha_vida;

CREATE TABLE tb_categorias(
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    descricao VARCHAR(255) NOT NULL
);

CREATE TABLE tb_cursos(
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    preco DECIMAL(8,2) NOT NULL,
    carga_horaria INT NOT NULL,
    nivel VARCHAR(50) NOT NULL,
    categoriaid BIGINT,
    PRIMARY KEY (id),
    FOREIGN KEY (categoriaid) REFERENCES tb_categorias (id)
);

INSERT INTO tb_categorias (nome, descricao) VALUES
("Humanas", "Cursos voltados para comunicação e desenvolvimento social"),
("Exatas", "Cursos técnicos e científicos"),
("Tecnologia", "Cursos de programação e TI"),
("Artes", "Cursos criativos e expressivos"),
("Saúde", "Cursos de bem-estar e práticas clínicas");

INSERT INTO tb_cursos (nome, preco, carga_horaria, nivel, categoriaid) VALUES
("Jornalismo Digital", 750.00, 180, "Intermediário", 1),
("Marketing Estratégico", 680.00, 120, "Avançado", 1),
("Cálculo Diferencial", 950.00, 200, "Avançado", 2),
("Java Completo", 1200.00, 220, "Intermediário", 3),
("Fotografia Profissional", 350.00, 80, "Básico", 4),
("Design Gráfico", 590.00, 100, "Intermediário", 4),
("Nutrição Esportiva", 480.00, 90, "Básico", 5),
("Jogos Digitais", 1100.00, 200, "Avançado", 3);

SELECT * FROM tb_cursos WHERE preco > 500.00;

SELECT * FROM tb_cursos WHERE preco BETWEEN 600.00 AND 1000.00;

SELECT * FROM tb_cursos WHERE nome LIKE "%J%";

SELECT * FROM tb_cursos INNER JOIN tb_categorias
ON tb_categorias.id = tb_cursos.categoriaid;

SELECT * FROM tb_cursos INNER JOIN tb_categorias
ON tb_categorias.id = tb_cursos.categoriaid
WHERE tb_categorias.nome = "Exatas";
