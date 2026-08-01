# Desafio Final — Fundamentos de Banco de Dados

Curso: Análise e Desenvolvimento de Sistemas
Ferramentas: PostgreSQL + DBeaver + Python (psycopg2 / pandas / SQLAlchemy)

## Sobre o projeto

Mini-mundo autoral: **Rota Norte Logística**, uma empresa fictícia de gestão de
fretes que trabalha com múltiplas transportadoras parceiras. O projeto cobre
todo o ciclo do módulo: modelagem conceitual, script DDL/DML, e uma bateria de
consultas SQL progressivas (filtros, agregação, JOIN, LEFT JOIN, CTE e Window
Function).

## Estrutura do repositório

| Arquivo | Conteúdo |
|---|---|
| `diagrama_er.png` | Diagrama Entidade-Relacionamento (brModeloWeb) |
| `01_ddl_schema.sql` | Criação das tabelas, com PK, FK, NOT NULL, UNIQUE e CHECK |
| `02_dml_dados.sql` | Povoamento com dados de teste (inclui casos "sem par" propositais) |
| `03_consultas.sql` | 10 consultas práticas cobrindo filtros, agregação, JOIN triplo, LEFT JOIN, CTE e Window Function |

## Modelo de dados

Entidades: `cliente`, `pedido`, `transportadora`, `regiao`, `motorista`,
`entrega`, e as associativas `cotacao` (N:N entre pedido e transportadora) e
`atende_regiao` (N:N entre transportadora e região).

## Como rodar

1. Criar um banco PostgreSQL (ex.: `rota_norte_logistica`).
2. Executar `01_ddl_schema.sql`.
3. Executar `02_dml_dados.sql`.
4. Executar as consultas de `03_consultas.sql` individualmente no DBeaver.
