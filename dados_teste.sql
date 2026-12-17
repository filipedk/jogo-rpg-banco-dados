-- ============================================================================
-- SCRIPT DE TESTE DML / DQL (CARGA DE EXEMPLOS E CONSULTAS DE VERIFICACAO)
-- Execute apos rodar o script principal jogo_rpg_db.sql
-- ============================================================================

USE JogoRPG;
GO

-- Insercao de Usuarios
INSERT INTO USUARIOS (Email, Senha)
VALUES
    ('jogador1@rpg.com', 'senha_hash_123'),
    ('jogador2@rpg.com', 'senha_hash_456');
GO

-- Insercao de Classes
INSERT INTO CLASSES (Nome, Descricao)
VALUES
    ('Guerreiro', 'Especialista em combate corpo a corpo e alta resistencia fisica.'),
    ('Mago', 'Usuario de magias arcanas com alto dano elemental a distancia.'),
    ('Arqueiro', 'Combatente agil com foco em ataques precisos a longa distancia.');
GO

-- Insercao de Habilidades
INSERT INTO HABILIDADES (Nome)
VALUES
    ('Golpe Devastador'),
    ('Escudo Inabalavel'),
    ('Bola de Fogo'),
    ('Chuva de Flechas');
GO

-- Associacao N:N entre Classes e Habilidades
INSERT INTO CLASSES_HABILIDADES (ClasseId, HabilidadeId)
VALUES
    (1, 1), -- Guerreiro -> Golpe Devastador
    (1, 2), -- Guerreiro -> Escudo Inabalavel
    (2, 3), -- Mago -> Bola de Fogo
    (3, 4); -- Arqueiro -> Chuva de Flechas
GO

-- Insercao de Personagens vinculados a Usuarios e Classes
INSERT INTO PERSONAGENS (NomePersonagem, UsuarioId, ClasseId)
VALUES
    ('Arthas', 1, 1),
    ('Merlin', 1, 2),
    ('Sylvanas', 2, 3);
GO

-- Consulta de validacao dos relacionamentos
SELECT
    P.PersonagemId,
    P.NomePersonagem,
    U.Email AS Usuario,
    C.Nome AS Classe,
    H.Nome AS Habilidade
FROM PERSONAGENS P
INNER JOIN USUARIOS U ON P.UsuarioId = U.UsuarioId
INNER JOIN CLASSES C ON P.ClasseId = C.ClasseId
LEFT JOIN CLASSES_HABILIDADES CH ON C.ClasseId = CH.ClasseId
LEFT JOIN HABILIDADES H ON CH.HabilidadeId = H.HabilidadeId;
GO
