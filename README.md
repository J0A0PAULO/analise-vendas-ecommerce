# Análise de Vendas — E-commerce

Projeto de análise de dados de vendas de um e-commerce utilizando SQL e MySQL.

## Sobre o projeto

Análise exploratória de uma base com quase 10 mil registros de vendas, contendo informações de pedidos, clientes, produtos, categorias e canais de venda (Website e Mobile App).

## Perguntas respondidas

- Qual o faturamento total e número de pedidos?
- Qual canal de venda gera mais receita?
- Quais os 5 produtos mais vendidos em quantidade e em valor?
- Qual categoria tem maior participação no faturamento?
- Como evoluiu o faturamento mês a mês?
- Qual foi o melhor e o pior mês?

## Estrutura do projeto

```
📁 analise-vendas-ecommerce
├── ecommerce.sql      # Script de criação do banco e inserção dos dados
├── consultas.sql      # Consultas de análise
└── README.md
```

## Tabelas

**historico_vendas**
| Campo | Tipo | Descrição |
|---|---|---|
| data_venda | DATE | Data da venda |
| pedido | VARCHAR | Código do pedido |
| id_cliente | INT | ID do cliente |
| cod_produto | VARCHAR | Código do produto (FK) |
| quantidade | INT | Quantidade vendida |
| valor_total | DECIMAL | Valor total da venda |
| canal_venda | VARCHAR | Website ou Mobile App |

**cadastro_produtos**
| Campo | Tipo | Descrição |
|---|---|---|
| cod_produto | VARCHAR | Código do produto (PK) |
| produto | VARCHAR | Nome do produto |
| categoria | VARCHAR | Categoria do produto |

## Tecnologias

- MySQL
- MySQL Workbench

## Como executar

1. Abra o MySQL Workbench
2. Execute o arquivo `ecommerce.sql` para criar o banco e importar os dados
3. Execute as consultas em `consultas.sql`
