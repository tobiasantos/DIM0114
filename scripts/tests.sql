-- =============================================
-- Script de Testes - Regras de Negócio
-- Descrição: Comandos para testar as triggers
-- IMPORTANTE: Execute após business_rules.sql
-- =============================================

PRINT '========================================';
PRINT 'TESTES DAS REGRAS DE NEGÓCIO';
PRINT '========================================';
PRINT '';
PRINT 'Execute cada teste INDIVIDUALMENTE.';
PRINT 'Cada teste deve gerar um ERRO,';
PRINT 'confirmando que a regra funciona.';
PRINT '========================================';
GO

-- =============================================
-- TESTE RN1: Tentar deletar filme com sessões futuras
-- Esperado: ERRO "Não é possível excluir filme com sessões futuras"
-- =============================================

-- Descomente para testar:
-- DELETE FROM FILME WHERE id_filme = 1;

-- =============================================
-- TESTE RN2: Tentar criar sessão com data passada
-- Esperado: ERRO "Sessão só pode ser criada para data presente ou futura"
-- =============================================

-- Descomente para testar:
-- INSERT INTO SESSAO (data_sessao, horario_sessao, id_filme, id_sala)
-- VALUES ('2020-01-01', '14:00:00', 1, 1);

-- =============================================
-- TESTE RN5: Tentar comprar ingresso para sessão passada
-- Esperado: ERRO "Não é possível comprar ingresso para sessão já iniciada"
-- =============================================

-- Para testar RN5, primeiro crie uma sessão no passado:
-- DISABLE TRIGGER trg_sessao_data_futura ON SESSAO;
-- INSERT INTO SESSAO (data_sessao, horario_sessao, id_filme, id_sala) VALUES ('2020-01-01', '14:00:00', 2, 2);
-- ENABLE TRIGGER trg_sessao_data_futura ON SESSAO;

-- Depois tente comprar ingresso (vai falhar):
-- INSERT INTO INGRESSO (id_cliente, id_sessao, id_assento, id_tipo_ingresso)
-- VALUES (1, (SELECT MAX(id_sessao) FROM SESSAO), 65, 1);

-- =============================================
-- TESTE RN6: Tentar comprar mesmo assento duas vezes
-- Esperado: ERRO de violação de UNIQUE constraint
-- =============================================

-- Descomente para testar:
-- INSERT INTO INGRESSO (id_cliente, id_sessao, id_assento, id_tipo_ingresso)
-- VALUES (50, 1, 381, 1);

-- =============================================
-- TESTE RN9: Tentar criar sessão com conflito de horário
-- Esperado: ERRO "Conflito de horário: já existe sessão nesta sala"
-- =============================================

-- Descomente para testar:
-- INSERT INTO SESSAO (data_sessao, horario_sessao, id_filme, id_sala)
-- VALUES ('2025-12-10', '15:00:00', 3, 5);

PRINT '';
PRINT '========================================';
PRINT 'Como testar:';
PRINT '1. Descomente o comando do teste';
PRINT '2. Selecione e execute (F5)';
PRINT '3. Verifique se o erro aparece';
PRINT '4. Comente novamente';
PRINT '========================================';
GO
