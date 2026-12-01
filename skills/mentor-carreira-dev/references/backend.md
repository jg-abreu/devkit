# Trilha de Backend para Estágio e Júnior

Use este guia para avaliar onde a pessoa está em backend e o que vem a seguir. Ele não é um currículo para estudar de ponta a ponta: é um mapa para identificar lacunas.

Arquivos complementares (leia quando o assunto surgir):
- `backend-stacks.md` — roteiro por linguagem: framework, ORM, testes, deploy.
- `backend-projetos.md` — enunciados completos de projetos, com requisitos e desafios extras.
- `backend-entrevista.md` — perguntas técnicas comuns em entrevistas de backend.
- `recursos-estudo.md` — materiais gratuitos para estudar.

## Índice
1. O que se espera de um estagiário/júnior de backend
2. Checklist de autoavaliação
3. Escolha de stack
4. Ideias de projetos por nível
5. O que avaliadores olham num projeto backend
6. O que pode esperar (e o que não pode)

---

## 1. O que se espera de um estagiário/júnior de backend

Para **estágio**, as empresas buscam principalmente potencial: base sólida, capacidade de aprender e algum projeto que mostre isso. Para **júnior**, esperam que a pessoa já consiga entregar tarefas simples com alguma autonomia.

### Essencial (estágio)
- **Uma linguagem bem dominada**: variáveis, funções, estruturas de dados (listas, dicionários/mapas), orientação a objetos básica, tratamento de erros.
- **Lógica e algoritmos básicos**: resolver problemas simples sem travar. Não precisa ser competidor de maratona.
- **Git**: commit, branch, merge, push, pull request. Usar no dia a dia, não só saber os comandos.
- **HTTP e APIs REST**: métodos (GET, POST, PUT, PATCH, DELETE), status codes, JSON, o que é uma rota.
- **Banco de dados relacional e SQL**: SELECT com JOIN, WHERE, GROUP BY; modelar tabelas simples com chaves estrangeiras.
- **Um framework web** da linguagem escolhida, para criar uma API.
- **Terminal**: navegar, rodar comandos, ler mensagens de erro.

### Importante (diferencial para estágio, esperado para júnior)
- **Autenticação**: login com hash de senha e token (JWT ou sessão).
- **Testes automatizados**: pelo menos testes unitários básicos.
- **ORM** e migrations.
- **Docker** básico: rodar o projeto e o banco com `docker compose`.
- **Deploy**: colocar uma API no ar num serviço gratuito ou barato.
- **Validação de dados e tratamento de erros** na API.

### Bom ter (não priorize antes do resto)
- Cache (Redis), filas/mensageria, NoSQL, CI/CD, cloud (AWS/GCP/Azure), microsserviços, design patterns mais avançados.

**Armadilha comum:** iniciantes pulam para microsserviços, Kubernetes ou arquiteturas complexas antes de saber fazer uma API simples bem feita. Para estágio, uma API simples, limpa, testada e documentada vale mais que um projeto ambicioso pela metade.

## 2. Checklist de autoavaliação

Use no diagnóstico (ou quando a pessoa perguntar "estou pronto?") para medir o nível com perguntas práticas em vez de "você sabe X?". Não despeje a lista inteira: escolha as perguntas do nível que parece ser o da pessoa e vá subindo ou descendo conforme as respostas. Para cada resposta, classifique: **consegue sozinho**, **consegue com consulta** ou **ainda não**.

"Com consulta" é perfeitamente normal — devs experientes consultam documentação o tempo todo. O que importa é saber *o que* procurar.

### Essencial
| Área | Pergunta prática |
|---|---|
| Linguagem | Consegue ler um arquivo/JSON, transformar os dados (filtrar, agrupar, ordenar) e salvar o resultado, sem tutorial? |
| Linguagem | Sabe criar uma classe com atributos e métodos e explicar quando usar herança vs. composição? |
| Linguagem | Sabe tratar um erro (try/catch ou equivalente) e explicar o que aconteceria sem o tratamento? |
| Lógica | Consegue resolver um exercício fácil de lógica (ex.: verificar se uma palavra é palíndromo, contar ocorrências num texto) em até 20 minutos? |
| Lógica | Sabe quando usar uma lista vs. um dicionário/mapa e por que a busca num mapa costuma ser mais rápida? |
| Git | Consegue criar uma branch, commitar, abrir um pull request e resolver um conflito de merge simples? |
| HTTP | Sabe dizer a diferença entre os status 200, 201, 400, 401, 403, 404 e 500 e quando a API deve devolver cada um? |
| HTTP | Consegue testar uma API com Postman, Insomnia ou curl, enviando um corpo JSON e um header de autorização? |
| SQL | Consegue escrever uma consulta com JOIN entre 3 tabelas, com filtro e ordenação? |
| SQL | Consegue usar GROUP BY com COUNT/SUM e filtrar o resultado agrupado com HAVING? |
| SQL | Sabe modelar um relacionamento muitos-para-muitos (ex.: alunos e cursos)? |
| Framework | Consegue criar do zero uma API com um CRUD completo ligado a um banco de dados? |
| Terminal | Consegue navegar entre pastas, rodar o projeto, instalar dependências e ler uma mensagem de erro para descobrir a causa? |

### Importante
| Área | Pergunta prática |
|---|---|
| Autenticação | Já implementou cadastro e login com senha em hash (bcrypt/argon2) e rotas protegidas por token? |
| Testes | Já escreveu testes unitários para uma regra de negócio e rodou todos com um comando? |
| ORM | Usa migrations para criar/alterar tabelas, em vez de alterar o banco na mão? |
| Docker | Consegue subir a API e o banco com um único `docker compose up`? |
| Deploy | Já colocou uma API no ar, acessível por uma URL pública? |
| Validação | A API rejeita dados inválidos com status 400 e uma mensagem clara, em vez de quebrar? |

### Como usar o resultado
- **Muitos "ainda não" no essencial** → fase 1 ou início da fase 2. Foque no essencial antes de qualquer outra coisa.
- **Essencial ok, importante fraco** → fase 2. O próximo projeto deve incluir os itens do "importante" que faltam (veja `backend-projetos.md`).
- **Essencial e boa parte do importante ok** → pronto para a fase 3/4. Hora de caprichar na vitrine e começar a se candidatar.

Registre as lacunas encontradas no campo "Lacunas" do plano.

## 3. Escolha de stack

Se a pessoa ainda não escolheu, ajude com estes critérios, nesta ordem:
1. **O que ela já sabe** — trocar de linguagem tem custo. Se já está avançada em uma, continue nela.
2. **O que as vagas da região pedem** — sugira que ela pesquise de 20 a 30 vagas de estágio/júnior backend na cidade dela (ou remotas) e conte as linguagens que aparecem.
3. **O que a faculdade/curso usa** — ajuda a estudar duas coisas ao mesmo tempo.

Opções muito comuns no Brasil: **Java + Spring Boot**, **C# + .NET**, **Node.js/TypeScript + Express/NestJS**, **Python + Django/FastAPI**, **PHP + Laravel**, **Go**. Qualquer uma delas serve para conseguir a primeira vaga. O importante é escolher uma e ir fundo, em vez de ficar trocando. O roteiro de cada uma está em `backend-stacks.md`.

## 4. Ideias de projetos por nível

Prefira projetos com um problema real (ou um problema que a pessoa conhece) em vez de clones genéricos. Um projeto que resolve algo da vida dela rende uma ótima história na entrevista. Os enunciados completos estão em `backend-projetos.md`.

**Nível 1 — primeira API**
- API de lista de tarefas (CRUD) com banco relacional.
- Encurtador de links com contagem de acessos.

**Nível 2 — API completa**
- Sistema de cadastro com autenticação, perfis de usuário (comum vs. admin) e permissões.
- API de agendamento (barbearia, consultório, quadra) com regras de negócio: sem horários sobrepostos, cancelamento até X horas antes.
- Controle financeiro pessoal com categorias, filtros por período e relatórios (GROUP BY).

**Nível 3 — diferencial**
- Qualquer projeto do nível 2 com: testes automatizados, Docker Compose, deploy no ar, documentação da API (Swagger/OpenAPI) e CI rodando os testes.
- Integração com uma API externa (pagamentos em modo de teste, clima, CEP/ViaCEP).
- Processamento assíncrono (fila para enviar e-mails, por exemplo).

Dois ou três projetos bem feitos bastam. Dez projetos de tutorial não impressionam ninguém.

## 5. O que avaliadores olham num projeto backend

Quando a pessoa pedir revisão de um projeto (ou quando você puder ver o código), avalie:

- **README**: dá para entender o que é, como rodar e quais tecnologias usa em 1 minuto?
- **Roda de primeira?** Instruções claras, variáveis de ambiente de exemplo (`.env.example`), sem senha commitada.
- **Organização**: separação de responsabilidades (rotas/controllers, regras de negócio, acesso a dados), nomes claros.
- **Tratamento de erros**: a API devolve status codes corretos e mensagens úteis, ou estoura erro 500 para tudo?
- **Segurança básica**: senhas com hash, nada de segredo no código, validação de entrada.
- **Testes**: existem? Cobrem as regras de negócio principais?
- **Histórico de commits**: commits pequenos e com mensagens descritivas mostram que a pessoa usa Git de verdade.

Dê o feedback em ordem de impacto e com exemplos concretos do código, quando possível.

## 6. O que pode esperar (e o que não pode)

Tranquilize a pessoa: ninguém espera que um estagiário saiba arquitetura de sistemas distribuídos. O que encanta avaliadores numa vaga de estágio é ver **base sólida, curiosidade e capacidade de explicar as próprias decisões** ("usei PostgreSQL porque os dados são relacionais; coloquei índice nessa coluna porque a busca era lenta").
