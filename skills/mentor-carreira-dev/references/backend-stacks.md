# Roteiro por Stack de Backend

Um mini-roteiro para cada stack comum no Brasil. Use para dizer à pessoa *o que* aprender dentro da stack escolhida e em que ordem — não para convencê-la a trocar de stack.

A ordem de estudo é a mesma em todas: **linguagem → framework web → banco + ORM → testes → autenticação → Docker → deploy**.

> Ferramentas e planos gratuitos mudam com frequência. Os nomes abaixo são as escolhas mais comuns na época em que este guia foi escrito; se a pessoa encontrar algo mais atual e bem aceito, tudo bem. Para deploy, sempre sugira conferir se o plano gratuito ainda existe e quais são os limites.

## Índice
- A trilha depende do objetivo
- Java
- C#
- Node.js / TypeScript
- Python
- PHP
- Go
- Banco de dados e deploy (comum a todas)

---

## A trilha depende do objetivo

O objetivo da pessoa influencia duas coisas: **qual stack escolher** (se ela ainda não tem uma) e **o que aprofundar dentro da stack**. A base (o "Essencial" de `backend.md`) é a mesma para todos; o que muda é a ênfase depois dela.

### Tipo de empresa → stack mais comum e o que aprofundar

As tendências abaixo são gerais e variam muito por região e por empresa. A pesquisa de 20 a 30 vagas reais (veja `backend.md`, "Escolha de stack") vale mais que esta tabela: use a tabela para orientar a pesquisa, não para substituí-la.

| Objetivo / tipo de empresa | Stacks que costumam aparecer | O que aprofundar |
|---|---|---|
| Bancos, seguradoras, grandes empresas, programas de estágio corporativos | Java, C# | Orientação a objetos sólida, SQL, testes, transações; processos seletivos longos com testes de lógica |
| Fintechs | Java, Kotlin, Go, Node/TS, Python | Transações e consistência, cuidado com valores monetários, testes, segurança |
| Startups e empresas de produto digital | Node/TS, Python, Go, Java | Autonomia: deploy, Docker, CI, entregar funcionalidades de ponta a ponta |
| Agências, e-commerce, empresas pequenas e médias | PHP (Laravel), Node, C# | Entregar rápido, trabalhar com sistemas existentes, integrações (pagamento, frete) |
| Consultorias e fábricas de software | Java, C#, Node | Adaptar-se a projetos diferentes, Git e trabalho em equipe, comunicação com cliente |
| Interesse também por dados ou IA | Python | SQL avançado, processamento de dados, APIs que servem modelos |
| Interesse por infraestrutura, DevOps, sistemas de alta performance | Go, Java | Docker, Linux, redes básicas, concorrência, observabilidade (logs e métricas) |

### Outros objetivos que mudam a trilha
- **Vaga remota:** a concorrência é maior, então a vitrine precisa ser excelente — projeto com deploy, testes e README impecável. Inglês para leitura de documentação ajuda bastante.
- **Vaga na própria cidade:** priorize a stack que as empresas locais pedem, mesmo que não seja a "da moda".
- **Prazo curto (ex.: precisa de estágio em 3 meses):** não troque de stack. Aprofunde a que já sabe e vá direto para a fase de vitrine e candidatura.
- **Já sabe para qual empresa quer ir:** olhe a stack e as vagas dessa empresa (e das empresas-alvo do plano) e direcione os projetos para elas.

Grave no plano (campo "Objetivo") o tipo de empresa e de vaga que a pessoa busca, para que os próximos passos considerem isso.

---

## Java
- **Framework:** Spring Boot (Spring Web para a API). É a stack mais pedida em vagas de bancos, seguradoras e grandes empresas no Brasil.
- **Banco/ORM:** Spring Data JPA (Hibernate por baixo); migrations com Flyway ou Liquibase.
- **Testes:** JUnit 5 + Mockito; `@SpringBootTest` para testes de integração.
- **Build:** Maven ou Gradle.
- **Autenticação:** Spring Security com JWT.
- **Documentação da API:** springdoc-openapi (Swagger UI).
- **Atenção:** Spring tem muita "mágica" (anotações). Incentive a pessoa a entender o que cada anotação faz — isso costuma cair em entrevista (injeção de dependência, `@Transactional`, beans).

## C#
- **Framework:** ASP.NET Core Web API (controllers ou Minimal APIs). Comum em empresas que usam o ecossistema Microsoft.
- **Banco/ORM:** Entity Framework Core, com migrations do próprio EF.
- **Testes:** xUnit (ou NUnit) + Moq ou NSubstitute.
- **Build:** `dotnet` CLI.
- **Autenticação:** ASP.NET Core Identity ou JWT Bearer.
- **Documentação da API:** Swagger/OpenAPI (via Swashbuckle ou o suporte nativo das versões mais recentes).
- **Atenção:** entender injeção de dependência e o ciclo de vida dos serviços (Singleton, Scoped, Transient) é pergunta comum.

## Node.js / TypeScript
- **Linguagem:** prefira TypeScript em vez de JavaScript puro — é o padrão nas empresas e mostra maturidade.
- **Framework:** Express (simples, ótimo para aprender) ou NestJS (estruturado, parecido com Spring; muito pedido). Fastify é uma alternativa moderna.
- **Banco/ORM:** Prisma (mais popular para iniciantes), TypeORM ou Drizzle.
- **Validação:** Zod (ou class-validator no NestJS).
- **Testes:** Jest ou Vitest; Supertest para testar rotas.
- **Autenticação:** JWT (ex.: com a biblioteca `jsonwebtoken`) e hash de senha com bcrypt.
- **Atenção:** entender o event loop, `async/await` e Promises é pergunta frequente.

## Python
- **Framework:** FastAPI (moderno, documentação automática, ótimo para APIs) ou Django + Django REST Framework (completo, muito usado em empresas).
- **Banco/ORM:** SQLAlchemy + Alembic (com FastAPI) ou o ORM do Django (com migrations nativas).
- **Validação:** Pydantic (nativo no FastAPI) ou serializers do DRF.
- **Testes:** pytest.
- **Ambiente:** ambientes virtuais (`venv`) e gerenciador de dependências (pip + `requirements.txt`, ou Poetry/uv).
- **Atenção:** Python é muito usado também em dados; se a pessoa gostar das duas áreas, isso pode abrir mais portas.

## PHP
- **Framework:** Laravel (de longe o mais usado). Muito comum em agências, e-commerces e empresas médias.
- **Banco/ORM:** Eloquent, com migrations do Laravel.
- **Testes:** PHPUnit ou Pest.
- **Dependências:** Composer.
- **Autenticação:** Laravel Sanctum (APIs) ou os starter kits do Laravel.
- **Atenção:** existem muitos sistemas PHP legados no mercado; saber ler código PHP antigo é um diferencial real.

## Go
- **Framework:** a biblioteca padrão `net/http` já resolve muita coisa; Gin, Echo ou Chi são opções populares.
- **Banco:** `database/sql` com `sqlx` ou `sqlc`; GORM se preferir ORM.
- **Testes:** pacote `testing` da biblioteca padrão.
- **Atenção:** há menos vagas de estágio em Go do que nas outras stacks, mas é bem visto em fintechs e empresas de infraestrutura. Se for a primeira linguagem, avise a pessoa para conferir a demanda na região dela.

---

## Banco de dados e deploy (comum a todas)

- **Banco:** PostgreSQL é a escolha mais segura para aprender (gratuito, muito pedido). MySQL também é muito comum.
- **Rodar localmente:** Docker + `docker compose` com a API e o banco.
- **Banco gratuito na nuvem:** serviços como Neon e Supabase costumam oferecer PostgreSQL com plano gratuito.
- **Hospedar a API:** serviços como Render, Railway, Fly.io e Koyeb costumam ter plano gratuito ou créditos iniciais, geralmente com limitações (a aplicação "dorme" quando não usada, por exemplo). Confira as condições atuais antes.
- **CI:** GitHub Actions para rodar os testes a cada push — gratuito para repositórios públicos.
