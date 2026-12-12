# 🛒 TechStore — Banco de Dados Relacional

Projeto académico desenvolvido na licenciatura em Engenharia de Software com foco na modelagem, normalização e manipulação de um banco de dados relacional para um cenário de e-commerce.

## 🎯 Objetivo
Estruturar uma base de dados íntegra e livre de redundâncias para gerir clientes, categorias, produtos, pedidos e itens vendidos, aplicando boas práticas de engenharia de dados desde a concepção até às consultas analíticas.

## 🗂️ Estrutura do Banco de Dados
O modelo foi normalizado até à **Terceira Forma Normal (3FN)** e contempla as seguintes entidades principais:

- `CLIENTE`: Cadastro e dados de contacto dos clientes.
- `CATEGORIA`: Classificação dos produtos da loja.
- `PRODUTO`: Catálogo de itens, preços e vínculo com categoria (`FK`).
- `PEDIDO`: Registo das compras realizadas, datas e vínculo com o cliente (`FK`).
- `ITEM_PEDIDO`: Tabela associativa que detalha produtos, quantidades e valores unitários de cada pedido (`PK` composta / `FK`).

## 🛠️ Tecnologias e Conceitos Aplicados
- **Modelagem:** DER Conceitual e Lógico, Normalização (1FN, 2FN e 3FN), Integridade Referencial (`PK` / `FK`).
- **Linguagem SQL:**
  - **DDL:** Criação e estruturação de tabelas (`CREATE TABLE`, constraints).
  - **DML:** Carga inicial (`INSERT`) respeitando a hierarquia de chaves estrangeiras, além de atualizações e exclusões seguras (`UPDATE`, `DELETE` com `WHERE`).
  - **DQL:** Consultas relacionais e relatórios utilizando `INNER JOIN`, `WHERE`, `ORDER BY` e `LIMIT`.
- **SGBD:** PostgreSQL / MySQL *(ajuste conforme o que utilizou)*

## 📂 Organização do Repositório
```text
├── der/                 # Imagem ou ficheiro do Diagrama Entidade-Relacionamento
├── scripts/
│   ├── 01_ddl.sql       # Criação das tabelas e chaves
│   ├── 02_dml.sql       # Inserção e manipulação de dados
│   └── 03_dql.sql       # Consultas e relatórios
└── README.md
