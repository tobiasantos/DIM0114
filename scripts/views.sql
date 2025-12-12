-- =============================================
-- Script de Views - Sistema de Cinema
-- Descrição: Views úteis para consultas no banco de dados (3FN)
-- =============================================

-- =============================================
-- View: vw_sessoes_completas
-- Descrição: Exibe sessões com informações do filme e sala
-- =============================================

CREATE VIEW vw_sessoes_completas AS
SELECT
    s.id_sessao,
    f.nome_filme,
    f.genero_filme,
    f.duracao_min,
    sl.numero_sala,
    sl.num_assentos AS capacidade_sala,
    s.data_sessao,
    s.horario_sessao
FROM SESSAO s
INNER JOIN FILME f ON s.id_filme = f.id_filme
INNER JOIN SALA sl ON s.id_sala = sl.id_sala;
GO

-- =============================================
-- View: vw_ocupacao_sessoes
-- Descrição: Exibe a ocupação (ingressos vendidos) por sessão
-- =============================================

CREATE VIEW vw_ocupacao_sessoes AS
SELECT
    s.id_sessao,
    f.nome_filme,
    sl.numero_sala,
    s.data_sessao,
    s.horario_sessao,
    COUNT(i.id_ingresso) AS ingressos_vendidos,
    sl.num_assentos AS capacidade_total,
    sl.num_assentos - COUNT(i.id_ingresso) AS assentos_disponiveis,
    CAST(COUNT(i.id_ingresso) * 100.0 / sl.num_assentos AS DECIMAL(5,2)) AS percentual_ocupacao
FROM SESSAO s
INNER JOIN FILME f ON s.id_filme = f.id_filme
INNER JOIN SALA sl ON s.id_sala = sl.id_sala
LEFT JOIN INGRESSO i ON s.id_sessao = i.id_sessao
GROUP BY s.id_sessao, f.nome_filme, sl.numero_sala, s.data_sessao, s.horario_sessao, sl.num_assentos;
GO

-- =============================================
-- View: vw_ingressos_detalhados
-- Descrição: Exibe ingressos com todas as informações relacionadas
-- =============================================

CREATE VIEW vw_ingressos_detalhados AS
SELECT
    i.id_ingresso,
    c.nome_cliente,
    c.email_cliente,
    f.nome_filme,
    f.genero_filme,
    sl.numero_sala,
    s.data_sessao,
    s.horario_sessao,
    a.coordenada AS assento,
    ta.nome_tipo AS tipo_assento,
    ti.nome_tipo AS tipo_ingresso,
    ti.valor_base AS valor_ingresso
FROM INGRESSO i
INNER JOIN CLIENTE c ON i.id_cliente = c.id_cliente
INNER JOIN SESSAO s ON i.id_sessao = s.id_sessao
INNER JOIN FILME f ON s.id_filme = f.id_filme
INNER JOIN SALA sl ON s.id_sala = sl.id_sala
INNER JOIN ASSENTO a ON i.id_assento = a.id_assento
INNER JOIN TIPO_ASSENTO ta ON a.id_tipo_assento = ta.id_tipo_assento
INNER JOIN TIPO_INGRESSO ti ON i.id_tipo_ingresso = ti.id_tipo_ingresso;
GO

-- =============================================
-- View: vw_historico_cliente
-- Descrição: Histórico de compras por cliente
-- =============================================

CREATE VIEW vw_historico_cliente AS
SELECT
    c.id_cliente,
    c.nome_cliente,
    c.email_cliente,
    COUNT(i.id_ingresso) AS total_ingressos,
    SUM(ti.valor_base) AS valor_total_gasto,
    MIN(s.data_sessao) AS primeira_compra,
    MAX(s.data_sessao) AS ultima_compra
FROM CLIENTE c
LEFT JOIN INGRESSO i ON c.id_cliente = i.id_cliente
LEFT JOIN TIPO_INGRESSO ti ON i.id_tipo_ingresso = ti.id_tipo_ingresso
LEFT JOIN SESSAO s ON i.id_sessao = s.id_sessao
GROUP BY c.id_cliente, c.nome_cliente, c.email_cliente;
GO

-- =============================================
-- View: vw_receita_por_filme
-- Descrição: Receita total gerada por cada filme
-- =============================================

CREATE VIEW vw_receita_por_filme AS
SELECT
    f.id_filme,
    f.nome_filme,
    f.genero_filme,
    f.duracao_min,
    COUNT(DISTINCT s.id_sessao) AS total_sessoes,
    COUNT(i.id_ingresso) AS total_ingressos_vendidos,
    ISNULL(SUM(ti.valor_base), 0) AS receita_total
FROM FILME f
LEFT JOIN SESSAO s ON f.id_filme = s.id_filme
LEFT JOIN INGRESSO i ON s.id_sessao = i.id_sessao
LEFT JOIN TIPO_INGRESSO ti ON i.id_tipo_ingresso = ti.id_tipo_ingresso
GROUP BY f.id_filme, f.nome_filme, f.genero_filme, f.duracao_min;
GO

-- =============================================
-- View: vw_receita_por_genero
-- Descrição: Receita agrupada por gênero de filme
-- =============================================

CREATE VIEW vw_receita_por_genero AS
SELECT
    f.genero_filme,
    COUNT(DISTINCT f.id_filme) AS total_filmes,
    COUNT(DISTINCT s.id_sessao) AS total_sessoes,
    COUNT(i.id_ingresso) AS total_ingressos_vendidos,
    ISNULL(SUM(ti.valor_base), 0) AS receita_total
FROM FILME f
LEFT JOIN SESSAO s ON f.id_filme = s.id_filme
LEFT JOIN INGRESSO i ON s.id_sessao = i.id_sessao
LEFT JOIN TIPO_INGRESSO ti ON i.id_tipo_ingresso = ti.id_tipo_ingresso
GROUP BY f.genero_filme;
GO

-- =============================================
-- View: vw_assentos_por_sala
-- Descrição: Distribuição de assentos por tipo em cada sala
-- =============================================

CREATE VIEW vw_assentos_por_sala AS
SELECT
    sl.id_sala,
    sl.numero_sala,
    sl.num_assentos AS capacidade_declarada,
    COUNT(a.id_assento) AS total_assentos_cadastrados,
    SUM(CASE WHEN ta.nome_tipo = 'Normal' THEN 1 ELSE 0 END) AS assentos_normal,
    SUM(CASE WHEN ta.nome_tipo = 'VIP' THEN 1 ELSE 0 END) AS assentos_vip,
    SUM(CASE WHEN ta.nome_tipo = 'Premium' THEN 1 ELSE 0 END) AS assentos_premium
FROM SALA sl
LEFT JOIN ASSENTO a ON sl.id_sala = a.id_sala
LEFT JOIN TIPO_ASSENTO ta ON a.id_tipo_assento = ta.id_tipo_assento
GROUP BY sl.id_sala, sl.numero_sala, sl.num_assentos;
GO

-- =============================================
-- View: vw_sessoes_do_dia
-- Descrição: Sessões programadas para a data atual
-- =============================================

CREATE VIEW vw_sessoes_do_dia AS
SELECT
    s.id_sessao,
    f.nome_filme,
    f.genero_filme,
    f.duracao_min,
    sl.numero_sala,
    s.horario_sessao,
    sl.num_assentos AS capacidade,
    COUNT(i.id_ingresso) AS vendidos,
    sl.num_assentos - COUNT(i.id_ingresso) AS disponiveis
FROM SESSAO s
INNER JOIN FILME f ON s.id_filme = f.id_filme
INNER JOIN SALA sl ON s.id_sala = sl.id_sala
LEFT JOIN INGRESSO i ON s.id_sessao = i.id_sessao
WHERE s.data_sessao = CAST(GETDATE() AS DATE)
GROUP BY s.id_sessao, f.nome_filme, f.genero_filme, f.duracao_min, sl.numero_sala, s.horario_sessao, sl.num_assentos;
GO

-- =============================================
-- View: vw_vendas_por_tipo_ingresso
-- Descrição: Resumo de vendas por tipo de ingresso (Inteira/Meia)
-- =============================================

CREATE VIEW vw_vendas_por_tipo_ingresso AS
SELECT
    ti.nome_tipo AS tipo_ingresso,
    ti.valor_base,
    COUNT(i.id_ingresso) AS quantidade_vendida,
    SUM(ti.valor_base) AS valor_total
FROM TIPO_INGRESSO ti
LEFT JOIN INGRESSO i ON ti.id_tipo_ingresso = i.id_tipo_ingresso
GROUP BY ti.id_tipo_ingresso, ti.nome_tipo, ti.valor_base;
GO

-- =============================================
-- View: vw_filmes_em_cartaz
-- Descrição: Filmes que possuem sessões programadas
-- =============================================

CREATE VIEW vw_filmes_em_cartaz AS
SELECT DISTINCT
    f.id_filme,
    f.nome_filme,
    f.genero_filme,
    f.duracao_min,
    COUNT(DISTINCT s.id_sessao) AS total_sessoes,
    MIN(s.data_sessao) AS primeira_sessao,
    MAX(s.data_sessao) AS ultima_sessao
FROM FILME f
INNER JOIN SESSAO s ON f.id_filme = s.id_filme
GROUP BY f.id_filme, f.nome_filme, f.genero_filme, f.duracao_min;
GO

-- =============================================
-- View: vw_tipos_assento
-- Descrição: Lista os tipos de assento disponíveis
-- =============================================

CREATE VIEW vw_tipos_assento AS
SELECT
    ta.id_tipo_assento,
    ta.nome_tipo,
    COUNT(a.id_assento) AS total_assentos
FROM TIPO_ASSENTO ta
LEFT JOIN ASSENTO a ON ta.id_tipo_assento = a.id_tipo_assento
GROUP BY ta.id_tipo_assento, ta.nome_tipo;
GO

-- =============================================
-- View: vw_tipos_ingresso
-- Descrição: Lista os tipos de ingresso com valores
-- =============================================

CREATE VIEW vw_tipos_ingresso AS
SELECT
    ti.id_tipo_ingresso,
    ti.nome_tipo,
    ti.valor_base,
    COUNT(i.id_ingresso) AS total_vendidos
FROM TIPO_INGRESSO ti
LEFT JOIN INGRESSO i ON ti.id_tipo_ingresso = i.id_tipo_ingresso
GROUP BY ti.id_tipo_ingresso, ti.nome_tipo, ti.valor_base;
GO

PRINT 'Todas as 12 views foram criadas com sucesso!';
