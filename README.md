Este projeto consiste na modelagem e implementação de um banco de dados relacional para um sistema de gerenciamento de viagens. O objetivo foi aplicar conceitos fundamentais de Banco de Dados utilizando SQL, com foco em integridade referencial, organização estrutural e boas práticas de modelagem.

O sistema simula o funcionamento básico de uma plataforma de reservas de viagens, permitindo o cadastro de usuários, destinos turísticos e a realização de reservas vinculadas.

🎯 Objetivos do Projeto

Desenvolver a modelagem relacional de um sistema real

Aplicar chaves primárias e estrangeiras

Garantir integridade referencial entre tabelas

Utilizar constraints como NOT NULL, UNIQUE e AUTO_INCREMENT

Executar consultas com JOIN e funções agregadas

🏗 Estrutura do Banco

O banco de dados é composto por três tabelas principais:

usuarios

Cadastro de clientes

Email com restrição UNIQUE

Dados de identificação e nascimento

destinos

Cadastro de destinos turísticos

Informações de localização e preço

reservas

Relacionamento entre usuários e destinos

Controle de status da reserva

Integridade garantida por FOREIGN KEY

🛠 Tecnologias Utilizadas

MySQL / MariaDB

phpMyAdmin

SQL (DDL e DML)

💡 Conceitos Aplicados

Modelagem relacional

Integridade referencial

INNER JOIN

Funções de agregação (MAX, TIMESTAMPDIFF)

Manipulação de dados (INSERT, UPDATE, DELETE)

Controle de constraints

🚀 Aprendizados

Durante o desenvolvimento, foram trabalhados e solucionados erros relacionados a:

Violação de chave estrangeira

Duplicidade de chave primária

Restrição UNIQUE

Tipos de dados incorretos

Estruturação correta de consultas SQL

O projeto reforça a importância da organização estrutural do banco de dados e da hierarquia entre tabelas pai e filha.
