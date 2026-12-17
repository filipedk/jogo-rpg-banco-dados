# Banco de Dados - Jogo de RPG Online

**Unidade Curricular:** Banco de Dados (SENAI - DESEND T01 RN)  
**Estudante:** Luis Filipe Barbosa do Nascimento  
**Repositório Oficial:** https://github.com/filipedk/jogo-rpg-banco-dados  

---

## 1. Objetivo do Projeto

Implementação física (DDL) da estrutura de banco de dados relacional para um sistema de **Jogo de RPG Online**, utilizando comandos SQL Server (T-SQL) baseados fielmente no diagrama Entidade-Relacionamento e no modelo lógico especificados na atividade.

---

## 2. Estrutura das Tabelas e Relacionamentos

Seguindo o diagrama oficial em `diagramas/diagram_jogo_RPG.png`, o banco `JogoRPG` é composto por 5 tabelas:

| Tabela | Colunas e Tipos | Chaves e Restrições | Relacionamentos |
| :--- | :--- | :--- | :--- |
| `USUARIOS` | `UsuarioId INT`, `Email VARCHAR(150)`, `Senha VARCHAR(255)` | PK: `UsuarioId` (`IDENTITY`), `Email` `NOT NULL UNIQUE`, `Senha` `NOT NULL` | `1:N` com `PERSONAGENS` |
| `CLASSES` | `ClasseId INT`, `Nome VARCHAR(100)`, `Descricao VARCHAR(255)` | PK: `ClasseId` (`IDENTITY`), `Nome` `NOT NULL UNIQUE`, `Descricao` `NOT NULL` | `1:N` com `PERSONAGENS`, `N:N` com `HABILIDADES` |
| `HABILIDADES` | `HabilidadeId INT`, `Nome VARCHAR(100)` | PK: `HabilidadeId` (`IDENTITY`), `Nome` `NOT NULL UNIQUE` | `N:N` com `CLASSES` |
| `PERSONAGENS` | `PersonagemId INT`, `NomePersonagem VARCHAR(100)`, `UsuarioId INT`, `ClasseId INT` | PK: `PersonagemId` (`IDENTITY`), `NomePersonagem` `NOT NULL UNIQUE`, FKs: `UsuarioId`, `ClasseId` | Pertence a 1 `USUARIOS` e 1 `CLASSES` |
| `CLASSES_HABILIDADES` | `ClasseId INT`, `HabilidadeId INT` | PK composta: `(ClasseId, HabilidadeId)`, FKs: `ClasseId`, `HabilidadeId` | Tabela associativa que resolve `CLASSES N:N HABILIDADES` |

---

## 3. Arquivos do Repositório

- `jogo_rpg_db.sql`: Script DDL principal com criação do banco `JogoRPG` e das 5 tabelas com chaves primárias, chaves estrangeiras e restrições de integridade.
- `dados_teste.sql`: Script DML/DQL opcional com inserções de exemplo e consulta `JOIN` para validar os relacionamentos `1:N` e `N:N`.
- `diagramas/diagram_jogo_RPG.png`: Diagrama MER e Modelo Lógico de referência da atividade.

---

## 4. Como Executar no SQL Server Management Studio (SSMS)

1. Abra o **SQL Server Management Studio (SSMS)** e conecte-se à instância local do SQL Server.
2. Abra o arquivo `jogo_rpg_db.sql` (menu `Arquivo` -> `Abrir` -> `Arquivo...`).
3. Execute o script completo clicando em **Executar** (ou pressionando `F5`).
4. Opcionalmente, execute `dados_teste.sql` para inserir registros de exemplo e visualizar a junção entre personagens, usuários, classes e habilidades.
