-- ========================================================
-- Rota Norte Logística — Script DML (povoamento)
-- Rodar APÓS o 01_ddl_schema.sql
-- ========================================================

-- Clientes (5)
INSERT INTO cliente (nome, cidade) VALUES
('Auto Peças Silva',      'Recife'),
('Mercado Bom Preço',     'Olinda'),
('Farmácia Vida',         'Jaboatão dos Guararapes'),
('Construtora Nordeste',  'Caruaru'),
('Papelaria Central',     'Recife');

-- Transportadoras (5) — a 5ª (TransRápido) de propósito nunca vence nenhuma cotação
INSERT INTO transportadora (razao_social, cnpj) VALUES
('LogNorte Transportes Ltda',   '12.345.678/0001-01'),
('Expresso Caruaru',            '23.456.789/0001-02'),
('TransPE Cargas',               '34.567.890/0001-03'),
('Nordeste Log',                 '45.678.901/0001-04'),
('TransRápido Entregas',         '56.789.012/0001-05');

-- Regiões (5) — 'Sertão Central' fica sem NENHUMA transportadora atendendo
INSERT INTO regiao (nome, uf) VALUES
('Região Metropolitana', 'PE'),
('Agreste',              'PE'),
('Zona da Mata',         'PE'),
('Sertão Central',       'PE'),
('Litoral Sul',          'PE');

-- Pedidos (6) — o pedido 6 fica sem NENHUMA cotação (acabou de entrar no sistema)
INSERT INTO pedido (data_pedido, valor_total, id_cliente) VALUES
('2026-06-10', 3200.00, 1),
('2026-06-12', 850.50,  2),
('2026-06-15', 12400.00,4),
('2026-06-18', 430.00,  3),
('2026-06-20', 2100.00, 5),
('2026-07-25', 990.00,  1);

-- Motoristas (5) — o motorista 5 (da TransRápido) nunca faz entrega
INSERT INTO motorista (nome, cnh, id_transportadora) VALUES
('José Ferreira',   '11122233344', 1),
('Marcos Andrade',  '22233344455', 2),
('Paulo Menezes',   '33344455566', 3),
('Ricardo Alves',   '44455566677', 4),
('Diego Oliveira',  '55566677788', 5);

-- Cotações (7) — TransRápido (id 5) nunca aparece aqui de propósito
INSERT INTO cotacao (id_pedido, id_transportadora, valor_frete, prazo_dias) VALUES
(1, 1, 180.00, 3),
(1, 2, 210.00, 2),
(2, 1, 60.00,  4),
(3, 3, 950.00, 5),
(3, 4, 890.00, 6),
(4, 2, 45.00,  2),
(5, 4, 300.00, 3);

-- Atende_Regiao (6) — 'Sertão Central' (id 4) não aparece em nenhuma linha
INSERT INTO atende_regiao (id_transportadora, id_regiao) VALUES
(1, 1),
(1, 3),
(2, 1),
(2, 2),
(3, 5),
(4, 2);

-- Entregas (4) — pedido 5 e pedido 6 ficam SEM entrega (cotado mas não fechado / recém-criado)
INSERT INTO entrega (id_pedido, id_transportadora, id_motorista, status, data_entrega) VALUES
(1, 1, 1, 'Entregue',    '2026-06-13'),
(2, 1, 1, 'Entregue',    '2026-06-14'),
(3, 4, 4, 'Em trânsito', NULL),
(4, 2, 2, 'Entregue',    '2026-06-19');
