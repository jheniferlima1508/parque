CREATE DATABASE parque;
USE parque;

CREATE TABLE cliente(
id INT PRIMARY KEY ,

nome VARCHAR(100),

idade INT,
);
 SELECT*FROM cliente;

 INSERT INTO cliente(id,nome,idade)
 VALUES('1','JHENIFER LIMA','20');

CREATE TABLE brinquedo(
id INT PRIMARY KEY,
nome VARCHAR(100),
altura_mínima INT,
preço DECIMAL(20,0)
);

SELECT*FROM brinquedo;

INSERT INTO brinquedo(id,nome,altura_mínima,preço)
 VALUES('2','Montanha-Russa','140','1500'),
('3','Roda-Gigante','100', '1000'),
('4', 'Carrinho de Bate-Bate', '110', '1200'),
('5' ,'Barco Viking' ,'130', '1400'),
('6', 'Castelo do Terror', '120', '1300')


DROP TABLE funcionários;

CREATE TABLE comidas(
id INT PRIMARY KEY,

nome VARCHAR(100),

preço DECIMAL(20,0)
);

SELECT*FROM comidas;

INSERT INTO comidas(id,nome,preço)
 VALUES('7', 'Pipoca', '6'),
('8', 'Algodão-Doce', '5'),
('9', 'Cachorro-Quente', '8'),
('10', 'Hambúrguer', '12'),
('11','Refrigerante', '5'),
('12','Sorvete', '7')


CREATE TABLE funcionários(
id INT PRIMARY KEY,

nome VARCHAR(100),

salário DECIMAL(20,0)
);
 
SELECT*FROM funcionários;

DROP TABLE funcionário;

INSERT INTO funcionários(id,nome,salário)
 VALUES('13', 'Ana Paula', '220000'),
('14','Marcos Vinícius', '250000'),
('15','Fernanda Lima', '230000'),
('16', 'João Pedro', '210000'),
('17', 'Luana Martins','240000'),
('18', 'Rafael Oliveira', '220000'),
('19', 'Carla Souza', '230000'),
('20', 'Diego Almeida', '260000'),
('21', 'Bruna Ferreira', '250000'),
('22', 'Eduardo Silva', '210000'),
('23', 'Tatiane Rocha', '235000')

 CREATE TABLE Cliente_Brinquedo (
id INT PRIMARY KEY,
cliente_id INT,
brinquedo_id INT,
FOREIGN KEY (cliente_id) REFERENCES cliente(id),
FOREIGN KEY (brinquedo_id) REFERENCES brinquedo(id)
);

SELECT*FROM Cliente_Brinquedo;
DROP TABLE Cliente_Brinquedo;

CREATE TABLE Cliente_Comida (
cliente_id INT,
comida_id INT,
quantidade INT,
FOREIGN KEY (cliente_id) REFERENCES cliente(id),
FOREIGN KEY (comida_id) REFERENCES Comidas(id)
);

SELECT*FROM Cliente_Comida;

CREATE TABLE Funcionarios_Brinquedo (
funcionarios_id INT,
brinquedo_id INT,
FOREIGN KEY (funcionarios_id) REFERENCES funcionários(id),
FOREIGN KEY (brinquedo_id) REFERENCES brinquedo(id)
);

SELECT*FROM Funcionarios_Brinquedo;

CREATE TABLE Funcionarios_Comida (
Funcionarios_id INT,
comida_id INT,
FOREIGN KEY (Funcionarios_id) REFERENCES funcionários(id),
FOREIGN KEY (comida_id) REFERENCES Comidas(id)
);

SELECT*FROM Funcionarios_Comida;
