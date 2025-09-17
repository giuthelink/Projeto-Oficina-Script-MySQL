CREATE DATABASE Oficina;
USE Oficina;

CREATE TABLE Cliente (
    idCliente INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(45) NOT NULL,
    endereco VARCHAR(45) NOT NULL,
    telefone VARCHAR(45) NOT NULL
);

CREATE TABLE Veiculo (
    idVeiculo INT PRIMARY KEY AUTO_INCREMENT,
    placa VARCHAR(45) NOT NULL,
    modelo VARCHAR(45) NOT NULL,
    ano VARCHAR(45) NOT NULL,
    cor VARCHAR(45) NOT NULL,
    FK_idCliente INT,
    FOREIGN KEY (FK_idCliente) REFERENCES Cliente(idCliente) on delete cascade
);

CREATE TABLE Equipe (
    idEquipe INT PRIMARY KEY AUTO_INCREMENT,
    integrantes VARCHAR(45) NOT NULL,
    nome_equipe VARCHAR(45) NOT NULL
);

CREATE TABLE Mecanico (
    idMecanico INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(45) NOT NULL,
    endereco VARCHAR(45) NOT NULL,
    especialidade VARCHAR(45) NOT NULL
);


CREATE TABLE Mecanico_has_Equipe (
    FK_idMecanico INT,
    FK_idEquipe INT,
    PRIMARY KEY (FK_idMecanico, FK_idEquipe),
    FOREIGN KEY (FK_idMecanico) REFERENCES Mecanico(idMecanico) on delete cascade,
    FOREIGN KEY (FK_idEquipe) REFERENCES Equipe(idEquipe) on delete cascade
);

CREATE TABLE Peca (
    idPeca INT PRIMARY KEY AUTO_INCREMENT,
    valor VARCHAR(45) NOT NULL,
    descricao VARCHAR(200) NOT NULL
);

CREATE TABLE Servico (
    idServico INT PRIMARY KEY AUTO_INCREMENT,
    Descricao VARCHAR(100),
    valorMaodeObra VARCHAR(45) NOT NULL
);

CREATE TABLE Ordem_de_Servico (
    idOrdem_de_Servico INT PRIMARY KEY AUTO_INCREMENT,
    Data_de_emissao DATE NOT NULL,
    Valor VARCHAR(45) NOT NULL,
    status_do_servico VARCHAR(45) NOT NULL,
    data_conclusao VARCHAR(45) NOT NULL,
    FK_idVeiculo INT,
    FK_idCliente INT,
    FK_idEquipe INT,
    FOREIGN KEY (FK_idVeiculo) REFERENCES Veiculo(idVeiculo) on delete cascade,
    FOREIGN KEY (FK_idCliente) REFERENCES Cliente(idCliente) on delete cascade,
    FOREIGN KEY (FK_idEquipe) REFERENCES Equipe(idEquipe) on delete cascade
);

CREATE TABLE Ordem_de_Servico_has_Peca (
    FK_idOrdem_de_Servico INT,
    FK_idPeca INT,
    Quantidade INT NOT NULL DEFAULT 1,
    PRIMARY KEY (FK_idOrdem_de_Servico, FK_idPeca),
    FOREIGN KEY (FK_idOrdem_de_Servico) REFERENCES Ordem_de_Servico(idOrdem_de_Servico) on delete cascade,
    FOREIGN KEY (FK_idPeca) REFERENCES Peca(idPeca) on delete cascade
);

CREATE TABLE Ordem_de_Servico_has_Servico (
    FK_idOrdem_de_Servico INT,
    FK_idServico INT,
    PRIMARY KEY (FK_idOrdem_de_Servico, FK_idServico),
    FOREIGN KEY (FK_idOrdem_de_Servico) REFERENCES Ordem_de_Servico(idOrdem_de_Servico),
    FOREIGN KEY (FK_idServico) REFERENCES Servico(idServico)
);

INSERT INTO Mecanico (nome, endereco, especialidade) VALUES
('João Silva', 'Rua das Flores, 123, São Paulo', 'Motor'),
('Maria Santos', 'Av. Brasil, 456, Rio de Janeiro', 'Elétrica'),
('Carlos Lima', 'Rua Amazonas, 789, Belo Horizonte', 'Suspensão'),
('Ana Costa', 'Av. Paulista, 101, São Paulo', 'Freios'),
('Rafael Souza', 'Rua das Acácias, 202, Porto Alegre', 'Transmissão'),
('Bruna Pereira', 'Av. Ipiranga, 303, Curitiba', 'Injeção Eletrônica'),
('Lucas Oliveira', 'Rua Ceará, 404, Fortaleza', 'Pneus'),
('Fernanda Alves', 'Av. Rio Branco, 505, Salvador', 'Carroceria'),
('Thiago Rocha', 'Rua Pernambuco, 606, Recife', 'Motor'),
('Patrícia Fernandes', 'Av. Goiás, 707, Brasília', 'Elétrica');

INSERT INTO Cliente (nome, endereco, telefone) VALUES
('João Silva', 'Rua A, 123', '1111-1111'),
('Maria Souza', 'Rua B, 456', '2222-2222'),
('Carlos Pereira', 'Rua C, 789', '3333-3333'),
('Ana Costa', 'Rua D, 101', '4444-4444'),
('Paulo Lima', 'Rua E, 202', '5555-5555'),
('Fernanda Rocha', 'Rua F, 303', '6666-6666'),
('Lucas Martins', 'Rua G, 404', '7777-7777'),
('Patricia Alves', 'Rua H, 505', '8888-8888'),
('Rafael Cardoso', 'Rua I, 606', '9999-9999'),
('Juliana Dias', 'Rua J, 707', '1010-1010');

INSERT INTO Veiculo (placa, modelo, ano, cor, FK_idCliente) VALUES
('AAA-1111','Fiat Uno','2010','Vermelho',1),
('BBB-2222','Ford Ka','2012','Azul',2),
('CCC-3333','Honda Civic','2015','Preto',3),
('DDD-4444','Toyota Corolla','2018','Branco',4),
('EEE-5555','Chevrolet Onix','2020','Cinza',5),
('FFF-6666','Volkswagen Gol','2011','Verde',6),
('GGG-7777','Hyundai HB20','2016','Amarelo',7),
('HHH-8888','Renault Sandero','2013','Prata',8),
('III-9999','Jeep Renegade','2019','Vermelho',9),
('JJJ-1010','Nissan Versa','2017','Azul',10);

INSERT INTO Equipe (integrantes, nome_equipe) VALUES
('João, Carlos','Equipe A'),
('Maria, Ana','Equipe B'),
('Paulo, Fernanda','Equipe C'),
('Lucas, Patricia','Equipe D'),
('Rafael, Juliana','Equipe E'),
('Equipe F1, F2','Equipe F'),
('Equipe G1, G2','Equipe G'),
('Equipe H1, H2','Equipe H'),
('Equipe I1, I2','Equipe I'),
('Equipe J1, J2','Equipe J');

INSERT INTO Mecanico_has_Equipe (FK_idMecanico, FK_idEquipe) VALUES
(1,1),(2,2),(3,3),(4,4),(5,5),
(6,6),(7,7),(8,8),(9,9),(10,10);

select * from Mecanico_has_Equipe;
select * from Peca;

INSERT INTO Peca (valor, descricao) VALUES
('50','Filtro de óleo'),
('120','Pastilha de freio'),
('80','Amortecedor'),
('40','Velas de ignição'),
('200','Radiador'),
('150','Bateria'),
('100','Correia dentada'),
('30','Lâmpadas'),
('60','Filtro de ar'),
('90','Disco de freio');

INSERT INTO Servico (Descricao, valorMaodeObra) VALUES
('Troca de óleo','50'),
('Alinhamento','80'),
('Balanceamento','60'),
('Revisão geral','200'),
('Substituição de bateria','70'),
('Troca de pastilhas','90'),
('Troca de velas','40'),
('Reparo de radiador','150'),
('Troca de correia','120'),
('Pintura de carroceria','300');

select * from  Ordem_de_Servico;

INSERT INTO Ordem_de_Servico (Data_de_emissao, Valor, status_do_servico, data_conclusao, FK_idVeiculo, FK_idCliente, FK_idEquipe) VALUES
('2025-09-01','500','Em andamento','2025-09-05',1,1,1),
('2025-09-02','300','Concluído','2025-09-04',2,2,2),
('2025-09-03','450','Em andamento','2025-09-08',3,3,3),
('2025-09-04','600','Concluído','2025-09-10',4,4,4),
('2025-09-05','350','Em andamento','2025-09-12',5,5,5),
('2025-09-06','400','Concluído','2025-09-14',6,6,6),
('2025-09-07','550','Em andamento','2025-09-16',7,7,7),
('2025-09-08','700','Concluído','2025-09-18',8,8,8),
('2025-09-09','800','Em andamento','2025-09-20',9,9,9),
('2025-09-10','650','Concluído','2025-09-22',10,10,10);

INSERT INTO Ordem_de_Servico_has_Peca (FK_idOrdem_de_Servico, FK_idPeca, Quantidade) VALUES
(1,1,1),(2,2,2),(3,3,1),(4,4,4),(5,5,1),
(6,6,1),(7,7,2),(8,8,3),(9,9,1),(10,10,2);

INSERT INTO Ordem_de_Servico_has_Servico (FK_idOrdem_de_Servico, FK_idServico) VALUES
(1,1),(2,2),(3,3),(4,4),(5,5),
(6,6),(7,7),(8,8),(9,9),(10,10);

-- 1)Cada Mecanico com sua especialidade
SELECT nome, especialidade FROM Mecanico;

-- 2)Todas as pecas cadastradas e seus respectivos valores
SELECT descricao, valor FROM Peca;

-- 3)Todas as ordens de Servico com suas datas de Emissao e Status
SELECT idOrdem_de_Servico, Data_de_emissao, status_do_servico FROM Ordem_de_Servico;

-- FILTRAGEM DE CONSULTAS COM WHERE

-- Veículos fabricados após 2015
SELECT modelo, ano FROM Veiculo WHERE ano > 2015;

-- Mecanicos especializados em Motor
SELECT nome, endereco FROM Mecanico WHERE especialidade = 'Motor';

-- Ordens de serviço com valor acima de 600 reais
SELECT idOrdem_de_Servico, Valor FROM Ordem_de_Servico WHERE Valor > 600;

-- EXPRESSAO COM ATRIBUTOS DERIVADOS

-- Gasto total com Pecas em cada Ordem de Servico
SELECT os.idOrdem_de_Servico, SUM(p.valor * osp.Quantidade) AS Valor_total_pecas
FROM Ordem_de_Servico os JOIN Ordem_de_Servico_has_Peca osp ON os.idOrdem_de_Servico = osp.FK_idOrdem_de_Servico
JOIN Peca p ON osp.FK_idPeca = p.idPeca GROUP BY os.idOrdem_de_Servico;

-- Numero de Veiculos que cada cliente possui
SELECT c.nome, COUNT(v.idVeiculo) AS quantidade_veiculos FROM Cliente c
LEFT JOIN Veiculo v ON c.idCliente = v.FK_idCliente GROUP BY c.idCliente;

-- Diferenca entre o dia de inicio e o dia de conclusao de cada Ordem de Servico
SELECT idOrdem_de_Servico, DATEDIFF(data_conclusao, Data_de_emissao) AS dias_execucao FROM Ordem_de_Servico;

-- CONSULTAS ORDENADAS

-- Valor de cada Ordem de Servico em ordem decrescente
SELECT idOrdem_de_Servico, Valor FROM Ordem_de_Servico ORDER BY Valor DESC;

-- Mecanicos Ordenados por Especialidade
SELECT nome, especialidade FROM Mecanico ORDER BY especialidade ASC;

-- Clientes ordenados por telefone
SELECT nome, telefone FROM Cliente ORDER BY telefone;

-- CONSULTAS COM CONDICIONAIS HAVING

-- Pecas utilizadas mais de duas vezes em todas as Ordens de Servico
SELECT p.descricao, SUM(osp.Quantidade) AS total_usos FROM Peca p
JOIN Ordem_de_Servico_has_Peca osp ON p.idPeca = osp.FK_idPeca
GROUP BY p.idPeca HAVING SUM(osp.Quantidade) > 2;

-- Servicos com valor de mao de obra acima de 100 reais em media
SELECT Descricao, AVG(valorMaodeObra) AS media_valor
FROM Servico
GROUP BY idServico
HAVING AVG(valorMaodeObra) > 100;

-- UTILIZANDO JOINS PARA FAZER CONSULTAS EM MAIS DE UMA TABELA

-- Mostra todas as Ordens de Servico com Cliente e Veiculo correspondentes
SELECT os.idOrdem_de_Servico, c.nome AS cliente, v.modelo AS veiculo FROM Ordem_de_Servico os 
INNER JOIN Cliente c ON os.FK_idCliente = c.idCliente INNER JOIN Veiculo v ON os.FK_idVeiculo = v.idVeiculo;

-- Ordens de Servico e Pecas utilizadas
SELECT os.idOrdem_de_Servico, p.descricao FROM Ordem_de_Servico os
LEFT JOIN Ordem_de_Servico_has_Peca osp ON os.idOrdem_de_Servico = osp.FK_idOrdem_de_Servico
LEFT JOIN Peca p ON osp.FK_idPeca = p.idPeca;

-- cada Mecanico e sua Equipe
SELECT m.nome AS mecanico, e.nome_equipe FROM Mecanico m
INNER JOIN Mecanico_has_Equipe me ON m.idMecanico = me.FK_idMecanico
INNER JOIN Equipe e ON me.FK_idEquipe = e.idEquipe;

-- EXTRA: UTILIZAMOS VIEWS PARA FACILITAR E AUTOMATIZAR CONSULTAS COMPLEXAS

-- Essa View nos mostra todos os Mecanicos e a respectiva equipe que eles integram
CREATE VIEW vw_mecanicos_por_equipe AS
SELECT e.nome_equipe, GROUP_CONCAT(m.nome SEPARATOR ', ') AS mecanicos
FROM Equipe e LEFT JOIN Mecanico_has_Equipe me ON e.idEquipe = me.FK_idEquipe
LEFT JOIN Mecanico m ON me.FK_idMecanico = m.idMecanico GROUP BY e.idEquipe;

SELECT * FROM vw_mecanicos_por_equipe;

-- Essa View mostra todos os servicos realizados para cada Cliente
CREATE VIEW vw_historico_servicos_cliente AS
SELECT c.nome AS cliente, v.modelo AS veiculo, os.idOrdem_de_Servico, s.Descricao AS servico,
    os.Data_de_emissao, os.data_conclusao, os.status_do_servico
FROM Cliente c JOIN Ordem_de_Servico os ON c.idCliente = os.FK_idCliente
JOIN Veiculo v ON os.FK_idVeiculo = v.idVeiculo 
JOIN Ordem_de_Servico_has_Servico oss ON os.idOrdem_de_Servico = oss.FK_idOrdem_de_Servico
JOIN Servico s ON oss.FK_idServico = s.idServico;

SELECT * FROM vw_historico_servicos_cliente WHERE cliente = 'João Silva';


-- A fim de evitar perda de Dados, criei tabelas de Backup e vou utilizar Triggers de backup para evitar que informacoes importantes sejam perdidas
CREATE TABLE Backup_Cliente (
    idBackup INT AUTO_INCREMENT PRIMARY KEY,
    idCliente INT,
    nome VARCHAR(45),
    endereco VARCHAR(45),
    telefone VARCHAR(45),
    acao VARCHAR(10),   
    data_backup TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE Backup_Ordem_de_Servico (
    idBackup INT AUTO_INCREMENT PRIMARY KEY,
    idOrdem_de_Servico INT,
    Data_de_emissao DATE,
    Valor VARCHAR(45),
    status_do_servico VARCHAR(45),
    data_conclusao VARCHAR(45),
    FK_idVeiculo INT,
    FK_idCliente INT,
    FK_idEquipe INT,
    acao VARCHAR(10),   
    data_backup TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);