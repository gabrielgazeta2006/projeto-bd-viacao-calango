CREATE DATABASE viacao_calango;
USE viacao_calango;

CREATE TABLE onibus (
    id_onibus INT PRIMARY KEY AUTO_INCREMENT,
    tipo_onibus VARCHAR(20),
    capacidade_lugares INT,
    quilometragem_atual INT,
    km_ultima_revisao INT
);

CREATE TABLE revisao (
    id_revisao INT PRIMARY KEY AUTO_INCREMENT,
    data_revisao DATE,
    quilometragem_momento INT,
    id_onibus INT,
    FOREIGN KEY (id_onibus) REFERENCES onibus(id_onibus)
);

CREATE TABLE motorista (
    id_motorista INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100),
    cnh VARCHAR(20)
);

CREATE TABLE rota (
    id_rota INT PRIMARY KEY AUTO_INCREMENT,
    nome_descricao VARCHAR(120)
);

CREATE TABLE parada (
    id_parada INT PRIMARY KEY AUTO_INCREMENT,
    nome_local VARCHAR(100),
    eh_ponto_troca_motorista BOOLEAN
);

CREATE TABLE trecho_rota (
    id_rota INT,
    id_parada_origem INT,
    id_parada_destino INT,
    ordem_trecho INT,
    distancia_km DECIMAL(6,2),
    tempo_estimado_horas DECIMAL(4,2),
    PRIMARY KEY (id_rota, id_parada_origem, id_parada_destino),
    FOREIGN KEY (id_rota) REFERENCES rota(id_rota),
    FOREIGN KEY (id_parada_origem) REFERENCES parada(id_parada),
    FOREIGN KEY (id_parada_destino) REFERENCES parada(id_parada)
);

CREATE TABLE viagem (
    id_viagem INT PRIMARY KEY AUTO_INCREMENT,
    data_hora_saida DATETIME,
    id_rota INT,
    id_onibus INT,
    FOREIGN KEY (id_rota) REFERENCES rota(id_rota),
    FOREIGN KEY (id_onibus) REFERENCES onibus(id_onibus)
);

CREATE TABLE alocacao_motorista (
    id_alocacao INT PRIMARY KEY AUTO_INCREMENT,
    horas_conducao_prevista DECIMAL(4,2),
    km_conducao_prevista DECIMAL(6,2),
    id_viagem INT,
    id_motorista INT,
    id_parada_assuncao INT,
    id_parada_entrega INT,
    FOREIGN KEY (id_viagem) REFERENCES viagem(id_viagem),
    FOREIGN KEY (id_motorista) REFERENCES motorista(id_motorista),
    FOREIGN KEY (id_parada_assuncao) REFERENCES parada(id_parada),
    FOREIGN KEY (id_parada_entrega) REFERENCES parada(id_parada)
);

CREATE TABLE passageiro (
    id_passageiro INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100),
    cpf VARCHAR(14),
    email VARCHAR(100),
    senha_acesso VARCHAR(100)
);

CREATE TABLE funcionario_guiche (
    id_funcionario INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100),
    local_rodoviaria VARCHAR(100)
);

CREATE TABLE tarifa_preco (
    id_tarifa INT PRIMARY KEY AUTO_INCREMENT,
    tipo_onibus VARCHAR(20),
    exige_percurso_completo BOOLEAN,
    antecedencia_minima_dias INT,
    valor_parametrizado DECIMAL(8,2)
);

CREATE TABLE passagem (
    id_passagem INT PRIMARY KEY AUTO_INCREMENT,
    data_hora_compra DATETIME,
    poltrona INT,
    canal_venda VARCHAR(20),
    forma_pagamento VARCHAR(20),
    valor_final DECIMAL(8,2),
    id_viagem INT,
    id_passageiro INT,
    id_funcionario INT NULL,
    id_parada_embarque INT,
    id_parada_desembarque INT,
    FOREIGN KEY (id_viagem) REFERENCES viagem(id_viagem),
    FOREIGN KEY (id_passageiro) REFERENCES passageiro(id_passageiro),
    FOREIGN KEY (id_funcionario) REFERENCES funcionario_guiche(id_funcionario),
    FOREIGN KEY (id_parada_embarque) REFERENCES parada(id_parada),
    FOREIGN KEY (id_parada_desembarque) REFERENCES parada(id_parada)
);






SQLs de inclusão, alteração, exclusão e seleção: 

INSERT INTO onibus (tipo_onibus, capacidade_lugares, quilometragem_atual, km_ultima_revisao)
VALUES ('Executivo', 32, 9500, 0);

INSERT INTO motorista (nome, cnh)
VALUES ('Carlos Souza', '12345678900');

INSERT INTO rota (nome_descricao)
VALUES ('Rio de Janeiro - Belo Horizonte');

INSERT INTO parada (nome_local, eh_ponto_troca_motorista)
VALUES ('Rodoviaria Novo Rio', TRUE),
       ('Juiz de Fora', TRUE),
       ('Rodoviaria BH', FALSE);

INSERT INTO trecho_rota (id_rota, id_parada_origem, id_parada_destino, ordem_trecho, distancia_km, tempo_estimado_horas)
VALUES (1, 1, 2, 1, 185.00, 3.00),
       (1, 2, 3, 2, 260.00, 4.00);

INSERT INTO viagem (data_hora_saida, id_rota, id_onibus)
VALUES ('2026-12-10 08:00:00', 1, 1);

INSERT INTO alocacao_motorista (horas_conducao_prevista, km_conducao_prevista, id_viagem, id_motorista, id_parada_assuncao, id_parada_entrega)
VALUES (3.00, 185.00, 1, 1, 1, 2);

INSERT INTO passageiro (nome, cpf, email, senha_acesso)
VALUES ('Lucas Almeida', '111.222.333-44', 'lucas@email.com', '123456');

INSERT INTO funcionario_guiche (nome, local_rodoviaria)
VALUES ('Ana Paula', 'Rodoviaria Novo Rio');

INSERT INTO tarifa_preco (tipo_onibus, exige_percurso_completo, antecedencia_minima_dias, valor_parametrizado)
VALUES ('Executivo', FALSE, 7, 120.00);

-- Compra via internet (id_funcionario fica NULL)
INSERT INTO passagem (data_hora_compra, poltrona, canal_venda, forma_pagamento, valor_final, id_viagem, id_passageiro, id_funcionario, id_parada_embarque, id_parada_desembarque)
VALUES ('2026-12-01 10:30:00', 12, 'Internet', 'Cartao', 120.00, 1, 1, NULL, 1, 2);


Alteração: 
UPDATE onibus
SET quilometragem_atual = 10050
WHERE id_onibus = 1;

UPDATE passagem
SET poltrona = 14
WHERE id_passagem = 1;


Exclusão: 
DELETE FROM passagem
WHERE id_passagem = 1;

seleção : 
SELECT * FROM onibus;
SELECT * FROM motorista;
SELECT * FROM rota;
SELECT * FROM parada;
SELECT * FROM trecho_rota;
SELECT * FROM viagem;
SELECT * FROM alocacao_motorista;
SELECT * FROM passageiro;
SELECT * FROM funcionario_guiche;
SELECT * FROM tarifa_preco;
SELECT * FROM passagem;


SQL da principal funcionalidade do sistema : 
SELECT 
    p.id_passagem,
    pa.nome AS passageiro,
    p.poltrona,
    p.canal_venda,
    p.valor_final,
    po.nome_local AS embarque,
    pd.nome_local AS desembarque
FROM passagem p
JOIN passageiro pa ON p.id_passageiro = pa.id_passageiro
JOIN parada po ON p.id_parada_embarque = po.id_parada
JOIN parada pd ON p.id_parada_desembarque = pd.id_parada
WHERE p.id_viagem = 1;
--adicionei esse insert agora pra passagem professor 
INSERT INTO passagem (data_hora_compra, poltrona, canal_venda, forma_pagamento, valor_final, id_viagem, id_passageiro, id_funcionario, id_parada_embarque, id_parada_desembarque) 
    VALUES ('2026-12-01 10:30:00', 12, 'Internet', 'Cartao', 120.00, 1, 1, NULL, 1, 2);




INSERT INTO revisao (data_revisao, km_revisao, id_onibus)
VALUES ('2026-12-05', 10050, 1);

-- Alterações (UPDATE) nas demais tabelas
UPDATE revisao SET km_revisao = 10100 WHERE id_revisao = 1;
UPDATE motorista SET nome = 'Carlos Eduardo Souza' WHERE id_motorista = 1;
UPDATE rota SET nome_descricao = 'Rio de Janeiro - Belo Horizonte (Direto)' WHERE id_rota = 1;
UPDATE parada SET eh_ponto_troca_motorista = TRUE WHERE id_parada = 3;
UPDATE trecho_rota SET tempo_estimado_horas = 3.50 WHERE id_rota = 1 AND id_parada_origem = 1;
UPDATE viagem SET data_hora_saida = '2026-12-10 09:00:00' WHERE id_viagem = 1;
UPDATE alocacao_motorista SET horas_conducao_prevista = 3.50 WHERE id_alocacao = 1;
UPDATE passageiro SET email = 'lucas.almeida@email.com' WHERE id_passageiro = 1;
UPDATE funcionario_guiche SET local_rodoviaria = 'Rodoviaria Novo Rio - Guiche 04' WHERE id_funcionario = 1;
UPDATE tarifa_preco SET valor_parametrizado = 135.00 WHERE id_tarifa = 1;


DELETE FROM revisao WHERE id_revisao = 99;
DELETE FROM alocacao_motorista WHERE id_alocacao = 99;
DELETE FROM viagem WHERE id_viagem = 99;
DELETE FROM trecho_rota WHERE id_rota = 99 AND id_parada_origem = 99;
DELETE FROM parada WHERE id_parada = 99;
DELETE FROM rota WHERE id_rota = 99;
DELETE FROM motorista WHERE id_motorista = 99;
DELETE FROM onibus WHERE id_onibus = 99;
DELETE FROM passageiro WHERE id_passageiro = 99;
DELETE FROM funcionario_guiche WHERE id_funcionario = 99;
DELETE FROM tarifa_preco WHERE id_tarifa = 99;
