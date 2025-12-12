# Sistema de Cinema - Banco de Dados

Projeto de banco de dados relacional para gerenciamento de um cinema, desenvolvido como trabalho final da disciplina de Banco de Dados do IMD/UFRN.

## Descrição

Este projeto implementa um sistema de gerenciamento de cinema com as seguintes funcionalidades:
- Cadastro de salas e seus assentos
- Catálogo de filmes
- Programação de sessões
- Venda de ingressos
- Cadastro de clientes

O banco de dados foi modelado seguindo a **Terceira Forma Normal (3FN)** para garantir a integridade e eliminar redundâncias.

## Estrutura do Banco de Dados

### Diagrama de Entidades

```
SALA ──────────────┐
                   │
FILME ─────────────┼──→ SESSAO ──────────────┐
                   │                         │
TIPO_ASSENTO ──────┼──→ ASSENTO ─────────────┼──→ INGRESSO
                   │                         │
                   └─────────────────────────┼──→ CLIENTE
                                             │
TIPO_INGRESSO ───────────────────────────────┘
```

### Tabelas

| Tabela | Descrição | Registros |
|--------|-----------|-----------|
| `SALA` | Salas de cinema com capacidade | 5 |
| `FILME` | Catálogo de filmes | 20 |
| `CLIENTE` | Cadastro de clientes | 100 |
| `TIPO_ASSENTO` | Tipos de assento (Normal, VIP, Premium) | 3 |
| `TIPO_INGRESSO` | Tipos de ingresso (Inteira, Meia) | 2 |
| `SESSAO` | Sessões de exibição | 50 |
| `ASSENTO` | Assentos de cada sala | 580 |
| `INGRESSO` | Ingressos vendidos | 99 |

### Views

O projeto inclui 12 views para consultas analíticas:

| View | Descrição |
|------|-----------|
| `vw_sessoes_completas` | Sessões com informações do filme e sala |
| `vw_ocupacao_sessoes` | Taxa de ocupação por sessão |
| `vw_ingressos_detalhados` | Ingressos com todas as informações |
| `vw_historico_cliente` | Histórico de compras por cliente |
| `vw_receita_por_filme` | Receita gerada por filme |
| `vw_receita_por_genero` | Receita agrupada por gênero |
| `vw_assentos_por_sala` | Distribuição de assentos por sala |
| `vw_sessoes_do_dia` | Sessões do dia atual |
| `vw_vendas_por_tipo_ingresso` | Vendas por tipo (Inteira/Meia) |
| `vw_filmes_em_cartaz` | Filmes com sessões programadas |
| `vw_tipos_assento` | Tipos de assento disponíveis |
| `vw_tipos_ingresso` | Tipos de ingresso com totais |

### Regras de Negócio

O sistema implementa as seguintes regras de negócio através de triggers:

| Regra | Descrição | Implementação |
|-------|-----------|---------------|
| RN1 | Filme só pode ser removido se não houver sessões futuras | Trigger `trg_filme_delete` |
| RN2 | Sessão só pode ser criada para data presente ou futura | Trigger `trg_sessao_data_futura` |
| RN5 | Ingresso não pode ser comprado após início da sessão | Trigger `trg_ingresso_sessao_valida` |
| RN6 | Assento único por sessão (sem venda duplicada) | Constraint `UNIQUE` |
| RN9 | Sem conflito de horários na mesma sala | Trigger `trg_sessao_conflito_horario` |

## Tecnologias

- **SGBD:** SQL Server 2022 Express
- **Ferramenta:** SQL Server Management Studio (SSMS)

## Estrutura do Repositório

```
├── README.md
└── scripts/
    ├── create_tables.sql    # Criação das 8 tabelas
    ├── insert_data.sql      # Dados de teste
    ├── views.sql            # 12 views analíticas
    ├── business_rules.sql   # Triggers de regras de negócio
    └── tests.sql            # Testes das regras de negócio
```

## Como Executar

### Pré-requisitos

1. **SQL Server** instalado ([Download SQL Server Express](https://www.microsoft.com/en-us/download/details.aspx?id=104781))
2. **SQL Server Management Studio** ([Download SSMS](https://learn.microsoft.com/en-us/sql/ssms/download-sql-server-management-studio-ssms))

### Passo a Passo

1. Abra o **SQL Server Management Studio** e conecte ao servidor:
   - Server: `localhost\SQLEXPRESS`
   - Authentication: `Windows Authentication`

2. Crie o banco de dados executando:
   ```sql
   CREATE DATABASE CinemaDB;
   ```

3. Selecione o banco **CinemaDB** no dropdown (ou execute `USE CinemaDB;`)

4. Execute os scripts na ordem:
   - `scripts/create_tables.sql` - cria as tabelas
   - `scripts/insert_data.sql` - popula com dados de teste
   - `scripts/views.sql` - cria as views
   - `scripts/business_rules.sql` - cria as triggers (opcional)

5. Teste as views com consultas como:
   ```sql
   SELECT * FROM vw_sessoes_completas;
   SELECT * FROM vw_ocupacao_sessoes;
   SELECT * FROM vw_receita_por_filme ORDER BY receita_total DESC;
   ```

## Exemplos de Consultas

```sql
-- Ver ocupação das sessões
SELECT * FROM vw_ocupacao_sessoes ORDER BY percentual_ocupacao DESC;

-- Receita por gênero de filme
SELECT * FROM vw_receita_por_genero ORDER BY receita_total DESC;

-- Histórico de clientes que compraram ingressos
SELECT * FROM vw_historico_cliente WHERE total_ingressos > 0;
```

## Autor

Projeto desenvolvido para a disciplina de Banco de Dados - IMD/UFRN.
