# Java Task Board

Este é um projeto de gerenciador de quadros de tarefas (Task Board) implementado em Java, desenvolvido inicialmente como parte de um desafio prático da [DIO (Digital Innovation One)](https://www.dio.me/). O projeto consiste em uma aplicação de terminal (CLI) que permite o gerenciamento de *Boards*, *Colunas* e *Cards*, incluindo funcionalidades como bloqueio e movimentação de cards.

## 🚀 Tecnologias e Arquitetura

O projeto original usava MySQL, mas foi aprimorado e refatorado para funcionar de maneira completamente autônoma, utilizando um banco de dados embutido (**SQLite**).

- **Linguagem**: Java 21
- **Banco de Dados**: SQLite (embutido)
- **Gerenciador de Dependências**: Gradle
- **Migrations**: Liquibase
- **Arquitetura**: O projeto foi desenhado sob uma forte separação de responsabilidades (Clean Code / Arquitetura em Camadas):
  - **UI / Controller**: Classes responsáveis por exibir os menus via CLI e interagir com as entradas do usuário.
  - **Service**: Regras de negócio e processamentos adicionais.
  - **DAO (Data Access Object)**: Acesso direto e manipulação dos dados via JDBC Nativo.
  - **DTO e Entities**: Camada de transporte e mapeamento de dados.

## 🛠️ Como Executar

### Pré-requisitos
- Ter o **Java 21** instalado na sua máquina.

### Passos

1. Clone ou baixe este repositório.
2. Abra o terminal na pasta raiz do projeto.
3. Para iniciar a aplicação via CLI, execute:
   ```bash
   ./gradlew run
   ```

> NOTA: se o Gradle não estiver instalado no seu ambiente, faça o download. Recomendo usar o Chocolatey: <https://community.chocolatey.org/packages/gradle>   

4. Ao inicializar, o **Liquibase** verificará se existe o arquivo `board.db`. Caso não exista, as tabelas serão automaticamente criadas através dos scripts de migração (presentes em `src/main/resources/db/changelog/migrations`).
5. Siga as instruções no terminal para interagir com o gerenciador de boards.

## 🧰 Troubleshooting e Configurações Especiais

Durante a migração para o SQLite e refatoração de versão do Java, algumas melhorias cruciais foram implementadas no projeto para maximizar a compatibilidade do ambiente de desenvolvimento. Caso venha a se deparar com comportamentos inesperados ao clonar o projeto ou estendê-lo, verifique os pontos abaixo:

- **Codificação de Caracteres no Terminal (UTF-8):** 
  Se você utiliza Windows e nota "caracteres estranhos" ao iniciar o programa, verifique a codificação de compilação. Para prevenir este problema nativo, o Gradle foi reconfigurado (via `build.gradle.kts`) para compilar a aplicação explicitamente em `UTF-8`.
- **IntelliJ e Lombok:**
  Se você abrir o projeto no IntelliJ e notar vários erros do tipo `cannot find symbol` nos *Getters* e *Setters*, o problema é a desativação nativa da IDE para Processadores de Anotação. Para corrigir:
  - Uma predefinição de configuração já foi injetada no diretório `.idea/compiler.xml`. Se não for o suficiente, navegue na sua IDE por `Settings -> Build, Execution, Deployment -> Compiler -> Annotation Processors` e certifique-se de marcar a caixa **"Enable annotation processing"**.
- **Padrões Restritos do SQLite JDBC:**
  Enquanto o MySQL e seu driver JDBC toleram chamadas contínuas de `getResultSet()` ou buscas baseadas em _Alias_ no formato `resultSet.getString("tabela.coluna")`, **o SQLite é estrito.** Certifique-se de usar `statement.executeQuery()` capturando logo o retorno, e de sempre extrair os campos das querys SQL utilizando nomes de colunas puros (ex: `"id"`, `"nome"`), não prefixados.

## 📝 Scripts Originais do Desafio

As orientações originais da plataforma DIO com as descrições da atividade foram movidas para o arquivo [PROJECT-SCRIPT.md](./PROJECT-SCRIPT.md).