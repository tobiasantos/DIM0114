-- =============================================
-- Script de Criação de Tabelas - Sistema de Cinema
-- Descrição: Cria todas as tabelas do banco de dados (3FN)
-- Ordem: SALA → FILME → CLIENTE → TIPO_ASSENTO → TIPO_INGRESSO → SESSAO → ASSENTO → INGRESSO
-- =============================================

-- =============================================
-- 1. ENTIDADES DE DADOS PRINCIPAIS
-- =============================================

-- =============================================
-- Tabela: SALA
-- Descrição: Armazena informações das salas de cinema
-- =============================================

CREATE TABLE SALA (
    id_sala INT IDENTITY(1,1) PRIMARY KEY,
    numero_sala INT NOT NULL,
    num_assentos INT NOT NULL,

    -- Constraints
    CONSTRAINT CK_SALA_numero_sala CHECK (numero_sala > 0),
    CONSTRAINT CK_SALA_num_assentos CHECK (num_assentos > 0),
    CONSTRAINT UQ_SALA_numero_sala UNIQUE (numero_sala)
);
GO

-- =============================================
-- Tabela: FILME
-- Descrição: Armazena o catálogo de filmes disponíveis
-- =============================================

CREATE TABLE FILME (
    id_filme INT IDENTITY(1,1) PRIMARY KEY,
    nome_filme VARCHAR(200) NOT NULL,
    genero_filme VARCHAR(50) NOT NULL,
    duracao_min INT NOT NULL,

    -- Constraints
    CONSTRAINT CK_FILME_duracao_min CHECK (duracao_min > 0),
    CONSTRAINT CK_FILME_genero_filme CHECK (genero_filme IN (
        'Ação',
        'Comédia',
        'Drama',
        'Terror',
        'Ficção Científica',
        'Romance',
        'Animação',
        'Suspense'
    ))
);
GO

-- =============================================
-- Tabela: CLIENTE
-- Descrição: Armazena informações dos clientes do cinema
-- =============================================

CREATE TABLE CLIENTE (
    id_cliente INT IDENTITY(1,1) PRIMARY KEY,
    nome_cliente VARCHAR(200) NOT NULL,
    cpf VARCHAR(11) NOT NULL,
    email_cliente VARCHAR(100) NOT NULL,

    -- Constraints
    CONSTRAINT UQ_CLIENTE_cpf UNIQUE (cpf),
    CONSTRAINT UQ_CLIENTE_email UNIQUE (email_cliente),
    CONSTRAINT CK_CLIENTE_cpf CHECK (LEN(cpf) = 11 AND cpf NOT LIKE '%[^0-9]%'),
    CONSTRAINT CK_CLIENTE_email CHECK (email_cliente LIKE '%@%.%')
);
GO

-- =============================================
-- 2. ENTIDADES DE NORMALIZAÇÃO (3FN)
-- =============================================

-- =============================================
-- Tabela: TIPO_ASSENTO
-- Descrição: Elimina a redundância do nome do tipo de assento
-- Propósito: Normalização para 3FN
-- =============================================

CREATE TABLE TIPO_ASSENTO (
    id_tipo_assento INT IDENTITY(1,1) PRIMARY KEY,
    nome_tipo VARCHAR(20) NOT NULL,

    -- Constraints
    CONSTRAINT UQ_TIPO_ASSENTO_nome UNIQUE (nome_tipo)
);
GO

-- =============================================
-- Tabela: TIPO_INGRESSO
-- Descrição: Elimina a dependência transitiva do preço
-- Propósito: Normalização para 3FN
-- =============================================

CREATE TABLE TIPO_INGRESSO (
    id_tipo_ingresso INT IDENTITY(1,1) PRIMARY KEY,
    nome_tipo VARCHAR(20) NOT NULL,
    valor_base DECIMAL(10,2) NOT NULL,

    -- Constraints
    CONSTRAINT UQ_TIPO_INGRESSO_nome UNIQUE (nome_tipo),
    CONSTRAINT CK_TIPO_INGRESSO_valor CHECK (valor_base > 0)
);
GO

-- =============================================
-- 3. ENTIDADES RELACIONAIS E TRANSACIONAIS
-- =============================================

-- =============================================
-- Tabela: SESSAO
-- Descrição: Armazena as sessões de exibição dos filmes
-- Regra: Requer lógica de aplicação/trigger para evitar choque de horários
-- =============================================

CREATE TABLE SESSAO (
    id_sessao INT IDENTITY(1,1) PRIMARY KEY,
    data_sessao DATE NOT NULL,
    horario_sessao TIME NOT NULL,
    id_filme INT NOT NULL,
    id_sala INT NOT NULL,

    -- Foreign Keys
    CONSTRAINT FK_SESSAO_FILME FOREIGN KEY (id_filme)
        REFERENCES FILME(id_filme),
    CONSTRAINT FK_SESSAO_SALA FOREIGN KEY (id_sala)
        REFERENCES SALA(id_sala)
);
GO

-- =============================================
-- Tabela: ASSENTO
-- Descrição: Armazena os assentos de cada sala
-- Restrição: UK (id_sala, coordenada) - coordenada única por sala
-- =============================================

CREATE TABLE ASSENTO (
    id_assento INT IDENTITY(1,1) PRIMARY KEY,
    coordenada VARCHAR(10) NOT NULL,
    id_sala INT NOT NULL,
    id_tipo_assento INT NOT NULL,

    -- Foreign Keys
    CONSTRAINT FK_ASSENTO_SALA FOREIGN KEY (id_sala)
        REFERENCES SALA(id_sala),
    CONSTRAINT FK_ASSENTO_TIPO FOREIGN KEY (id_tipo_assento)
        REFERENCES TIPO_ASSENTO(id_tipo_assento),

    -- Constraints
    CONSTRAINT UQ_ASSENTO_coordenada_sala UNIQUE (id_sala, coordenada)
);
GO

-- =============================================
-- Tabela: INGRESSO
-- Descrição: Armazena os ingressos vendidos
-- Restrição: UK (id_sessao, id_assento) - assento único por sessão
-- =============================================

CREATE TABLE INGRESSO (
    id_ingresso INT IDENTITY(1,1) PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_sessao INT NOT NULL,
    id_assento INT NOT NULL,
    id_tipo_ingresso INT NOT NULL,

    -- Foreign Keys
    CONSTRAINT FK_INGRESSO_CLIENTE FOREIGN KEY (id_cliente)
        REFERENCES CLIENTE(id_cliente),
    CONSTRAINT FK_INGRESSO_SESSAO FOREIGN KEY (id_sessao)
        REFERENCES SESSAO(id_sessao),
    CONSTRAINT FK_INGRESSO_ASSENTO FOREIGN KEY (id_assento)
        REFERENCES ASSENTO(id_assento),
    CONSTRAINT FK_INGRESSO_TIPO FOREIGN KEY (id_tipo_ingresso)
        REFERENCES TIPO_INGRESSO(id_tipo_ingresso),

    -- Constraints
    CONSTRAINT UQ_INGRESSO_sessao_assento UNIQUE (id_sessao, id_assento)
);
GO

PRINT 'Todas as 8 tabelas foram criadas com sucesso!';
PRINT 'Estrutura normalizada em 3FN.';
