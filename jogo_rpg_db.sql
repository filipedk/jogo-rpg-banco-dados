-- ============================================================================
-- PROJETO: BANCO DE DADOS PARA JOGO DE RPG ONLINE
-- UNIDADE CURRICULAR: BANCO DE DADOS (SENAI - DESEND T01 RN)
-- ESTUDANTE: LUIS FILIPE BARBOSA DO NASCIMENTO
-- SGBD ALVO: MICROSOFT SQL SERVER (T-SQL / SSMS)
-- ============================================================================

-- 1. Criacao e selecao do banco de dados
CREATE DATABASE JogoRPG;
GO

USE JogoRPG;
GO

-- ============================================================================
-- 2. CRIACAO DAS TABELAS INDEPENDENTES (SEM CHAVE ESTRANGEIRA)
-- ============================================================================

-- Tabela USUARIOS (1:N com PERSONAGENS)
CREATE TABLE USUARIOS
(
    UsuarioId INT PRIMARY KEY IDENTITY(1,1),
    Email     VARCHAR(150) NOT NULL UNIQUE,
    Senha     VARCHAR(255) NOT NULL
);
GO

-- Tabela CLASSES (1:N com PERSONAGENS e N:N com HABILIDADES)
CREATE TABLE CLASSES
(
    ClasseId  INT PRIMARY KEY IDENTITY(1,1),
    Nome      VARCHAR(100) NOT NULL UNIQUE,
    Descricao VARCHAR(255) NOT NULL
);
GO

-- Tabela HABILIDADES (N:N com CLASSES via CLASSES_HABILIDADES)
CREATE TABLE HABILIDADES
(
    HabilidadeId INT PRIMARY KEY IDENTITY(1,1),
    Nome         VARCHAR(100) NOT NULL UNIQUE
);
GO

-- ============================================================================
-- 3. CRIACAO DAS TABELAS DEPENDENTES E ASSOCIATIVA (CHAVES ESTRANGEIRAS)
-- ============================================================================

-- Tabela PERSONAGENS (pertence a um USUARIO e a uma CLASSE)
CREATE TABLE PERSONAGENS
(
    PersonagemId   INT PRIMARY KEY IDENTITY(1,1),
    NomePersonagem VARCHAR(100) NOT NULL UNIQUE,
    UsuarioId      INT NOT NULL,
    ClasseId       INT NOT NULL,
    CONSTRAINT FK_Personagens_Usuarios FOREIGN KEY (UsuarioId) REFERENCES USUARIOS(UsuarioId),
    CONSTRAINT FK_Personagens_Classes  FOREIGN KEY (ClasseId)  REFERENCES CLASSES(ClasseId)
);
GO

-- Tabela associativa CLASSES_HABILIDADES (resolve relacionamento N:N)
CREATE TABLE CLASSES_HABILIDADES
(
    ClasseId     INT NOT NULL,
    HabilidadeId INT NOT NULL,
    CONSTRAINT PK_Classes_Habilidades PRIMARY KEY (ClasseId, HabilidadeId),
    CONSTRAINT FK_ClassesHabilidades_Classes     FOREIGN KEY (ClasseId)     REFERENCES CLASSES(ClasseId),
    CONSTRAINT FK_ClassesHabilidades_Habilidades FOREIGN KEY (HabilidadeId) REFERENCES HABILIDADES(HabilidadeId)
);
GO
