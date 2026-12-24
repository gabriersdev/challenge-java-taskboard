# Java Task Board

Aplicação de linha de comando (CLI) em Java para gerenciamento de quadros de tarefas (Task Boards), desenvolvida a partir do desafio prático da [DIO (Digital Innovation One)](https://www.dio.me/). Permite criar e administrar boards, colunas e cards, incluindo movimentação entre colunas, cancelamento e controle de bloqueio/desbloqueio com registro de motivo.

Originalmente concebido para MySQL, o projeto foi adaptado para funcionar de forma autônoma com banco de dados embutido **SQLite** e migrações automáticas via **Liquibase**.

## Tecnologias

- **Java 21**
- **Gradle** (Kotlin DSL, com Gradle Wrapper incluso)
- **SQLite** (`org.xerial:sqlite-jdbc`) via JDBC nativo
- **Liquibase** (`org.liquibase:liquibase-core`) para versionamento e criação automática do schema
- **Lombok** para redução de código boilerplate

## Arquitetura e Estrutura

O projeto está organizado em camadas sob `src/main/java/br/com/dio`:

- `Main.java`: configura a saída padrão em UTF-8, executa as migrações do banco e inicia o menu principal.
- `ui/`: menus interativos no terminal (`MainMenu` e `BoardMenu`).
- `service/`: regras de negócio e controle transacional (`BoardService`, `BoardQueryService`, `BoardColumnQueryService`, `CardService`, `CardQueryService`).
- `persistence/`:
  - `config/ConnectionConfig.java`: abre a conexão JDBC com `jdbc:sqlite:board.db`.
  - `migration/MigrationStrategy.java`: executa o changelog do Liquibase (`/db/changelog/db.changelog-master.yml`) e grava a saída em `liquibase.log`.
  - `dao/`: acesso aos dados via JDBC (`BoardDAO`, `BoardColumnDAO`, `CardDAO`, `BlockDAO`).
  - `entity/`: modelos de domínio (`BoardEntity`, `BoardColumnEntity`, `BoardColumnKindEnum`, `CardEntity`, `BlockEntity`).
  - `converter/`: conversão de datas (`OffsetDateTimeConverter`).
- `dto/`: objetos de transferência de dados (`BoardDetailsDTO`, `BoardColumnDTO`, `BoardColumnInfoDTO`, `CardDetailsDTO`).
- `exception/`: exceções de domínio (`CardBlockedException`, `CardFinishedException`, `EntityNotFoundException`).
- `src/main/resources/db/changelog/`: changelog mestre e scripts SQL de migração das tabelas `BOARDS`, `BOARDS_COLUMNS`, `CARDS` e `BLOCKS`.

## Funcionalidades

### Menu Principal (`MainMenu`)
- Criar um novo board com coluna inicial (`INITIAL`), colunas pendentes adicionais (`PENDING`), coluna final (`FINAL`) e coluna de cancelamento (`CANCEL`).
- Selecionar um board existente por ID.
- Excluir um board por ID.

### Menu do Board (`BoardMenu`)
- Criar cards na coluna inicial.
- Mover cards para a próxima coluna na ordem definida.
- Bloquear e desbloquear cards informando motivo.
- Cancelar cards (movendo para a coluna `CANCEL`).
- Visualizar resumo do board, listar cards por coluna e consultar detalhes e histórico de bloqueios de um card.

### Regras de Negócio Aplicadas
- Cards bloqueados não podem ser movidos nem cancelados até serem desbloqueados.
- Cards que já estão na coluna `FINAL` ou `CANCEL` não podem ser bloqueados nem movidos novamente.

## Como Executar

### Pré-requisitos
- **Java 21** instalado e configurado no `PATH`.

### Passos

1. Clone o repositório e acesse a pasta raiz:
   ```bash
   git clone https://github.com/gabriersdev/challenge-java-taskboard.git
   cd challenge-java-taskboard
   ```

2. Execute a aplicação utilizando o Gradle Wrapper:
   - Linux / macOS:
     ```bash
     ./gradlew run
     ```
   - Windows (PowerShell ou CMD):
     ```powershell
     .\gradlew.bat run
     ```

3. Na inicialização, o Liquibase aplica automaticamente as migrações no arquivo `board.db` (criando as tabelas caso ainda não existam) e inicia o menu interativo no terminal.

## Observações Técnicas

- **Codificação UTF-8:** a compilação no `build.gradle.kts` e o `System.out` em `Main.java` são configurados explicitamente em `UTF-8` para evitar caracteres corrompidos no terminal do Windows.
- **Lombok no IntelliJ IDEA:** caso a IDE reporte erros de símbolo não encontrado em getters/setters, habilite o processamento de anotações em `Settings > Build, Execution, Deployment > Compiler > Annotation Processors > Enable annotation processing`.
- **SQLite JDBC:** diferentemente do MySQL, o driver SQLite exige que o retorno de `executeQuery()` seja capturado diretamente e que as colunas sejam lidas pelo nome simples (sem prefixo de tabela).
- **`liquibase.properties`:** o arquivo em `src/main/resources/liquibase.properties` mantém as propriedades originais de MySQL do repositório de referência, mas a aplicação executa as migrações programaticamente sobre o banco SQLite via `ConnectionConfig`.

## Referência do Desafio

As orientações originais do desafio da DIO estão registradas em [PROJECT-SCRIPT.md](./PROJECT-SCRIPT.md).
