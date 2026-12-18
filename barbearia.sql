-- =====================================================
-- Banco de dados: barbearia
-- Baseado no MER: Cliente, Barbeiro, Servico,
-- Agendamento, Item_Agendamento e Pagamento
-- =====================================================

DROP DATABASE IF EXISTS barbearia;
CREATE DATABASE barbearia CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE barbearia;

-- -----------------------------------------------------
-- Tabela: cliente
-- -----------------------------------------------------
CREATE TABLE cliente (
    id_cliente     INT AUTO_INCREMENT PRIMARY KEY,
    nome           VARCHAR(100) NOT NULL,
    telefone       VARCHAR(20),
    email          VARCHAR(100) UNIQUE,
    data_cadastro  DATE NOT NULL DEFAULT (CURRENT_DATE)
);

-- -----------------------------------------------------
-- Tabela: barbeiro
-- -----------------------------------------------------
CREATE TABLE barbeiro (
    id_barbeiro    INT AUTO_INCREMENT PRIMARY KEY,
    nome           VARCHAR(100) NOT NULL,
    telefone       VARCHAR(20),
    data_admissao  DATE NOT NULL
);

-- -----------------------------------------------------
-- Tabela: servico
-- -----------------------------------------------------
CREATE TABLE servico (
    id_servico       INT AUTO_INCREMENT PRIMARY KEY,
    nome             VARCHAR(100) NOT NULL,
    preco            DECIMAL(10,2) NOT NULL,
    duracao_minutos  INT NOT NULL
);

-- -----------------------------------------------------
-- Tabela: agendamento
-- Liga cliente (1:N) e barbeiro (1:N)
-- -----------------------------------------------------
CREATE TABLE agendamento (
    id_agendamento  INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente      INT NOT NULL,
    id_barbeiro     INT NOT NULL,
    data_hora       DATETIME NOT NULL,
    status          ENUM('agendado', 'concluido', 'cancelado') NOT NULL DEFAULT 'agendado',
    CONSTRAINT fk_agendamento_cliente
        FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente),
    CONSTRAINT fk_agendamento_barbeiro
        FOREIGN KEY (id_barbeiro) REFERENCES barbeiro(id_barbeiro)
);

-- -----------------------------------------------------
-- Tabela: item_agendamento
-- Resolve o N:N entre agendamento e servico
-- -----------------------------------------------------
CREATE TABLE item_agendamento (
    id_agendamento  INT NOT NULL,
    id_servico      INT NOT NULL,
    preco_cobrado   DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (id_agendamento, id_servico),
    CONSTRAINT fk_item_agendamento
        FOREIGN KEY (id_agendamento) REFERENCES agendamento(id_agendamento),
    CONSTRAINT fk_item_servico
        FOREIGN KEY (id_servico) REFERENCES servico(id_servico)
);

-- -----------------------------------------------------
-- Tabela: pagamento
-- Relação 1:1 com agendamento (UNIQUE na FK)
-- -----------------------------------------------------
CREATE TABLE pagamento (
    id_pagamento     INT AUTO_INCREMENT PRIMARY KEY,
    id_agendamento   INT NOT NULL UNIQUE,
    valor            DECIMAL(10,2) NOT NULL,
    forma_pagamento  ENUM('dinheiro', 'pix', 'cartao_debito', 'cartao_credito') NOT NULL,
    data_pagamento   DATETIME NOT NULL,
    CONSTRAINT fk_pagamento_agendamento
        FOREIGN KEY (id_agendamento) REFERENCES agendamento(id_agendamento)
);

-- =====================================================
-- Dados de teste
-- =====================================================

INSERT INTO cliente (nome, telefone, email, data_cadastro) VALUES
('Lucas Andrade',   '11911110001', 'lucas@email.com',   '2026-01-10'),
('Pedro Almeida',   '11911110002', 'pedro@email.com',   '2026-02-03'),
('Rafael Souza',    '11911110003', 'rafael@email.com',  '2026-03-15'),
('Bruno Lima',      '11911110004', 'bruno@email.com',   '2026-05-20'),
('Diego Ferreira',  '11911110005', 'diego@email.com',   '2026-08-01');

INSERT INTO barbeiro (nome, telefone, data_admissao) VALUES
('Marcos Silva',  '11922220001', '2024-03-01'),
('Thiago Rocha',  '11922220002', '2025-06-15'),
('Felipe Costa',  '11922220003', '2026-01-20');

INSERT INTO servico (nome, preco, duracao_minutos) VALUES
('Corte masculino',  35.00, 30),
('Barba',            25.00, 20),
('Corte + barba',    55.00, 50),
('Sobrancelha',      12.00, 10);

INSERT INTO agendamento (id_cliente, id_barbeiro, data_hora, status) VALUES
(1, 1, '2026-11-02 09:00:00', 'concluido'),
(2, 2, '2026-11-02 10:00:00', 'concluido'),
(3, 1, '2026-11-05 14:00:00', 'concluido'),
(1, 3, '2026-11-09 18:00:00', 'cancelado'),
(4, 2, '2026-11-12 11:00:00', 'concluido'),
(5, 1, '2026-11-14 16:00:00', 'concluido'),
(2, 3, '2026-11-18 09:30:00', 'concluido'),
(3, 2, '2026-11-20 17:00:00', 'agendado'),
(4, 1, '2026-12-01 10:00:00', 'concluido'),
(5, 3, '2026-12-03 15:00:00', 'concluido');

INSERT INTO item_agendamento (id_agendamento, id_servico, preco_cobrado) VALUES
(1, 3, 55.00),
(2, 1, 35.00),
(2, 4, 12.00),
(3, 1, 35.00),
(5, 2, 25.00),
(6, 3, 55.00),
(7, 1, 35.00),
(9, 3, 55.00),
(10, 1, 35.00),
(10, 4, 12.00);

INSERT INTO pagamento (id_agendamento, valor, forma_pagamento, data_pagamento) VALUES
(1, 55.00, 'pix',            '2026-11-02 09:55:00'),
(2, 47.00, 'cartao_credito', '2026-11-02 10:40:00'),
(3, 35.00, 'dinheiro',       '2026-11-05 14:35:00'),
(5, 25.00, 'pix',            '2026-11-12 11:25:00'),
(6, 55.00, 'cartao_debito',  '2026-11-14 16:55:00'),
(7, 35.00, 'dinheiro',       '2026-11-18 09:55:00'),
(9, 55.00, 'pix',            '2026-12-01 10:55:00'),
(10, 47.00, 'cartao_credito','2026-12-03 15:40:00');
