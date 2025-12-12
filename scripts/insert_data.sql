-- =============================================
-- Script de População de Dados - Sistema de Cinema
-- Descrição: Insere dados mockados em todas as tabelas (3FN)
-- Ordem: SALA → FILME → CLIENTE → TIPO_ASSENTO → TIPO_INGRESSO → SESSAO → ASSENTO → INGRESSO
-- =============================================

-- =============================================
-- 1. ENTIDADES DE DADOS PRINCIPAIS
-- =============================================

-- =============================================
-- Inserção de dados: SALA
-- Descrição: 5 salas com diferentes capacidades
-- =============================================

INSERT INTO SALA (numero_sala, num_assentos) VALUES
(1, 50),
(2, 80),
(3, 100),
(4, 150),
(5, 200);
GO

PRINT '5 salas inseridas com sucesso!';
GO

-- =============================================
-- Inserção de dados: FILME
-- Descrição: 20 filmes de diversos gêneros
-- =============================================

INSERT INTO FILME (nome_filme, genero_filme, duracao_min) VALUES
('Vingadores: Ultimato', 'Ação', 181),
('Deadpool 3', 'Ação', 128),
('Se Beber, Não Case!', 'Comédia', 100),
('Superbad', 'Comédia', 113),
('O Poderoso Chefão', 'Drama', 175),
('Clube da Luta', 'Drama', 139),
('O Iluminado', 'Terror', 146),
('Invocação do Mal', 'Terror', 112),
('Interestelar', 'Ficção Científica', 169),
('Matrix', 'Ficção Científica', 136),
('Titanic', 'Romance', 195),
('Diário de uma Paixão', 'Romance', 123),
('Toy Story', 'Animação', 81),
('Procurando Nemo', 'Animação', 100),
('Seven - Os Sete Crimes Capitais', 'Suspense', 127),
('O Sexto Sentido', 'Suspense', 107),
('Mad Max: Estrada da Fúria', 'Ação', 120),
('Parasita', 'Drama', 132),
('A Bruxa de Blair', 'Terror', 81),
('Blade Runner 2049', 'Ficção Científica', 164);
GO

PRINT '20 filmes inseridos com sucesso!';
GO

-- =============================================
-- Inserção de dados: CLIENTE
-- Descrição: 100 clientes mockados
-- =============================================

INSERT INTO CLIENTE (nome_cliente, cpf, email_cliente) VALUES
('Ana Silva', '12345678901', 'ana.silva@email.com'),
('Bruno Santos', '23456789012', 'bruno.santos@email.com'),
('Carlos Oliveira', '34567890123', 'carlos.oliveira@email.com'),
('Daniela Costa', '45678901234', 'daniela.costa@email.com'),
('Eduardo Pereira', '56789012345', 'eduardo.pereira@email.com'),
('Fernanda Lima', '67890123456', 'fernanda.lima@email.com'),
('Gabriel Souza', '78901234567', 'gabriel.souza@email.com'),
('Helena Rodrigues', '89012345678', 'helena.rodrigues@email.com'),
('Igor Alves', '90123456789', 'igor.alves@email.com'),
('Juliana Martins', '01234567890', 'juliana.martins@email.com'),
('Lucas Ferreira', '11234567891', 'lucas.ferreira@email.com'),
('Mariana Gomes', '12334567892', 'mariana.gomes@email.com'),
('Nicolas Barbosa', '13234567893', 'nicolas.barbosa@email.com'),
('Olivia Ribeiro', '14234567894', 'olivia.ribeiro@email.com'),
('Pedro Carvalho', '15234567895', 'pedro.carvalho@email.com'),
('Rafaela Dias', '16234567896', 'rafaela.dias@email.com'),
('Sergio Mendes', '17234567897', 'sergio.mendes@email.com'),
('Tatiana Araujo', '18234567898', 'tatiana.araujo@email.com'),
('Ulisses Castro', '19234567899', 'ulisses.castro@email.com'),
('Vanessa Rocha', '20234567800', 'vanessa.rocha@email.com'),
('William Cunha', '21234567801', 'william.cunha@email.com'),
('Xavier Moreira', '22234567802', 'xavier.moreira@email.com'),
('Yasmin Pinto', '23234567803', 'yasmin.pinto@email.com'),
('Zeca Freitas', '24234567804', 'zeca.freitas@email.com'),
('Amanda Azevedo', '25234567805', 'amanda.azevedo@email.com'),
('Bernardo Lopes', '26234567806', 'bernardo.lopes@email.com'),
('Camila Cardoso', '27234567807', 'camila.cardoso@email.com'),
('Diego Teixeira', '28234567808', 'diego.teixeira@email.com'),
('Elisa Monteiro', '29234567809', 'elisa.monteiro@email.com'),
('Fabio Nunes', '30234567810', 'fabio.nunes@email.com'),
('Giovana Correia', '31234567811', 'giovana.correia@email.com'),
('Henrique Ramos', '32234567812', 'henrique.ramos@email.com'),
('Isabela Castro', '33234567813', 'isabela.castro@email.com'),
('Joao Pires', '34234567814', 'joao.pires@email.com'),
('Karen Batista', '35234567815', 'karen.batista@email.com'),
('Leonardo Farias', '36234567816', 'leonardo.farias@email.com'),
('Melissa Moura', '37234567817', 'melissa.moura@email.com'),
('Natalia Viana', '38234567818', 'natalia.viana@email.com'),
('Otavio Campos', '39234567819', 'otavio.campos@email.com'),
('Paula Duarte', '40234567820', 'paula.duarte@email.com'),
('Ricardo Medeiros', '41234567821', 'ricardo.medeiros@email.com'),
('Silvia Fernandes', '42234567822', 'silvia.fernandes@email.com'),
('Thiago Cavalcanti', '43234567823', 'thiago.cavalcanti@email.com'),
('Ursula Nascimento', '44234567824', 'ursula.nascimento@email.com'),
('Vitor Barros', '45234567825', 'vitor.barros@email.com'),
('Wanda Macedo', '46234567826', 'wanda.macedo@email.com'),
('Yuri Silva', '47234567827', 'yuri.silva@email.com'),
('Zaira Soares', '48234567828', 'zaira.soares@email.com'),
('Adriano Reis', '49234567829', 'adriano.reis@email.com'),
('Bruna Machado', '50234567830', 'bruna.machado@email.com'),
('Cesar Torres', '51234567831', 'cesar.torres@email.com'),
('Debora Santana', '52234567832', 'debora.santana@email.com'),
('Enzo Fonseca', '53234567833', 'enzo.fonseca@email.com'),
('Flavia Guedes', '54234567834', 'flavia.guedes@email.com'),
('Guilherme Porto', '55234567835', 'guilherme.porto@email.com'),
('Heloisa Tavares', '56234567836', 'heloisa.tavares@email.com'),
('Ivo Sales', '57234567837', 'ivo.sales@email.com'),
('Jessica Miranda', '58234567838', 'jessica.miranda@email.com'),
('Kevin Brito', '59234567839', 'kevin.brito@email.com'),
('Larissa Domingues', '60234567840', 'larissa.domingues@email.com'),
('Murilo Andrade', '61234567841', 'murilo.andrade@email.com'),
('Nina Xavier', '62234567842', 'nina.xavier@email.com'),
('Orlando Amaral', '63234567843', 'orlando.amaral@email.com'),
('Priscila Jorge', '64234567844', 'priscila.jorge@email.com'),
('Quirino Bezerra', '65234567845', 'quirino.bezerra@email.com'),
('Renata Nogueira', '66234567846', 'renata.nogueira@email.com'),
('Samuel Melo', '67234567847', 'samuel.melo@email.com'),
('Talita Cruz', '68234567848', 'talita.cruz@email.com'),
('Umberto Guimaraes', '69234567849', 'umberto.guimaraes@email.com'),
('Valeria Paiva', '70234567850', 'valeria.paiva@email.com'),
('Wagner Siqueira', '71234567851', 'wagner.siqueira@email.com'),
('Ximena Assis', '72234567852', 'ximena.assis@email.com'),
('Yan Braga', '73234567853', 'yan.braga@email.com'),
('Zilda Caldeira', '74234567854', 'zilda.caldeira@email.com'),
('Arthur Matos', '75234567855', 'arthur.matos@email.com'),
('Beatriz Figueiredo', '76234567856', 'beatriz.figueiredo@email.com'),
('Caio Leite', '77234567857', 'caio.leite@email.com'),
('Denise Cabral', '78234567858', 'denise.cabral@email.com'),
('Emerson Rangel', '79234567859', 'emerson.rangel@email.com'),
('Fatima Godoy', '80234567860', 'fatima.godoy@email.com'),
('Geraldo Neves', '81234567861', 'geraldo.neves@email.com'),
('Hilda Esteves', '82234567862', 'hilda.esteves@email.com'),
('Isaac Leal', '83234567863', 'isaac.leal@email.com'),
('Joana Vasques', '84234567864', 'joana.vasques@email.com'),
('Kleber Pacheco', '85234567865', 'kleber.pacheco@email.com'),
('Luana Barreto', '86234567866', 'luana.barreto@email.com'),
('Marcos Camargo', '87234567867', 'marcos.camargo@email.com'),
('Norma Gusmao', '88234567868', 'norma.gusmao@email.com'),
('Osmar Rios', '89234567869', 'osmar.rios@email.com'),
('Patricia Veloso', '90234567870', 'patricia.veloso@email.com'),
('Quintino Flores', '91234567871', 'quintino.flores@email.com'),
('Rosa Queiroz', '92234567872', 'rosa.queiroz@email.com'),
('Saulo Vargas', '93234567873', 'saulo.vargas@email.com'),
('Teresa Bueno', '94234567874', 'teresa.bueno@email.com'),
('Ubirajara Costa', '95234567875', 'ubirajara.costa@email.com'),
('Vera Nobre', '96234567876', 'vera.nobre@email.com'),
('Waldir Pessoa', '97234567877', 'waldir.pessoa@email.com'),
('Xuxa Lins', '98234567878', 'xuxa.lins@email.com'),
('Yolanda Morais', '99234567879', 'yolanda.morais@email.com');
GO

PRINT '100 clientes inseridos com sucesso!';
GO

-- =============================================
-- 2. ENTIDADES DE NORMALIZAÇÃO (3FN)
-- =============================================

-- =============================================
-- Inserção de dados: TIPO_ASSENTO
-- Descrição: Tipos de assento disponíveis
-- IDs: 1=Normal, 2=VIP, 3=Premium
-- =============================================

INSERT INTO TIPO_ASSENTO (nome_tipo) VALUES
('Normal'),
('VIP'),
('Premium');
GO

PRINT '3 tipos de assento inseridos com sucesso!';
GO

-- =============================================
-- Inserção de dados: TIPO_INGRESSO
-- Descrição: Tipos de ingresso com valores base
-- IDs: 1=Inteira, 2=Meia
-- =============================================

INSERT INTO TIPO_INGRESSO (nome_tipo, valor_base) VALUES
('Inteira', 40.00),
('Meia', 20.00);
GO

PRINT '2 tipos de ingresso inseridos com sucesso!';
GO

-- =============================================
-- 3. ENTIDADES RELACIONAIS E TRANSACIONAIS
-- =============================================

-- =============================================
-- Inserção de dados: SESSAO
-- Descrição: 50 sessões distribuídas entre filmes e salas
-- =============================================

INSERT INTO SESSAO (data_sessao, horario_sessao, id_filme, id_sala) VALUES
('2025-12-10', '14:00:00', 1, 5),
('2025-12-10', '17:30:00', 1, 5),
('2025-12-10', '21:00:00', 1, 4),
('2025-12-10', '15:00:00', 2, 3),
('2025-12-10', '19:00:00', 2, 3),
('2025-12-10', '16:00:00', 3, 1),
('2025-12-10', '20:00:00', 3, 2),
('2025-12-10', '18:00:00', 4, 2),
('2025-12-10', '22:00:00', 4, 1),
('2025-12-10', '14:30:00', 5, 4),
('2025-12-11', '15:00:00', 6, 3),
('2025-12-11', '18:30:00', 6, 3),
('2025-12-11', '14:00:00', 7, 2),
('2025-12-11', '19:30:00', 7, 2),
('2025-12-11', '16:00:00', 8, 1),
('2025-12-11', '21:00:00', 8, 1),
('2025-12-11', '17:00:00', 9, 5),
('2025-12-11', '20:30:00', 9, 4),
('2025-12-11', '15:30:00', 10, 3),
('2025-12-11', '19:00:00', 10, 3),
('2025-12-12', '14:00:00', 11, 4),
('2025-12-12', '18:00:00', 11, 5),
('2025-12-12', '15:00:00', 12, 2),
('2025-12-12', '19:30:00', 12, 2),
('2025-12-12', '16:00:00', 13, 1),
('2025-12-12', '20:00:00', 13, 1),
('2025-12-12', '17:00:00', 14, 3),
('2025-12-12', '21:00:00', 14, 3),
('2025-12-12', '14:30:00', 15, 2),
('2025-12-12', '18:30:00', 15, 2),
('2025-12-13', '15:00:00', 16, 1),
('2025-12-13', '19:00:00', 16, 1),
('2025-12-13', '16:00:00', 17, 4),
('2025-12-13', '20:00:00', 17, 5),
('2025-12-13', '14:00:00', 18, 3),
('2025-12-13', '18:00:00', 18, 3),
('2025-12-13', '17:00:00', 19, 2),
('2025-12-13', '21:30:00', 19, 2),
('2025-12-13', '15:30:00', 20, 5),
('2025-12-13', '19:30:00', 20, 4),
('2025-12-14', '14:00:00', 1, 5),
('2025-12-14', '18:00:00', 2, 3),
('2025-12-14', '15:00:00', 5, 4),
('2025-12-14', '19:00:00', 9, 5),
('2025-12-14', '16:00:00', 10, 3),
('2025-12-14', '20:00:00', 13, 1),
('2025-12-14', '17:00:00', 15, 2),
('2025-12-14', '21:00:00', 17, 4),
('2025-12-14', '14:30:00', 18, 3),
('2025-12-14', '22:00:00', 20, 5);
GO

PRINT '50 sessões inseridas com sucesso!';
GO

-- =============================================
-- Inserção de dados: ASSENTO
-- Descrição: Assentos para cada sala (total: 580 assentos)
-- Tipos: 1=Normal, 2=VIP, 3=Premium
-- =============================================

-- Sala 1: 50 assentos (5 fileiras x 10 colunas)
-- Fileiras A-B: Normal, Fileira C: VIP, Fileiras D-E: Normal
INSERT INTO ASSENTO (coordenada, id_sala, id_tipo_assento) VALUES
('A1', 1, 1), ('A2', 1, 1), ('A3', 1, 1), ('A4', 1, 1), ('A5', 1, 1),
('A6', 1, 1), ('A7', 1, 1), ('A8', 1, 1), ('A9', 1, 1), ('A10', 1, 1),
('B1', 1, 1), ('B2', 1, 1), ('B3', 1, 1), ('B4', 1, 1), ('B5', 1, 1),
('B6', 1, 1), ('B7', 1, 1), ('B8', 1, 1), ('B9', 1, 1), ('B10', 1, 1),
('C1', 1, 2), ('C2', 1, 2), ('C3', 1, 2), ('C4', 1, 2), ('C5', 1, 2),
('C6', 1, 2), ('C7', 1, 2), ('C8', 1, 2), ('C9', 1, 2), ('C10', 1, 2),
('D1', 1, 1), ('D2', 1, 1), ('D3', 1, 1), ('D4', 1, 1), ('D5', 1, 1),
('D6', 1, 1), ('D7', 1, 1), ('D8', 1, 1), ('D9', 1, 1), ('D10', 1, 1),
('E1', 1, 1), ('E2', 1, 1), ('E3', 1, 1), ('E4', 1, 1), ('E5', 1, 1),
('E6', 1, 1), ('E7', 1, 1), ('E8', 1, 1), ('E9', 1, 1), ('E10', 1, 1);

-- Sala 2: 80 assentos (8 fileiras x 10 colunas)
-- Fileiras A-C: Normal, Fileiras D-E: VIP, Fileiras F-H: Normal
INSERT INTO ASSENTO (coordenada, id_sala, id_tipo_assento) VALUES
('A1', 2, 1), ('A2', 2, 1), ('A3', 2, 1), ('A4', 2, 1), ('A5', 2, 1),
('A6', 2, 1), ('A7', 2, 1), ('A8', 2, 1), ('A9', 2, 1), ('A10', 2, 1),
('B1', 2, 1), ('B2', 2, 1), ('B3', 2, 1), ('B4', 2, 1), ('B5', 2, 1),
('B6', 2, 1), ('B7', 2, 1), ('B8', 2, 1), ('B9', 2, 1), ('B10', 2, 1),
('C1', 2, 1), ('C2', 2, 1), ('C3', 2, 1), ('C4', 2, 1), ('C5', 2, 1),
('C6', 2, 1), ('C7', 2, 1), ('C8', 2, 1), ('C9', 2, 1), ('C10', 2, 1),
('D1', 2, 2), ('D2', 2, 2), ('D3', 2, 2), ('D4', 2, 2), ('D5', 2, 2),
('D6', 2, 2), ('D7', 2, 2), ('D8', 2, 2), ('D9', 2, 2), ('D10', 2, 2),
('E1', 2, 2), ('E2', 2, 2), ('E3', 2, 2), ('E4', 2, 2), ('E5', 2, 2),
('E6', 2, 2), ('E7', 2, 2), ('E8', 2, 2), ('E9', 2, 2), ('E10', 2, 2),
('F1', 2, 1), ('F2', 2, 1), ('F3', 2, 1), ('F4', 2, 1), ('F5', 2, 1),
('F6', 2, 1), ('F7', 2, 1), ('F8', 2, 1), ('F9', 2, 1), ('F10', 2, 1),
('G1', 2, 1), ('G2', 2, 1), ('G3', 2, 1), ('G4', 2, 1), ('G5', 2, 1),
('G6', 2, 1), ('G7', 2, 1), ('G8', 2, 1), ('G9', 2, 1), ('G10', 2, 1),
('H1', 2, 1), ('H2', 2, 1), ('H3', 2, 1), ('H4', 2, 1), ('H5', 2, 1),
('H6', 2, 1), ('H7', 2, 1), ('H8', 2, 1), ('H9', 2, 1), ('H10', 2, 1);

-- Sala 3: 100 assentos (10 fileiras x 10 colunas)
-- Fileiras A-D: Normal, Fileiras E-F: VIP, Fileiras G-J: Normal
INSERT INTO ASSENTO (coordenada, id_sala, id_tipo_assento) VALUES
('A1', 3, 1), ('A2', 3, 1), ('A3', 3, 1), ('A4', 3, 1), ('A5', 3, 1),
('A6', 3, 1), ('A7', 3, 1), ('A8', 3, 1), ('A9', 3, 1), ('A10', 3, 1),
('B1', 3, 1), ('B2', 3, 1), ('B3', 3, 1), ('B4', 3, 1), ('B5', 3, 1),
('B6', 3, 1), ('B7', 3, 1), ('B8', 3, 1), ('B9', 3, 1), ('B10', 3, 1),
('C1', 3, 1), ('C2', 3, 1), ('C3', 3, 1), ('C4', 3, 1), ('C5', 3, 1),
('C6', 3, 1), ('C7', 3, 1), ('C8', 3, 1), ('C9', 3, 1), ('C10', 3, 1),
('D1', 3, 1), ('D2', 3, 1), ('D3', 3, 1), ('D4', 3, 1), ('D5', 3, 1),
('D6', 3, 1), ('D7', 3, 1), ('D8', 3, 1), ('D9', 3, 1), ('D10', 3, 1),
('E1', 3, 2), ('E2', 3, 2), ('E3', 3, 2), ('E4', 3, 2), ('E5', 3, 2),
('E6', 3, 2), ('E7', 3, 2), ('E8', 3, 2), ('E9', 3, 2), ('E10', 3, 2),
('F1', 3, 2), ('F2', 3, 2), ('F3', 3, 2), ('F4', 3, 2), ('F5', 3, 2),
('F6', 3, 2), ('F7', 3, 2), ('F8', 3, 2), ('F9', 3, 2), ('F10', 3, 2),
('G1', 3, 1), ('G2', 3, 1), ('G3', 3, 1), ('G4', 3, 1), ('G5', 3, 1),
('G6', 3, 1), ('G7', 3, 1), ('G8', 3, 1), ('G9', 3, 1), ('G10', 3, 1),
('H1', 3, 1), ('H2', 3, 1), ('H3', 3, 1), ('H4', 3, 1), ('H5', 3, 1),
('H6', 3, 1), ('H7', 3, 1), ('H8', 3, 1), ('H9', 3, 1), ('H10', 3, 1),
('I1', 3, 1), ('I2', 3, 1), ('I3', 3, 1), ('I4', 3, 1), ('I5', 3, 1),
('I6', 3, 1), ('I7', 3, 1), ('I8', 3, 1), ('I9', 3, 1), ('I10', 3, 1),
('J1', 3, 1), ('J2', 3, 1), ('J3', 3, 1), ('J4', 3, 1), ('J5', 3, 1),
('J6', 3, 1), ('J7', 3, 1), ('J8', 3, 1), ('J9', 3, 1), ('J10', 3, 1);

-- Sala 4: 150 assentos (15 fileiras x 10 colunas)
-- Fileiras A-F: Normal, Fileiras G-H: VIP, Fileira I: Premium, Fileiras J-O: Normal
INSERT INTO ASSENTO (coordenada, id_sala, id_tipo_assento) VALUES
('A1', 4, 1), ('A2', 4, 1), ('A3', 4, 1), ('A4', 4, 1), ('A5', 4, 1),
('A6', 4, 1), ('A7', 4, 1), ('A8', 4, 1), ('A9', 4, 1), ('A10', 4, 1),
('B1', 4, 1), ('B2', 4, 1), ('B3', 4, 1), ('B4', 4, 1), ('B5', 4, 1),
('B6', 4, 1), ('B7', 4, 1), ('B8', 4, 1), ('B9', 4, 1), ('B10', 4, 1),
('C1', 4, 1), ('C2', 4, 1), ('C3', 4, 1), ('C4', 4, 1), ('C5', 4, 1),
('C6', 4, 1), ('C7', 4, 1), ('C8', 4, 1), ('C9', 4, 1), ('C10', 4, 1),
('D1', 4, 1), ('D2', 4, 1), ('D3', 4, 1), ('D4', 4, 1), ('D5', 4, 1),
('D6', 4, 1), ('D7', 4, 1), ('D8', 4, 1), ('D9', 4, 1), ('D10', 4, 1),
('E1', 4, 1), ('E2', 4, 1), ('E3', 4, 1), ('E4', 4, 1), ('E5', 4, 1),
('E6', 4, 1), ('E7', 4, 1), ('E8', 4, 1), ('E9', 4, 1), ('E10', 4, 1),
('F1', 4, 1), ('F2', 4, 1), ('F3', 4, 1), ('F4', 4, 1), ('F5', 4, 1),
('F6', 4, 1), ('F7', 4, 1), ('F8', 4, 1), ('F9', 4, 1), ('F10', 4, 1),
('G1', 4, 2), ('G2', 4, 2), ('G3', 4, 2), ('G4', 4, 2), ('G5', 4, 2),
('G6', 4, 2), ('G7', 4, 2), ('G8', 4, 2), ('G9', 4, 2), ('G10', 4, 2),
('H1', 4, 2), ('H2', 4, 2), ('H3', 4, 2), ('H4', 4, 2), ('H5', 4, 2),
('H6', 4, 2), ('H7', 4, 2), ('H8', 4, 2), ('H9', 4, 2), ('H10', 4, 2),
('I1', 4, 3), ('I2', 4, 3), ('I3', 4, 3), ('I4', 4, 3), ('I5', 4, 3),
('I6', 4, 3), ('I7', 4, 3), ('I8', 4, 3), ('I9', 4, 3), ('I10', 4, 3),
('J1', 4, 1), ('J2', 4, 1), ('J3', 4, 1), ('J4', 4, 1), ('J5', 4, 1),
('J6', 4, 1), ('J7', 4, 1), ('J8', 4, 1), ('J9', 4, 1), ('J10', 4, 1),
('K1', 4, 1), ('K2', 4, 1), ('K3', 4, 1), ('K4', 4, 1), ('K5', 4, 1),
('K6', 4, 1), ('K7', 4, 1), ('K8', 4, 1), ('K9', 4, 1), ('K10', 4, 1),
('L1', 4, 1), ('L2', 4, 1), ('L3', 4, 1), ('L4', 4, 1), ('L5', 4, 1),
('L6', 4, 1), ('L7', 4, 1), ('L8', 4, 1), ('L9', 4, 1), ('L10', 4, 1),
('M1', 4, 1), ('M2', 4, 1), ('M3', 4, 1), ('M4', 4, 1), ('M5', 4, 1),
('M6', 4, 1), ('M7', 4, 1), ('M8', 4, 1), ('M9', 4, 1), ('M10', 4, 1),
('N1', 4, 1), ('N2', 4, 1), ('N3', 4, 1), ('N4', 4, 1), ('N5', 4, 1),
('N6', 4, 1), ('N7', 4, 1), ('N8', 4, 1), ('N9', 4, 1), ('N10', 4, 1),
('O1', 4, 1), ('O2', 4, 1), ('O3', 4, 1), ('O4', 4, 1), ('O5', 4, 1),
('O6', 4, 1), ('O7', 4, 1), ('O8', 4, 1), ('O9', 4, 1), ('O10', 4, 1);

-- Sala 5: 200 assentos (20 fileiras x 10 colunas)
-- Fileiras A-H: Normal, Fileiras I-K: VIP, Fileiras L-M: Premium, Fileiras N-T: Normal
INSERT INTO ASSENTO (coordenada, id_sala, id_tipo_assento) VALUES
('A1', 5, 1), ('A2', 5, 1), ('A3', 5, 1), ('A4', 5, 1), ('A5', 5, 1),
('A6', 5, 1), ('A7', 5, 1), ('A8', 5, 1), ('A9', 5, 1), ('A10', 5, 1),
('B1', 5, 1), ('B2', 5, 1), ('B3', 5, 1), ('B4', 5, 1), ('B5', 5, 1),
('B6', 5, 1), ('B7', 5, 1), ('B8', 5, 1), ('B9', 5, 1), ('B10', 5, 1),
('C1', 5, 1), ('C2', 5, 1), ('C3', 5, 1), ('C4', 5, 1), ('C5', 5, 1),
('C6', 5, 1), ('C7', 5, 1), ('C8', 5, 1), ('C9', 5, 1), ('C10', 5, 1),
('D1', 5, 1), ('D2', 5, 1), ('D3', 5, 1), ('D4', 5, 1), ('D5', 5, 1),
('D6', 5, 1), ('D7', 5, 1), ('D8', 5, 1), ('D9', 5, 1), ('D10', 5, 1),
('E1', 5, 1), ('E2', 5, 1), ('E3', 5, 1), ('E4', 5, 1), ('E5', 5, 1),
('E6', 5, 1), ('E7', 5, 1), ('E8', 5, 1), ('E9', 5, 1), ('E10', 5, 1),
('F1', 5, 1), ('F2', 5, 1), ('F3', 5, 1), ('F4', 5, 1), ('F5', 5, 1),
('F6', 5, 1), ('F7', 5, 1), ('F8', 5, 1), ('F9', 5, 1), ('F10', 5, 1),
('G1', 5, 1), ('G2', 5, 1), ('G3', 5, 1), ('G4', 5, 1), ('G5', 5, 1),
('G6', 5, 1), ('G7', 5, 1), ('G8', 5, 1), ('G9', 5, 1), ('G10', 5, 1),
('H1', 5, 1), ('H2', 5, 1), ('H3', 5, 1), ('H4', 5, 1), ('H5', 5, 1),
('H6', 5, 1), ('H7', 5, 1), ('H8', 5, 1), ('H9', 5, 1), ('H10', 5, 1),
('I1', 5, 2), ('I2', 5, 2), ('I3', 5, 2), ('I4', 5, 2), ('I5', 5, 2),
('I6', 5, 2), ('I7', 5, 2), ('I8', 5, 2), ('I9', 5, 2), ('I10', 5, 2),
('J1', 5, 2), ('J2', 5, 2), ('J3', 5, 2), ('J4', 5, 2), ('J5', 5, 2),
('J6', 5, 2), ('J7', 5, 2), ('J8', 5, 2), ('J9', 5, 2), ('J10', 5, 2),
('K1', 5, 2), ('K2', 5, 2), ('K3', 5, 2), ('K4', 5, 2), ('K5', 5, 2),
('K6', 5, 2), ('K7', 5, 2), ('K8', 5, 2), ('K9', 5, 2), ('K10', 5, 2),
('L1', 5, 3), ('L2', 5, 3), ('L3', 5, 3), ('L4', 5, 3), ('L5', 5, 3),
('L6', 5, 3), ('L7', 5, 3), ('L8', 5, 3), ('L9', 5, 3), ('L10', 5, 3),
('M1', 5, 3), ('M2', 5, 3), ('M3', 5, 3), ('M4', 5, 3), ('M5', 5, 3),
('M6', 5, 3), ('M7', 5, 3), ('M8', 5, 3), ('M9', 5, 3), ('M10', 5, 3),
('N1', 5, 1), ('N2', 5, 1), ('N3', 5, 1), ('N4', 5, 1), ('N5', 5, 1),
('N6', 5, 1), ('N7', 5, 1), ('N8', 5, 1), ('N9', 5, 1), ('N10', 5, 1),
('O1', 5, 1), ('O2', 5, 1), ('O3', 5, 1), ('O4', 5, 1), ('O5', 5, 1),
('O6', 5, 1), ('O7', 5, 1), ('O8', 5, 1), ('O9', 5, 1), ('O10', 5, 1),
('P1', 5, 1), ('P2', 5, 1), ('P3', 5, 1), ('P4', 5, 1), ('P5', 5, 1),
('P6', 5, 1), ('P7', 5, 1), ('P8', 5, 1), ('P9', 5, 1), ('P10', 5, 1),
('Q1', 5, 1), ('Q2', 5, 1), ('Q3', 5, 1), ('Q4', 5, 1), ('Q5', 5, 1),
('Q6', 5, 1), ('Q7', 5, 1), ('Q8', 5, 1), ('Q9', 5, 1), ('Q10', 5, 1),
('R1', 5, 1), ('R2', 5, 1), ('R3', 5, 1), ('R4', 5, 1), ('R5', 5, 1),
('R6', 5, 1), ('R7', 5, 1), ('R8', 5, 1), ('R9', 5, 1), ('R10', 5, 1),
('S1', 5, 1), ('S2', 5, 1), ('S3', 5, 1), ('S4', 5, 1), ('S5', 5, 1),
('S6', 5, 1), ('S7', 5, 1), ('S8', 5, 1), ('S9', 5, 1), ('S10', 5, 1),
('T1', 5, 1), ('T2', 5, 1), ('T3', 5, 1), ('T4', 5, 1), ('T5', 5, 1),
('T6', 5, 1), ('T7', 5, 1), ('T8', 5, 1), ('T9', 5, 1), ('T10', 5, 1);
GO

PRINT '580 assentos inseridos com sucesso!';
GO

-- =============================================
-- Inserção de dados: INGRESSO
-- Descrição: Ingressos mockados vinculando clientes, sessões e assentos
-- Tipos: 1=Inteira, 2=Meia
-- =============================================

-- Ingressos para a Sessão 1 (Vingadores: Ultimato - Sala 5 - 14:00)
INSERT INTO INGRESSO (id_cliente, id_sessao, id_assento, id_tipo_ingresso) VALUES
(1, 1, 381, 1),  -- Cliente 1, Sessão 1, Assento I1 Sala 5 (VIP), Inteira
(2, 1, 382, 2),  -- Meia
(3, 1, 383, 1),
(4, 1, 384, 1),
(5, 1, 385, 2);

-- Ingressos para a Sessão 2 (Vingadores: Ultimato - Sala 5 - 17:30)
INSERT INTO INGRESSO (id_cliente, id_sessao, id_assento, id_tipo_ingresso) VALUES
(6, 2, 401, 1),  -- Assento L1 Sala 5 (Premium)
(7, 2, 402, 2),
(8, 2, 403, 1),
(9, 2, 404, 1),
(10, 2, 405, 2);

-- Ingressos para a Sessão 3 (Vingadores: Ultimato - Sala 4 - 21:00)
INSERT INTO INGRESSO (id_cliente, id_sessao, id_assento, id_tipo_ingresso) VALUES
(11, 3, 291, 1),  -- Assento G1 Sala 4 (VIP)
(12, 3, 292, 2),
(13, 3, 293, 1),
(14, 3, 294, 1);

-- Ingressos para a Sessão 4 (Deadpool 3 - Sala 3 - 15:00)
INSERT INTO INGRESSO (id_cliente, id_sessao, id_assento, id_tipo_ingresso) VALUES
(15, 4, 171, 1),  -- Assento E1 Sala 3 (VIP)
(16, 4, 172, 2),
(17, 4, 173, 1),
(18, 4, 174, 2);

-- Ingressos para a Sessão 5 (Deadpool 3 - Sala 3 - 19:00)
INSERT INTO INGRESSO (id_cliente, id_sessao, id_assento, id_tipo_ingresso) VALUES
(19, 5, 175, 1),
(20, 5, 176, 1),
(21, 5, 177, 2),
(22, 5, 178, 1);

-- Ingressos para a Sessão 6 (Se Beber, Não Case! - Sala 1 - 16:00)
INSERT INTO INGRESSO (id_cliente, id_sessao, id_assento, id_tipo_ingresso) VALUES
(23, 6, 21, 1),  -- Assento C1 Sala 1 (VIP)
(24, 6, 22, 2),
(25, 6, 23, 1);

-- Ingressos para a Sessão 7 (Se Beber, Não Case! - Sala 2 - 20:00)
INSERT INTO INGRESSO (id_cliente, id_sessao, id_assento, id_tipo_ingresso) VALUES
(26, 7, 81, 1),  -- Assento D1 Sala 2 (VIP)
(27, 7, 82, 2),
(28, 7, 83, 1),
(29, 7, 84, 1);

-- Ingressos para a Sessão 8 (Superbad - Sala 2 - 18:00)
INSERT INTO INGRESSO (id_cliente, id_sessao, id_assento, id_tipo_ingresso) VALUES
(30, 8, 85, 1),
(31, 8, 86, 2),
(32, 8, 87, 1);

-- Ingressos para a Sessão 9 (Superbad - Sala 1 - 22:00)
INSERT INTO INGRESSO (id_cliente, id_sessao, id_assento, id_tipo_ingresso) VALUES
(33, 9, 24, 1),
(34, 9, 25, 2),
(35, 9, 26, 1),
(36, 9, 27, 1);

-- Ingressos para a Sessão 10 (O Poderoso Chefão - Sala 4 - 14:30)
INSERT INTO INGRESSO (id_cliente, id_sessao, id_assento, id_tipo_ingresso) VALUES
(37, 10, 311, 1),  -- Assento I1 Sala 4 (Premium)
(38, 10, 312, 2),
(39, 10, 313, 1),
(40, 10, 314, 1),
(41, 10, 315, 2);

-- Ingressos adicionais para diversas sessões
INSERT INTO INGRESSO (id_cliente, id_sessao, id_assento, id_tipo_ingresso) VALUES
(42, 11, 181, 1),
(43, 11, 182, 2),
(44, 12, 183, 1),
(45, 12, 184, 1),
(46, 13, 51, 1),
(47, 13, 52, 2),
(48, 14, 53, 1),
(49, 14, 54, 1),
(50, 15, 1, 1),
(51, 15, 2, 2),
(52, 16, 3, 1),
(53, 16, 4, 1),
(54, 17, 386, 1),
(55, 17, 387, 2),
(56, 18, 295, 1),
(57, 18, 296, 1),
(58, 19, 185, 1),
(59, 19, 186, 2),
(60, 20, 187, 1),
(61, 20, 188, 1),
(62, 21, 297, 1),
(63, 21, 298, 2),
(64, 22, 388, 1),
(65, 22, 389, 1),
(66, 23, 55, 1),
(67, 23, 56, 2),
(68, 24, 57, 1),
(69, 24, 58, 1),
(70, 25, 5, 1),
(71, 25, 6, 2),
(72, 26, 7, 1),
(73, 26, 8, 1),
(74, 27, 189, 1),
(75, 27, 190, 2),
(76, 28, 191, 1),
(77, 28, 192, 1),
(78, 29, 59, 1),
(79, 29, 60, 2),
(80, 30, 61, 1),
(81, 31, 9, 1),
(82, 31, 10, 2),
(83, 32, 11, 1),
(84, 33, 299, 1),
(85, 33, 300, 2),
(86, 34, 390, 1),
(87, 34, 391, 1),
(88, 35, 193, 1),
(89, 35, 194, 2),
(90, 36, 195, 1),
(91, 37, 62, 1),
(92, 37, 63, 2),
(93, 38, 64, 1),
(94, 39, 392, 1),
(95, 39, 393, 2),
(96, 40, 301, 1),
(97, 41, 394, 1),
(98, 42, 196, 1),
(99, 43, 302, 1);
GO

PRINT '99 ingressos inseridos com sucesso!';
GO

PRINT '';
PRINT '========================================';
PRINT 'População do banco de dados concluída!';
PRINT '========================================';
PRINT 'Resumo:';
PRINT '  - 5 salas';
PRINT '  - 20 filmes';
PRINT '  - 100 clientes';
PRINT '  - 3 tipos de assento';
PRINT '  - 2 tipos de ingresso';
PRINT '  - 50 sessões';
PRINT '  - 580 assentos';
PRINT '  - 99 ingressos';
PRINT '========================================';
