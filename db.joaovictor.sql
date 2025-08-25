create database db_revenda_seunome 

CREATE TABLE empresa (
    empresa_id SERIAL PRIMARY KEY,
    nome_empresa VARCHAR(80),
    razao_social TEXT,
    cnpj CHAR(18),
    proprietario VARCHAR(80)
    
);


CREATE TABLE usuario (
    usuario_id SERIAL PRIMARY KEY,
    nome VARCHAR(80) NOT NULL UNIQUE,
    cpf CHAR(14) NOT NULL UNIQUE,
    email VARCHAR(80) NOT NULL,
    telefone CHAR(12)
    
);


CREATE TABLE carro (
    carro_id SERIAL PRIMARY KEY,
    modelo VARCHAR(50),
    marca VARCHAR(50),
    placa CHAR(8),
    chassi CHAR(10),
    empresa_id INT REFERENCES empresa(empresa_id)
    
);


CREATE TABLE funcionario (
    funcionario_id SERIAL PRIMARY KEY,
    nome VARCHAR(80) NOT NULL,
    cargo VARCHAR(50) NOT NULL,
    setor VARCHAR(50) NOT NULL,
    data_contratacao DATE,
    data_demissao DATE,
    empresa_id INT REFERENCES empresa(empresa_id) 
    
);


CREATE TABLE pagamento (
    pagamento_id SERIAL PRIMARY KEY,
    forma_de_pagamento VARCHAR(60) NOT NULL,
    valor_pagamento NUMERIC(10,2) NOT NULL,
    data_pagamento DATE NOT NULL,
    numero_parcela VARCHAR(5),
    usuario_id INT REFERENCES usuario(usuario_id),  
    carro_id INT REFERENCES carro(carro_id)       
    
);

CREATE TABLE nota_fiscal (
    nota_fiscal_id SERIAL PRIMARY KEY,
    pagamento_id INT REFERENCES pagamento(pagamento_id),
    data_emissao DATE,
    valor_total NUMERIC(10,2)
    
);

INSERT INTO usuario (nome, cpf, email, telefone) 
VALUES
('Ana Souza', '123.456.789-00', 'ana@email.com', '21999990001'),
('Bruno Lima', '234.567.890-11', 'bruno@email.com', '21999990002'),
('Carlos Silva', '345.678.901-22', 'carlos@email.com', '21999990003'),
('Daniela Rocha', '456.789.012-33', 'daniela@email.com', '21999990004'),
('Eduardo Costa', '567.890.123-44', 'eduardo@email.com', '21999990005'),
('Fernanda Alves', '678.901.234-55', 'fernanda@email.com', '21999990006'),
('Gabriel Torres', '789.012.345-66', 'gabriel@email.com', '21999990007'),
('Helena Martins', '890.123.456-77', 'helena@email.com', '21999990008'),
('Igor Mendes', '901.234.567-88', 'igor@email.com', '21999990009'),
('Juliana Freitas', '012.345.678-99', 'juliana@email.com', '21999990010');

INSERT INTO empresa (nome_empresa, razao_social, cnpj, proprietario) 
VALUES
('AutoTop', 'AutoTop Comércio de Veículos Ltda', '12.345.678/0001-01', 'Carlos Silva'),
('CarMais', 'CarMais Veículos Eireli', '23.456.789/0001-02', 'Ana Souza'),
('DriveCar', 'DriveCar Automóveis ME', '34.567.890/0001-03', 'Bruno Lima'),
('RodaLivre', 'RodaLivre Motors Ltda', '45.678.901/0001-04', 'Daniela Rocha'),
('VelozCar', 'VelozCar Comércio de Autos', '56.789.012/0001-05', 'Eduardo Costa'),
('PrimeAuto', 'PrimeAuto Veículos Ltda', '67.890.123/0001-06', 'Fernanda Alves'),
('TopDrive', 'TopDrive Automóveis ME', '78.901.234/0001-07', 'Gabriel Torres'),
('AutoStar', 'AutoStar Comércio de Veículos', '89.012.345/0001-08', 'Helena Martins'),
('CarPoint', 'CarPoint Veículos Eireli', '90.123.456/0001-09', 'Igor Mendes'),
('MegaCar', 'MegaCar Motors Ltda', '01.234.567/0001-10', 'Juliana Freitas');

INSERT INTO carro (modelo, marca, placa, chassi, empresa_id) 
VALUES
('Civic', 'Honda', 'ABC1D23', 'CHS1234567', 1),
('Corolla', 'Toyota', 'DEF4G56', 'CHS2345678', 2),
('Gol', 'Volkswagen', 'GHI7J89', 'CHS3456789', 3),
('Onix', 'Chevrolet', 'JKL0M12', 'CHS4567890', 4),
('HB20', 'Hyundai', 'MNO3P45', 'CHS5678901', 5),
('Fiesta', 'Ford', 'PQR6S78', 'CHS6789012', 6),
('Renegade', 'Jeep', 'STU9V01', 'CHS7890123', 7),
('Compass', 'Jeep', 'VWX2Y34', 'CHS8901234', 8),
('Sandero', 'Renault', 'YZA5B67', 'CHS9012345', 9),
('Kwid', 'Renault', 'BCD8E90', 'CHS0123456', 10);

INSERT INTO funcionario (nome, cargo, setor, data_contratacao, data_demissao, empresa_id) 
VALUES
('Lucas Pereira', 'Vendedor', 'Comercial', '2022-01-10', NULL, 1),
('Mariana Lopes', 'Gerente', 'Administrativo', '2021-03-15', NULL, 2),
('Rafael Cunha', 'Mecânico', 'Oficina', '2020-07-20', NULL, 3),
('Sofia Ribeiro', 'Recepcionista', 'Atendimento', '2023-02-01', NULL, 4),
('Thiago Almeida', 'Vendedor', 'Comercial', '2022-05-12', NULL, 5),
('Beatriz Nunes', 'Financeiro', 'Financeiro', '2021-11-30', NULL, 6),
('Vinícius Teixeira', 'Mecânico', 'Oficina', '2020-09-18', NULL, 7),
('Larissa Costa', 'Gerente', 'Administrativo', '2019-06-25', NULL, 8),
('Felipe Rocha', 'Vendedor', 'Comercial', '2023-01-05', NULL, 9),
('Amanda Silva', 'Recepcionista', 'Atendimento', '2022-08-14', NULL, 10);


INSERT INTO pagamento (forma_de_pagamento, valor_pagamento, data_pagamento, numero_parcela, usuario_id, carro_id) 
VALUES
('Cartão de crédito', 45000.00, '2023-01-15', '12x', 1, 1),
('Boleto bancário', 38000.00, '2023-02-10', '1x', 2, 2),
('Transferência', 25000.00, '2023-03-05', '1x', 3, 3),
('Cartão de débito', 30000.00, '2023-04-20', '1x', 4, 4),
('Pix', 42000.00, '2023-05-12', '1x', 5, 5),
('Cartão de crédito', 27000.00, '2023-06-18', '6x', 6, 6),
('Boleto bancário', 39000.00, '2023-07-22', '3x', 7, 7),
('Transferência', 31000.00, '2023-08-30', '1x', 8, 8),
('Pix', 28000.00, '2023-09-14', '1x', 9, 9),
('Cartão de débito', 26000.00, '2023-10-01', '1x', 10, 10);

INSERT INTO nota_fiscal (pagamento_id, data_emissao, valor_total) 
VALUES
(1, '2023-01-16', 45000.00),
(2, '2023-02-11', 38000.00),
(3, '2023-03-06', 25000.00),
(4, '2023-04-21', 30000.00),
(5, '2023-05-13', 42000.00),
(6, '2023-06-19', 27000.00),
(7, '2023-07-23', 39000.00),
(8, '2023-08-31', 31000.00),
(9, '2023-09-15', 28000.00),
(10, '2023-10-02', 26000.00);


SELECT * FROM usuario

SELECT * FROM empresa

SELECT * FROM funcionario

SELECT * FROM pagamento

SELECT * FROM nota_fiscal













