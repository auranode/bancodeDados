CREATE DATABASE db_escola;
USE db_escola;

CREATE TABLE tb_estudantes (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    rg VARCHAR(20),
    data_nascimento DATE,
    turma VARCHAR(10),
    nota DECIMAL(3,1), 
    PRIMARY KEY (id)
);

INSERT INTO tb_estudantes(nome, rg, data_nascimento, turma, nota)
VALUE
("Monica Souza", 1234567890, "2003-12-15", "6A", 8.0),
("Victor Moura", 2345678910, "2003-04-02", "7B", 5.0),
("William Wonder", 3456789120, "2003-01-30", "6A", 10.0),
("Fiona Muller", 4567891230, "2003-11-09", "8C", 9.7),
("Carlos Barros", 5678912340, "2003-05-28", "7B", 7.6),
("Fred Kong", 6789123450, "2003-09-03", "8C", 2.9),
("Elizabete Ganzo", 7891234560, "2003-03-21", "6A", 6.9),
("Carlos Magnum", 8912345670, "2003-05-15", "7B", 8.3);

SELECT * FROM tb_estudantes;

SELECT * FROM tb_estudantes WHERE nota > 7.0;


SELECT * FROM tb_estudantes WHERE nota < 7.0;


UPDATE tb_estudantes SET nota = 6.5, turma = "7A" WHERE id = 2;


SELECT * FROM tb_estudantes WHERE id = 2;