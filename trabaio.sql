-- questao 1 criando database
CREATE DATABASE ProvaA1;
USE ProvaA1;
-- questao 2 criando tabelas
CREATE TABLE Marca(
 ID INT PRIMARY KEY AUTO_INCREMENT,
 Nome VARCHAR(40)
);
CREATE TABLE Carro(
 Placa VARCHAR(40) PRIMARY KEY,
 MarcaId INT,
 Descricao VARCHAR(40),
 FOREIGN KEY (MarcaId) REFERENCES Marca(ID)
);
CREATE TABLE Permanencia(
 ID INT PRIMARY KEY AUTO_INCREMENT,
 CarroPlaca VARCHAR(40),
 Entrada DATETIME,
 Saida DATETIME,
 ValorPago DECIMAL(10,2),
 FOREIGN KEY (CarroPlaca) REFERENCES Carro(Placa)
);
-- questao 3 inserindo valores
INSERT INTO Marca(Nome) VALUES
('FIAT'),
('Volkswagen');
INSERT INTO Carro(Placa, MarcaId, Descricao) VALUES
('ABC1234', 1, 'Argo'),
('DEF5678', 1, 'Palio'),
('GHI4321', 2, 'Gol'),
('JKL9999', 2, 'Polo');
INSERT INTO Permanencia(CarroPlaca, Entrada, Saida, ValorPago) VALUES
('ABC1234', '2022-10-14 12:00', '2022-10-14 12:50', 11.00),
('DEF5678', '2022-10-14 09:00', '2022-10-14 10:00', 11.00),
('GHI4321', '2023-10-14 08:30', '2023-10-14 18:00', 20.00),
('GHI4321', '2023-10-16 08:40', '2023-10-16 18:15', 20.00),
('DEF5678', '2023-10-20 09:30', '2023-10-20 10:30', 12.00),
('ABC1234', '2023-11-20 12:10', '2023-11-20 13:00', 12.00);
-- questao 4 mudar marca do polo pra fiat
UPDATE Carro
SET MarcaId = 1
WHERE Placa = 'JKL9999';
-- questao 5 mostrar todos os carros
SELECT *
FROM Carro;
-- questao 6 mostrar as placas e descricao e ordenar por descricao
SELECT Descricao, Placa
FROM Carro
ORDER BY Descricao;
-- qestao 7 mostrar nome da marca sendo o nome na tabela como Marca somente, descricao e placa no msm comando
SELECT m.Nome AS Marca, c.Descricao, c.Placa
FROM Carro c
JOIN Marca m ON c.MarcaId = m.ID;
-- questao 8 mostrar a placa dos carros que nao tiveram permanencia alguma
SELECT c.Placa
FROM Carro c
LEFT JOIN Permanencia p ON p.CarroPlaca = c.Placa
WHERE p.ID IS NULL;
-- questao 9 mostrar a descricao e a placa e mostrar qnts vezeso carro ENTROU (e saiu obvio) no estacionamento
SELECT c.Descricao, c.Placa, COUNT(p.ID) AS Quantas
FROM Carro c
LEFT JOIN Permanencia p ON p.CarroPlaca = c.Placa
GROUP BY c.Descricao, c.Placa;
-- questao 10 mostrar qnt em cada ano foi ganho, a soma do valorpago com nome de totalpago na tabela, sendo agrupado pelo ano de permanencia
SELECT YEAR(Entrada) AS Ano, SUM(ValorPago) AS TotalPago
FROM Permanencia
GROUP BY YEAR(Entrada);
