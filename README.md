# Campeonato Paulista

English | [PortuguÃªs](README.pt-BR.md)

![Java](https://img.shields.io/badge/Java-11-ED8B00?logo=openjdk&logoColor=white)
![Spring Boot](https://img.shields.io/badge/Spring%20Boot-2.6-6DB33F?logo=springboot&logoColor=white)
![SQL Server](https://img.shields.io/badge/SQL%20Server-T--SQL-CC2927?logo=microsoftsqlserver&logoColor=white)
![Maven](https://img.shields.io/badge/Maven-C71A36?logo=apachemaven&logoColor=white)

Simulation of the Campeonato Paulista 2021 group stage and quarter finals, built as a semester project for the Database course at FATEC Zona Leste. It was my first contact with pure SQL, and that shows in the design: **all the business logic lives in the database**.

Group draw, match generation with home and away rules, match dates, score simulation, points calculation, standings and quarter finals are implemented in T-SQL stored procedures, a table valued function and triggers. The Java layer only calls the procedures and renders the results in JSP pages.

## How it works

- 16 teams are drawn into 4 groups, with seeded teams placed first and the rest drawn at random
- Matches are generated between groups, respecting home and away counts and using each team stadium
- Scores are simulated, points, wins, draws, losses, goals for, goals against and goal difference are calculated in the database
- Standings are kept per group and as a general table
- The best teams from each group are stored for the quarter finals
- Triggers protect the teams and groups tables from changes after the draw

## Database

The SQL code is organized in the [`database/`](database) folder, one file per procedure, so each piece of logic can be read on its own:

```
database/
  tables/       Table definitions: Times, Grupos, Jogos, Datas, Classificacao, Classificatoria
  procedures/   One file per stored procedure, plus the quarter finals function
  triggers/     Protection triggers for the teams and groups tables
  queries/      Helper commands used while developing
```

### Stored procedures

| Procedure | What it does |
|---|---|
| `sp_gerar_grupos` | Draws the groups, seeded teams first, the rest at random |
| `sp_gerar_jogos` | Helper that generates matches against a rival group |
| `sp_armazena_jogos` | Stores the generated matches |
| `sp_inserir_data_jogo` | Inserts the match dates by round |
| `sp_inserir_data` | Inserts a match date |
| `sp_reset_pontuacao` | Resets points and standings |
| `sp_pontuacao` | Calculates points from the match results |
| `sp_gerar_pontuacao` | Calculates points for a team |
| `sp_gerar_classificacao` | Builds the standings |
| `sp_gerar_tabela_geral` | Builds the general table |
| `sp_selecionar_grupos` | Lists the groups |
| `sp_mostrar_jogos` | Lists the matches |
| `sp_selecionar_por_data` | Lists matches by date |
| `sp_atualizar_jogos` | Updates match results |
| `sp_data_salva` | Checks saved match dates |
| `sp_guardar_quartas` | Stores a team qualified for the quarter finals |
| `f_quartas_de_final` | Table valued function with the quarter finals |
| `sp_gerar_campeonato` | Orchestrator that generates the whole championship |
| `sp_gerar_novo_campeonato` | Generates a new championship |

### T-SQL techniques used

- Stored procedures with parameters and nested procedure calls
- Dynamic SQL built and executed with `EXEC`
- Conditional logic with `CASE` and loops with `WHILE`
- Random draw with `NEWID()` and score simulation with `RAND()`
- Correlated subqueries and identity control with `DBCC CHECKIDENT`
- Table valued function and triggers

## Tech stack

| Technology | What it does here |
|---|---|
| SQL Server and T-SQL | All the business logic: procedures, function and triggers |
| Java 11 and Spring Boot 2.6 | Web layer that calls the procedures |
| JSP and JSTL | Pages that render groups, matches and standings |
| jTDS | JDBC driver for SQL Server |
| Maven | Build |

## Project structure

```
database/                 SQL code, organized by type
src/main/java/.../
  controller/             Controllers for standings, quarter finals, matches and general table
  model/                  Times, Grupos, Jogos, Classificacao, Classificatoria
  persistence/            DAOs that call the stored procedures
src/main/webapp/WEB-INF/
  view/                   JSP pages
  resources/css/          Styles
```

## How to run

You need SQL Server and Java 11.

1. Create the database and run the scripts in `database/tables`, `database/procedures` and `database/triggers`, in that order.
2. Set the database connection in `src/main/resources/application.properties`.
3. Run the application:

```bash
./mvnw spring-boot:run
```

## Author

**Higor Amaral Hungria**, backend developer focused on Java and Spring Boot, also working with TypeScript and Node.js.

- GitHub: [github.com/Higur1](https://github.com/Higur1)
- LinkedIn: [linkedin.com/in/higorhungria](https://www.linkedin.com/in/higorhungria)
