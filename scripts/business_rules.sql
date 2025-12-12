-- =============================================
-- Script de Regras de Negócio - Sistema de Cinema
-- Descrição: Triggers para validação das regras de negócio
-- =============================================

-- =============================================
-- Trigger: trg_filme_delete
-- Regra: RN1 - Um filme só pode ser removido se não houverem sessões futuras
-- =============================================

CREATE TRIGGER trg_filme_delete
ON FILME
INSTEAD OF DELETE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1 FROM SESSAO s
        INNER JOIN deleted d ON s.id_filme = d.id_filme
        WHERE s.data_sessao >= CAST(GETDATE() AS DATE)
    )
    BEGIN
        RAISERROR('RN1: Não é possível excluir filme com sessões futuras associadas.', 16, 1);
        RETURN;
    END

    DELETE FROM FILME WHERE id_filme IN (SELECT id_filme FROM deleted);
END;
GO

PRINT 'Trigger trg_filme_delete criada (RN1)';
GO

-- =============================================
-- Trigger: trg_sessao_data_futura
-- Regra: RN2 - Uma sessão só pode ser criada para uma data presente ou futura
-- =============================================

CREATE TRIGGER trg_sessao_data_futura
ON SESSAO
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1 FROM inserted
        WHERE data_sessao < CAST(GETDATE() AS DATE)
    )
    BEGIN
        RAISERROR('RN2: Sessão só pode ser criada para data presente ou futura.', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END
END;
GO

PRINT 'Trigger trg_sessao_data_futura criada (RN2)';
GO

-- =============================================
-- Trigger: trg_ingresso_sessao_valida
-- Regra: RN5 - Um ingresso não pode ser comprado se a sessão já tiver iniciado
-- =============================================

CREATE TRIGGER trg_ingresso_sessao_valida
ON INGRESSO
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1 FROM inserted i
        INNER JOIN SESSAO s ON i.id_sessao = s.id_sessao
        WHERE s.data_sessao < CAST(GETDATE() AS DATE)
           OR (s.data_sessao = CAST(GETDATE() AS DATE)
               AND s.horario_sessao <= CAST(GETDATE() AS TIME))
    )
    BEGIN
        RAISERROR('RN5: Não é possível comprar ingresso para sessão já iniciada.', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END
END;
GO

PRINT 'Trigger trg_ingresso_sessao_valida criada (RN5)';
GO

-- =============================================
-- Trigger: trg_sessao_conflito_horario
-- Regra: RN9 - Duas sessões não podem acontecer ao mesmo tempo na mesma sala
-- =============================================

CREATE TRIGGER trg_sessao_conflito_horario
ON SESSAO
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1 FROM inserted i
        INNER JOIN SESSAO s ON i.id_sala = s.id_sala
            AND i.data_sessao = s.data_sessao
            AND i.id_sessao <> s.id_sessao
        INNER JOIN FILME f ON s.id_filme = f.id_filme
        WHERE i.horario_sessao < DATEADD(MINUTE, f.duracao_min, s.horario_sessao)
          AND DATEADD(MINUTE, (SELECT duracao_min FROM FILME WHERE id_filme = i.id_filme), i.horario_sessao) > s.horario_sessao
    )
    BEGIN
        RAISERROR('RN9: Conflito de horário - já existe sessão nesta sala neste horário.', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END
END;
GO

PRINT 'Trigger trg_sessao_conflito_horario criada (RN9)';
GO

-- =============================================
-- Resumo das Regras de Negócio
-- =============================================

PRINT '';
PRINT '========================================';
PRINT 'Regras de Negócio implementadas:';
PRINT '========================================';
PRINT 'RN1: Filme só pode ser removido sem sessões futuras (trg_filme_delete)';
PRINT 'RN2: Sessão só para data presente ou futura (trg_sessao_data_futura)';
PRINT 'RN5: Ingresso só antes da sessão iniciar (trg_ingresso_sessao_valida)';
PRINT 'RN6: Assento único por sessão (CONSTRAINT UQ_INGRESSO_sessao_assento)';
PRINT 'RN9: Sem conflito de horários na sala (trg_sessao_conflito_horario)';
PRINT '========================================';
PRINT '';
PRINT 'Regras que requerem alteração de tabelas (não implementadas):';
PRINT 'RN3: Duração da sessão >= duração do filme (requer coluna duracao_sessao)';
PRINT 'RN4: Sala deve estar ativa (requer coluna ativa em SALA)';
PRINT 'RN7: Ingresso validado uma única vez (requer coluna validado)';
PRINT 'RN8: Ingressos vencidos/cancelados (requer coluna status)';
PRINT '========================================';
GO
