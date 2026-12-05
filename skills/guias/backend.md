# Guia de backend para estágio

Revisado em: 2026-12-04
Fontes: [roadmap.sh](https://roadmap.sh/backend) (roadmap de backend e a versão para iniciantes), [techguide.sh](https://techguide.sh/) (Alura, nível júnior dos guias de Java, Node.js e Python) e a trilha de back-end do [Bora na Tech](https://boranatech.com.br/roadmaps/backend), adaptados a estágio no Brasil.

Para estágio, a empresa procura potencial: base sólida, vontade de aprender e um projeto que mostre isso. Ninguém espera que o estagiário saiba arquitetura de sistemas distribuídos. O que encanta é a pessoa explicar as próprias decisões ("usei PostgreSQL porque os dados são relacionais").

## 1. O essencial para estágio

As duas listas seguem as fases do briefing, mas o que manda é o que falta: quem já está na Vitrine (tem um projeto, mesmo que de terminal) e ainda não fez os itens da Base termina a Base antes de passar para a lista da Vitrine. A fase continua saindo dos critérios do briefing (projetos e currículo); o checklist do fim da seção só mostra o que falta.

### Fase Base: o que vem antes da primeira API

Em ordem, aprendendo com um projeto pequeno já começado (um programa de terminal serve), sem esperar saber tudo:

1. **Lógica e uma linguagem:** variáveis, condicionais, laços, funções, listas e dicionários (mapas), orientação a objetos básica e tratamento de erros. Treinar com exercícios simples (palíndromo, contar palavras num texto) até resolver sem travar. Depois, dividir o código em módulos e usar o gerenciador de pacotes da linguagem (Maven, npm, pip).
2. **Terminal e Git:** navegar entre pastas, rodar o projeto e ler a mensagem de erro; commit, branch, push e pull request no dia a dia, mesmo sozinha: abrir PR da própria branch para a `main` deixa o GitHub com cara de quem já trabalha do jeito profissional.
3. **HTTP e APIs REST:** como cliente e servidor conversam, métodos (GET, POST, PUT, PATCH, DELETE), status (200, 201, 400, 401, 403, 404, 500), JSON e rotas. Testar com Postman, Insomnia ou curl, e consumir uma API pública pelo código (CEP, clima, GitHub).
4. **SQL e banco relacional:** SELECT, INSERT, UPDATE e DELETE, JOIN, WHERE e GROUP BY; modelar tabelas com chave estrangeira.
5. **Um framework web** da linguagem, para fazer uma API com CRUD ligada ao banco. Aqui entra a ideia de código assíncrono: o servidor atende outras requisições enquanto espera o banco responder.
6. **Primeiros testes:** um teste unitário para uma regra do projeto, rodando com um comando.

### Fase Vitrine: o que faz o projeto se destacar

Em ordem de prioridade:

1. **ORM e migrations:** criar e alterar tabelas por migration, não na mão.
2. **Validação e tratamento de erros:** a API rejeita dado inválido com 400 e mensagem clara, em vez de quebrar.
3. **Autenticação:** cadastro e login com senha em hash (bcrypt ou argon2) e rotas protegidas por token (JWT ou sessão).
4. **Segredos fora do código:** senha do banco e chave do token em variável de ambiente, com `.env.example` no repositório.
5. **Testes automatizados:** testes unitários de todas as regras de negócio e alguns de integração das rotas principais.
6. **Deploy:** a API no ar, com o banco num serviço gerenciado e a URL pública no README.

**Diferencial, se sobrar tempo:** Docker (subir a API e o banco com `docker compose up`), CI rodando os testes a cada push e documentação com Swagger/OpenAPI.

**Pode esperar:** cache (Redis), filas, NoSQL, cloud (AWS, GCP, Azure), microsserviços, Kubernetes. Iniciante que pula para isso antes de fazer uma API simples bem feita perde tempo: para estágio, uma API simples, testada e no ar vale mais que um projeto ambicioso pela metade.

### Como saber em que focar

Pergunte na prática, não "você sabe X?". Ela "consegue sozinha", "consegue consultando" (normal: todo dev consulta documentação) ou "ainda não":

- Resolve um exercício simples de lógica (palíndromo, contar palavras) na linguagem que estuda, em até uns 20 minutos?
- Lê um JSON, filtra, agrupa, ordena e salva o resultado, sem tutorial?
- Cria uma branch, faz commit, abre um pull request e resolve um conflito simples?
- Explica quando a API deve devolver 400, 401, 403, 404 e 500?
- Escreve uma consulta com JOIN entre 3 tabelas, com filtro, ordenação e GROUP BY?
- Modela um relacionamento muitos-para-muitos (alunos e cursos)?
- Cria do zero uma API com CRUD completo ligada a um banco?
- Escreve um teste para uma regra do projeto e roda com um comando?

Cada "ainda não" é um item da Base para trabalhar; "consultando" não precisa de passo próprio. Sem nenhum "ainda não", o foco passa para a lista da Vitrine.

## 2. Stacks

Qualquer uma destas serve para o primeiro estágio. Os conceitos (HTTP, API, banco, autenticação) são os mesmos em todas, então quem aprende bem uma troca depois sem recomeçar do zero. O importante é escolher uma e ir fundo, em vez de ficar trocando.

| Stack | Onde costuma aparecer | Banco e testes | O que cai em entrevista |
|---|---|---|---|
| **Java + Spring Boot** | bancos, seguradoras, grandes empresas, programas de estágio | Spring Data JPA; JUnit e Mockito | injeção de dependência, `@Transactional`, o que cada anotação faz |
| **C# + ASP.NET Core** | empresas do ecossistema Microsoft, consultorias | Entity Framework Core; xUnit | injeção de dependência, ciclo de vida (Singleton, Scoped, Transient) |
| **Node.js + TypeScript** (Express ou NestJS) | startups, produto digital, agências | Prisma; Jest ou Vitest | event loop, `async/await`, Promises |
| **Python** (FastAPI ou Django) | startups, empresas que também trabalham com dados | SQLAlchemy ou o ORM do Django; pytest | ambientes virtuais, tipagem com Pydantic, ORM |
| **PHP + Laravel** | agências, e-commerce, empresas pequenas e médias | Eloquent; PHPUnit ou Pest | Eloquent, MVC, ler código legado |
| **Go** | fintechs, infraestrutura | `database/sql` ou GORM; pacote `testing` | concorrência (goroutines); tem poucas vagas de estágio |

**Como escolher**, nesta ordem:

1. **O que ela já sabe:** trocar de linguagem custa caro. Se já está avançada numa, continua nela.
2. **O que as vagas pedem:** olhar 20 a 30 vagas de estágio em backend na cidade dela (ou remotas) e contar as linguagens. Vale mais que a tabela acima.
3. **O que a faculdade usa**, se for uma linguagem da tabela: estuda duas coisas ao mesmo tempo. C, por exemplo, não conta como pista.
4. **Sem nenhuma das três pistas:** Python (a leitura mais fácil, e abre porta para dados) ou Node.js (o mesmo JavaScript do front-end). Java ou C# se ela mira banco, seguradora ou empresa grande.

Prazo curto (estágio obrigatório em poucos meses): não troca de stack, aprofunda a que sabe.

**A ordem dentro da stack** segue a seção 1: linguagem → banco e SQL → framework web → primeiros testes → ORM e migrations → validação → autenticação → deploy. Docker e CI, se sobrar tempo.

**Comum a todas:**
- **Banco:** PostgreSQL é a escolha mais segura para aprender; MySQL também é muito pedido.
- **Deploy:** serviços com plano gratuito ou créditos iniciais (Render e Railway para a API; Neon ou Supabase para o banco). Os planos mudam: confira se ainda existem e quais os limites.
- **CI (diferencial):** GitHub Actions rodando os testes a cada push, gratuito em repositório público.

## 3. Projetos

Prefira um problema real, de preferência da vida da pessoa (o salão da tia, o time de futebol, a lanchonete do bairro), a um clone genérico: rende mais motivação e uma história melhor na entrevista. Dois ou três projetos bem feitos bastam; dez de tutorial não impressionam ninguém. As listas abaixo são um cardápio: um projeto de cada nível já cobre o caminho.

Ao propor um projeto, combine o **escopo mínimo** (o que precisa estar pronto para contar como entregue) e deixe os extras para depois. Projeto simples entregue vale mais que projeto grande inacabado.

**Todo projeto:** repositório público com README e commits pequenos, com mensagem clara. **Toda API**, além disso: banco relacional, status HTTP certos e pelo menos um teste. A partir da Vitrine, também migrations e `.env.example`.

### Primeiro projeto: um programa de terminal

Já na primeira semana, sem banco nem framework, para praticar a linguagem enquanto ela estuda o resto da lista da Base:

- **Gerenciador de tarefas no terminal:** adicionar, listar, marcar como feita e apagar tarefas, guardadas num arquivo JSON. *Mostra:* a linguagem, leitura e escrita de JSON, divisão em módulos, Git.
- **Atividade no GitHub:** recebe um usuário e mostra no terminal o que ele fez por último, usando a API pública do GitHub. *Mostra:* consumir uma API, tratar erro de rede e de usuário que não existe.

### Primeira API (fecha a lista da Base)

- **Lista de tarefas** (pode ser o gerenciador do terminal virando API): CRUD com título, descrição, status e data limite; filtro por status; um teste para a regra da data. Regras: data limite no passado → 400; tarefa que não existe → 404. Extras: paginação, categorias. *Mostra:* CRUD, rotas REST, validação, status HTTP. Variação com o mesmo esqueleto: hábitos com registro de progresso.
- **Encurtador de links:** recebe uma URL e devolve um código curto; o código redireciona (301 ou 302) e conta os acessos. Regras: URL inválida → 400; códigos nunca repetem. Extras: código personalizado (já em uso → 409), expiração, acessos por dia. *Mostra:* redirecionamento, índice único no banco.

### API completa (lista da Vitrine)

O agendamento e o controle financeiro levam **cadastro e login** completos: token, perfis `usuario` e `admin`, e só o admin lista e desativa contas. Regras: senha com hash, e-mail repetido → 409, sem token → 401, sem permissão → 403. *Mostra:* autenticação, autorização, a diferença entre 401 e 403. O portfólio só precisa do login da dona do site.

- **Agendamento** (barbearia, quadra, clínica): serviços com duração, horários livres de um profissional, cancelamento. Regras: sem horários sobrepostos (→ 409), só dentro do expediente, cancelar só até 2 horas antes. *Mostra:* regras de negócio de verdade, lógica com datas, testes de casos-limite. É o mais forte da lista para conversar na entrevista.
- **Controle financeiro pessoal:** receitas e despesas por categoria, filtros por período, relatório do mês. Regras: cada usuário só vê o que é dele; dinheiro em decimal ou centavos, nunca em `float`. *Mostra:* GROUP BY, isolamento de dados por usuário.
- **API do portfólio:** o site pessoal dela, com a API servindo os projetos do banco, área de admin com login e formulário de contato. Extra: limite de envios no contato (→ 429). O frontend pode vir de template ou de IA, dito no README. *Mostra:* API consumida por um frontend real, CORS, deploy.

### Evoluir em vez de começar outro

Um projeto profundo impressiona mais que vários rasos. Depois do primeiro projeto da Vitrine, evolua o melhor, nesta ordem:

1. O que falta da lista da Vitrine (seção 1), como testes das regras de negócio, segredos em variável de ambiente, deploy com a URL no README.
2. Uma seção "Decisões técnicas" no README, explicando por que escolheu cada tecnologia e o que faria diferente. É o roteiro dela na entrevista.
3. Uma integração externa que faça sentido (ViaCEP, pagamento em modo de teste).
4. Os diferenciais: Docker Compose, CI e documentação com Swagger/OpenAPI.

### O que o avaliador olha

- **README:** em um minuto dá para entender o que é, como rodar e com o que foi feito?
- **Roda de primeira:** instruções claras, `.env.example`, nenhuma senha no repositório.
- **Organização:** rotas, regras de negócio e acesso a dados separados, nomes claros.
- **Erros:** status certos e mensagens úteis, não 500 para tudo.
- **Segurança básica:** senha com hash, nenhum segredo no código, entrada validada.
- **Testes:** existem e cobrem as regras principais?
- **No ar:** dá para testar a API pela URL do README, sem instalar nada?
- **Commits:** pequenos e com mensagem clara mostram que ela usa Git de verdade.

## 4. Palavras-chave

As vagas brasileiras misturam português e inglês: no currículo, use o termo que aparece nas vagas (ex.: "APIs REST", "testes unitários"). Só entra o que a pessoa realmente usou, e termo de outra stack não entra só para pontuar.

**Alto valor**
- **Fundamentos:** Git, GitHub, SQL, APIs REST, HTTP, JSON, Programação Orientada a Objetos, Lógica de programação, Testes unitários.
- **Banco:** PostgreSQL, MySQL.
- **Linguagem e framework da stack dela:** Java e Spring Boot; C#, .NET e ASP.NET Core; Node.js, JavaScript, TypeScript, Express e NestJS; Python, Django e FastAPI; PHP e Laravel; Go.

**Médio valor**
- **Ferramentas da stack dela:** acesso a banco (JPA, Hibernate, Entity Framework, Prisma, SQLAlchemy, Eloquent, GORM); testes (JUnit, Mockito, xUnit, Jest, Vitest, pytest, PHPUnit, Pest); build no Java (Maven, Gradle).
- **Conceitos e ferramentas do dia a dia:** consumo de APIs, ORM, migrations, testes de integração, autenticação (JWT), MVC, estruturas de dados, Linux, Postman, deploy.
- **Diferenciais:** Docker, GitHub Actions, CI/CD, Swagger/OpenAPI.
- **Do "pode esperar" da seção 1, se ela já usou:** AWS, Redis, MongoDB.
- **Trabalho em equipe:** Scrum, metodologias ágeis.

## 5. Entrevista

O entrevistador quer ver **entendimento**, não definição decorada: a pessoa explica com as próprias palavras e, de preferência, com um exemplo dos projetos dela. "Não sei, mas imagino que seja..." com um raciocínio razoável é uma boa resposta.

Cada item abaixo é um tema: faça a pergunta com as suas palavras ("qual a diferença entre 401 e 403?"). As respostas servem para você avaliar, não para ela decorar. Os grupos seguem a ordem da seção 1 (primeiro o que é da Base, depois o da Vitrine e, por último, o que vai além), e em cada grupo os temas vão do mais básico ao mais avançado.

As perguntas próprias de cada stack (injeção de dependência no Spring, event loop no Node...) estão na coluna "O que cai em entrevista" da seção 2.

### Perguntas sobre os projetos dela (as mais importantes)

Quase sempre aparecem, e ela pode se preparar 100%. Use os projetos reais dela. A preparação é a seção "Decisões técnicas" do README (seção 3); se ela ainda não tem, escrever essa seção é o primeiro passo:

- Me explica a arquitetura do seu projeto.
- Por que essa linguagem, esse framework e esse banco?
- Qual foi a parte mais difícil e como você resolveu?
- Como você testou? E como colocou no ar?
- Se tivesse 1 milhão de usuários, o que quebraria primeiro? (Não precisa acertar: é para ver o raciocínio.)
- O que você faria diferente se começasse de novo?

### Lógica e linguagem

- **Lista e mapa (dicionário):** lista guarda em ordem e busca olhando item por item; mapa acha pela chave direto, por isso a busca costuma ser bem mais rápida.
- **Tratamento de erros:** capturar o erro esperado e responder com algo útil, em vez de deixar o programa quebrar. Saber dizer o que aconteceria sem o tratamento.
- **Síncrono e assíncrono:** no síncrono, o código espera cada passo terminar; no assíncrono, segue fazendo outra coisa enquanto espera o banco ou a rede.

### Orientação a objetos e boas práticas

- **Pilares:** encapsulamento, herança, polimorfismo e abstração, cada um com um exemplo.
- **Interface e classe abstrata:** a interface é um contrato; a classe abstrata pode ter implementação e estado.
- **Injeção de dependência:** a classe recebe as dependências em vez de criá-las; facilita testar (passa um mock) e trocar a implementação.
- **SOLID:** para estágio, saber o "S" (responsabilidade única) e o "D" (inversão de dependência) com exemplo já é bom.

### Git e trabalho em equipe

- **Conflito:** abrir o arquivo, decidir o que fica, testar, marcar como resolvido e fazer commit.
- **Pull request e code review:** pedido para juntar as mudanças; no review, olha se funciona, se dá para ler, se tem teste.
- **Merge e rebase:** merge junta as histórias com um commit de merge; rebase reaplica os commits por cima da outra branch, deixando a história linear.
- **CI/CD:** rodar build e testes a cada mudança; publicar automaticamente.

### HTTP e APIs

- **API REST:** expõe recursos por URLs e usa os métodos HTTP para as operações, sem guardar estado entre requisições.
- **200, 201, 400, 404, 409 e 500:** deu certo; criado; dado inválido; não encontrado; conflito com o estado atual (e-mail já cadastrado); erro inesperado no servidor.
- **401 e 403:** 401 é não autenticado; 403 é autenticado mas sem permissão.
- **PUT e PATCH:** PUT substitui o recurso inteiro; PATCH muda só os campos enviados.
- **Middleware:** código que roda antes da rota, para todas ou para algumas (checar o token, registrar log, validar a entrada).
- **Idempotente:** repetir tem o mesmo efeito que fazer uma vez. GET, PUT e DELETE são; POST normalmente não.
- **O que acontece ao digitar uma URL:** DNS resolve o IP, conexão TCP (e TLS no HTTPS), requisição HTTP, o servidor responde, o navegador mostra.
- **CORS:** o navegador bloqueia requisição de outra origem, a menos que o servidor autorize por headers.

### Banco de dados

- **Chave primária e estrangeira:** a primária identifica a linha; a estrangeira aponta para a primária de outra tabela.
- **INNER e LEFT JOIN:** INNER traz só o que casa nas duas tabelas; LEFT traz tudo da esquerda, com nulo onde não casa.
- **Normalização:** organizar as tabelas para não repetir dado (o endereço do cliente não vai em cada pedido).
- **Índice:** acelera a busca numa coluna; custa espaço e deixa a escrita um pouco mais lenta.
- **Transação e ACID:** um conjunto de operações que acontece inteiro ou não acontece (atomicidade, consistência, isolamento, durabilidade). Exemplo: transferência bancária.
- **Migration:** um arquivo versionado que cria ou altera tabelas; todo mundo do time chega ao mesmo banco rodando as migrations, sem mexer na mão.
- **Problema N+1:** uma consulta para a lista e mais uma para cada item. Resolve com JOIN ou eager loading no ORM.
- **SQL injection:** SQL malicioso vindo da entrada do usuário. Evita com consulta parametrizada (o ORM já faz).
- **SQL e NoSQL:** relacional para dados estruturados com relacionamentos e consistência; NoSQL para dados flexíveis ou volume muito alto.

### Testes

- **Teste unitário e de integração:** unitário testa uma parte isolada; integração testa as partes juntas (rota e banco).
- **Mock:** um objeto falso no lugar de uma dependência (o banco, uma API externa), para testar só a parte que importa.
- **O que testar primeiro:** as regras de negócio (o horário sobreposto, a data no passado), não o que o framework já garante.

### Autenticação e segurança

- **Autenticação e autorização:** quem você é; o que você pode fazer.
- **Guardar senha:** hash lento com salt (bcrypt, argon2), nunca texto puro nem criptografia reversível.
- **Hash e criptografia:** hash é de mão única; criptografia volta com a chave.
- **Segredos:** em variável de ambiente ou gerenciador de segredos, nunca no código nem no repositório.
- **JWT:** token assinado com cabeçalho, payload e assinatura. O payload é legível, então não leva segredo.
- **Sessão e token:** na sessão, o servidor guarda quem está logado e o navegador manda um cookie a cada requisição; no token (JWT), os dados vão assinados no próprio token e o servidor não precisa guardar nada.

### Arquitetura (o básico)

- **Camadas de uma API:** controller (recebe a requisição) → service (regras de negócio) → repository (acesso a dados). O importante é explicar por que separar.
- **Monolito e microsserviços:** monolito é mais simples de fazer e publicar; microsserviços escalam por partes, com muito mais complexidade. Para começar, monolito.
- **Cache e fila:** cache guarda resultado caro para reaproveitar (o difícil é saber quando invalidar); fila processa tarefas sem travar a resposta (enviar e-mail, por exemplo).

### Teste técnico

Muitos processos de estágio têm teste online de lógica (estilo HackerRank) ou desafio para fazer em casa (uma API pequena em alguns dias). Para o de lógica, o treino é resolver exercícios fáceis com tempo marcado, até uns 20 minutos cada. No desafio de casa, o que conta é o que o avaliador olha num projeto (seção 3): README, roda de primeira, organização, testes. Entregar o escopo pedido bem feito vale mais que extras pela metade.
