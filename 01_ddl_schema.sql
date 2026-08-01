-- ========================================================
-- Rota Norte Logística — Script DDL
-- Ordem: independentes -> dependentes -> associativas -> execução
-- ========================================================

DROP TABLE IF EXISTS entrega CASCADE;
DROP TABLE IF EXISTS atende_regiao CASCADE;
DROP TABLE IF EXISTS cotacao CASCADE;
DROP TABLE IF EXISTS motorista CASCADE;
DROP TABLE IF EXISTS pedido CASCADE;
DROP TABLE IF EXISTS regiao CASCADE;
DROP TABLE IF EXISTS transportadora CASCADE;
DROP TABLE IF EXISTS cliente CASCADE;

-- ---------- 1) Tabelas independentes ----------

CREATE TABLE cliente (
    id_cliente   SERIAL PRIMARY KEY,
    nome         VARCHAR(100) NOT NULL,
    cidade       VARCHAR(80)  NOT NULL
);

CREATE TABLE transportadora (
    id_transportadora SERIAL PRIMARY KEY,
    razao_social      VARCHAR(120) NOT NULL,
    cnpj              VARCHAR(18)  NOT NULL UNIQUE
);

CREATE TABLE regiao (
    id_regiao  SERIAL PRIMARY KEY,
    nome       VARCHAR(60) NOT NULL,
    uf         CHAR(2)     NOT NULL
);

-- ---------- 2) Tabelas dependentes (FK simples) ----------

CREATE TABLE pedido (
    id_pedido     SERIAL PRIMARY KEY,
    data_pedido   DATE           NOT NULL,
    valor_total   NUMERIC(10,2)  NOT NULL CHECK (valor_total >= 0),
    id_cliente    INT            NOT NULL REFERENCES cliente(id_cliente)
);

CREATE TABLE motorista (
    id_motorista      SERIAL PRIMARY KEY,
    nome              VARCHAR(100) NOT NULL,
    cnh               VARCHAR(15)  NOT NULL UNIQUE,
    id_transportadora INT          NOT NULL REFERENCES transportadora(id_transportadora)
);

-- ---------- 3) Tabelas associativas (N:N, PK composta) ----------

CREATE TABLE cotacao (
    id_pedido         INT           NOT NULL REFERENCES pedido(id_pedido),
    id_transportadora INT           NOT NULL REFERENCES transportadora(id_transportadora),
    valor_frete       NUMERIC(10,2) NOT NULL CHECK (valor_frete >= 0),
    prazo_dias        INT           NOT NULL CHECK (prazo_dias > 0),
    PRIMARY KEY (id_pedido, id_transportadora)
);

CREATE TABLE atende_regiao (
    id_transportadora INT NOT NULL REFERENCES transportadora(id_transportadora),
    id_regiao         INT NOT NULL REFERENCES regiao(id_regiao),
    PRIMARY KEY (id_transportadora, id_regiao)
);

-- ---------- 4) Tabela de execução ----------

CREATE TABLE entrega (
    id_entrega        SERIAL PRIMARY KEY,
    id_pedido         INT UNIQUE   NOT NULL REFERENCES pedido(id_pedido), -- 1:1 opcional
    id_transportadora INT          NOT NULL REFERENCES transportadora(id_transportadora),
    id_motorista      INT          NOT NULL REFERENCES motorista(id_motorista),
    status            VARCHAR(20)  NOT NULL,
    data_entrega       DATE
);
