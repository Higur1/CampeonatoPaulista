# Campeonato Paulista

[English](README.md) | PortuguÃªs

![Java](https://img.shields.io/badge/Java-11-ED8B00?logo=openjdk&logoColor=white)
![Spring Boot](https://img.shields.io/badge/Spring%20Boot-2.6-6DB33F?logo=springboot&logoColor=white)
![SQL Server](https://img.shields.io/badge/SQL%20Server-T--SQL-CC2927?logo=microsoftsqlserver&logoColor=white)
![Maven](https://img.shields.io/badge/Maven-C71A36?logo=apachemaven&logoColor=white)

SimulaÃ§Ã£o da fase de grupos e das quartas de final do Campeonato Paulista 2021, feita como trabalho semestral da disciplina de Banco de Dados na FATEC Zona Leste. Foi meu primeiro contato com SQL puro, e isso aparece no desenho do projeto: **toda a lÃ³gica de negÃ³cio vive no banco de dados**.

Sorteio de grupos, geraÃ§Ã£o de jogos com regras de mando de campo, datas dos jogos, simulaÃ§Ã£o de placares, cÃ¡lculo de pontuaÃ§Ã£o, classificaÃ§Ã£o e quartas de final sÃ£o implementados em stored procedures T-SQL, uma funÃ§Ã£o com retorno de tabela e triggers. A camada Java sÃ³ chama as procedures e exibe os resultados em pÃ¡ginas JSP.

## Como funciona

- 16 times sÃ£o sorteados em 4 grupos, com os cabeÃ§as de chave colocados primeiro e o restante sorteado
- Os jogos sÃ£o gerados entre os grupos, respeitando a quantidade de mandos e usando o estÃ¡dio de cada time
- Os placares sÃ£o simulados e pontos, vitÃ³rias, empates, derrotas, gols prÃ³, gols contra e saldo sÃ£o calculados no banco
- A classificaÃ§Ã£o Ã© mantida por grupo e como tabela geral
- Os melhores de cada grupo sÃ£o guardados para as quartas de final
- Triggers protegem as tabelas de times e grupos contra alteraÃ§Ãµes depois do sorteio

## Banco de dados

O cÃ³digo SQL estÃ¡ organizado na pasta [`database/`](database), um arquivo por procedure, para cada parte da lÃ³gica poder ser lida sozinha:

```
database/
  tables/       DefiniÃ§Ã£o das tabelas: Times, Grupos, Jogos, Datas, Classificacao, Classificatoria
  procedures/   Um arquivo por stored procedure, mais a funÃ§Ã£o das quartas de final
  triggers/     Triggers de proteÃ§Ã£o das tabelas de times e grupos
  queries/      Comandos auxiliares usados no desenvolvimento
```

### Stored procedures

| Procedure | O que faz |
|---|---|
| `sp_gerar_grupos` | Sorteia os grupos, cabeÃ§as de chave primeiro, o restante aleatÃ³rio |
| `sp_gerar_jogos` | Auxiliar que gera os jogos contra um grupo rival |
| `sp_armazena_jogos` | Armazena os jogos gerados |
| `sp_inserir_data_jogo` | Insere as datas dos jogos por rodada |
| `sp_inserir_data` | Insere uma data de jogo |
| `sp_reset_pontuacao` | Zera pontos e classificaÃ§Ã£o |
| `sp_pontuacao` | Calcula a pontuaÃ§Ã£o a partir dos resultados |
| `sp_gerar_pontuacao` | Calcula a pontuaÃ§Ã£o de um time |
| `sp_gerar_classificacao` | Monta a classificaÃ§Ã£o |
| `sp_gerar_tabela_geral` | Monta a tabela geral |
| `sp_selecionar_grupos` | Lista os grupos |
| `sp_mostrar_jogos` | Lista os jogos |
| `sp_selecionar_por_data` | Lista os jogos por data |
| `sp_atualizar_jogos` | Atualiza resultados dos jogos |
| `sp_data_salva` | Confere datas de jogos salvas |
| `sp_guardar_quartas` | Guarda um time classificado para as quartas |
| `f_quartas_de_final` | FunÃ§Ã£o com retorno de tabela das quartas de final |
| `sp_gerar_campeonato` | Orquestrador que gera o campeonato inteiro |
| `sp_gerar_novo_campeonato` | Gera um novo campeonato |

### TÃ©cnicas de T-SQL utilizadas

- Stored procedures com parÃ¢metros e chamadas aninhadas
- SQL dinÃ¢mico montado e executado com `EXEC`
- LÃ³gica condicional com `CASE` e laÃ§os com `WHILE`
- Sorteio aleatÃ³rio com `NEWID()` e simulaÃ§Ã£o de placar com `RAND()`
- Subqueries correlacionadas e controle de identidade com `DBCC CHECKIDENT`
- FunÃ§Ã£o com retorno de tabela e triggers

## Tecnologias

| Tecnologia | O que faz aqui |
|---|---|
| SQL Server e T-SQL | Toda a lÃ³gica de negÃ³cio: procedures, funÃ§Ã£o e triggers |
| Java 11 e Spring Boot 2.6 | Camada web que chama as procedures |
| JSP e JSTL | PÃ¡ginas que exibem grupos, jogos e classificaÃ§Ã£o |
| jTDS | Driver JDBC para SQL Server |
| Maven | Build |

## Estrutura do projeto

```
database/                 CÃ³digo SQL, organizado por tipo
src/main/java/.../
  controller/             Controllers de classificaÃ§Ã£o, quartas, jogos e tabela geral
  model/                  Times, Grupos, Jogos, Classificacao, Classificatoria
  persistence/            DAOs que chamam as stored procedures
src/main/webapp/WEB-INF/
  view/                   PÃ¡ginas JSP
  resources/css/          Estilos
```

## Como rodar

VocÃª precisa de SQL Server e Java 11.

1. Crie o banco e rode os scripts de `database/tables`, `database/procedures` e `database/triggers`, nessa ordem.
2. Configure a conexÃ£o com o banco em `src/main/resources/application.properties`.
3. Rode a aplicaÃ§Ã£o:

```bash
./mvnw spring-boot:run
```

## Autor

**Higor Amaral Hungria**, desenvolvedor backend com foco em Java e Spring Boot, tambÃ©m trabalhando com TypeScript e Node.js.

- GitHub: [github.com/Higur1](https://github.com/Higur1)
- LinkedIn: [linkedin.com/in/higorhungria](https://www.linkedin.com/in/higorhungria)
