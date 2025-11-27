DROP DATABASE IF EXISTS db_ecommerce; 
DROP DATABASE IF EXISTS db_rh;
CREATE DATABASE db_rh;
USE db_rh;

CREATE TABLE tb_colaboradores(
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    cargo VARCHAR(100),
    departamento VARCHAR(100),
    salario DECIMAL(10,2) NOT NULL,
    data_admissao DATE,
    PRIMARY KEY (id)
);

INSERT INTO tb_colaboradores(nome, cargo, departamento, salario, data_admissao)
VALUES
("Ana Silva", "Analista de Marketing", "Marketing", 3500.00, "2021-04-15"),
("Bruno Santos", "Assistente Administrativo", "Administrativo", 1800.00, "2022-01-10"),
("Carla Souza", "Desenvolvedora Front-End", "TI", 5200.00, "2020-09-05"),
("Diego Rocha", "Auxiliar de Limpeza", "Serviços Gerais", 1450.00, "2023-02-20"),
("Fernanda Lima", "Gerente Financeiro", "Financeiro", 7800.00, "2019-11-01");

SELECT * FROM tb_colaboradores;

SELECT * FROM tb_colaboradores WHERE salario > 2000.00;

SELECT * FROM tb_colaboradores WHERE salario < 2000.00;

UPDATE tb_colaboradores SET salario = 2000.00 WHERE id = 2;
