# 📚 LibriTech - Sistema de Gestão de Biblioteca Universitária

Projeto desenvolvido como parte da Experiência Prática de Modelagem de Banco de Dados. O objetivo é criar um cenário prático (minimundo) para gerenciar o acervo, usuários e empréstimos de uma biblioteca.

## 📋 Descrição do Projeto
O **LibriTech** automatiza o controle de empréstimos, devoluções e gestão de acervo físico. O sistema garante integridade referencial entre Autores, Livros e Editoras, além de calcular multas por atraso.

## 🛠️ Tecnologias Utilizadas
* **Linguagem:** SQL (Standard/MySQL)
* **Ferramentas:** MySQL Workbench / DB Fiddle / GitHub
* **Conceitos:** Modelagem Relacional, Normalização (3FN), DDL e DML.

## 📂 Estrutura dos Arquivos
1.  **1_create_tables.sql**: Script DDL para criação da estrutura do banco (tabelas e relacionamentos).
2.  **2_insert_data.sql**: Script DML para povoamento inicial com dados fictícios.
3.  **3_queries.sql**: Consultas SQL utilizando JOINs, filtros e ordenação para relatórios.
4.  **4_update_delete.sql**: Exemplos de manipulação de dados com UPDATE e DELETE.

## 🚀 Como Executar
1.  Abra sua ferramenta de SQL preferida (MySQL Workbench, pgAdmin ou online como sqliteonline.com).
2.  Copie e execute o conteúdo de `1_create_tables.sql` para criar o schema.
3.  Copie e execute o conteúdo de `2_insert_data.sql` para inserir os dados.
4.  Execute os scripts de consulta e manipulação conforme a necessidade.

## 👤 Autor
Ronaldo Trindade Dos Santos Junior
Estudante de Ciência da Computação - Cruzeiro do Sul.