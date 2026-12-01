# Projetos de Backend: Enunciados Completos

Enunciados no estilo de um desafio técnico real. Use para propor o próximo projeto da pessoa como um "próximo passo" concreto. Adapte o tema aos interesses dela — o mesmo enunciado de agendamento serve para barbearia, academia, quadra ou clínica veterinária. Um tema próximo da vida da pessoa gera mais motivação e uma história melhor para a entrevista.

Regras que valem para todos os projetos:
- Repositório público no GitHub, com README (veja `vitrine.md`), `.env.example` e commits pequenos e descritivos.
- Banco relacional (PostgreSQL ou MySQL) com migrations.
- Status HTTP corretos e mensagens de erro claras.

Ao propor um projeto, defina com a pessoa um **escopo mínimo** (o que precisa estar pronto para considerar o projeto entregue) e deixe os desafios extras para depois. Projeto entregue simples vale mais que projeto grande inacabado.

## Índice
- Nível 1: Lista de tarefas · Encurtador de links
- Nível 2: Autenticação e permissões · Agendamento · Controle financeiro · API do portfólio
- Nível 3: Como evoluir um projeto do nível 2

---

## Nível 1

### Lista de tarefas
**Objetivo:** aprender o ciclo completo de uma API ligada a um banco.

**Requisitos**
- CRUD de tarefas: título (obrigatório, até 100 caracteres), descrição (opcional), status (`pendente`, `em_andamento`, `concluida`), data de criação e data limite (opcional).
- Listar tarefas com filtro por status e ordenação por data limite.
- Marcar uma tarefa como concluída.

**Regras de negócio**
- Não é possível criar uma tarefa com data limite no passado → 400.
- Buscar, editar ou apagar uma tarefa que não existe → 404.

**Desafios extras**
- Paginação na listagem (`?page=2&size=10`).
- Categorias (relacionamento um-para-muitos).
- Testes para as regras de negócio.

**O que esse projeto mostra:** CRUD, rotas REST, validação, status HTTP, banco relacional.

### Encurtador de links
**Objetivo:** praticar geração de identificadores, redirecionamento e contagem.

**Requisitos**
- `POST /links` recebe uma URL longa e devolve um código curto (ex.: `aZ3k9`).
- `GET /{codigo}` redireciona (status 301 ou 302) para a URL original e incrementa a contagem de acessos.
- `GET /links/{codigo}/estatisticas` mostra a URL, a data de criação e o total de acessos.

**Regras de negócio**
- URL inválida → 400.
- Código inexistente → 404.
- Dois códigos nunca podem ser iguais.

**Desafios extras**
- Código personalizado escolhido pelo usuário (ex.: `/meu-portfolio`), com tratamento de código já em uso (409).
- Data de expiração do link.
- Registrar cada acesso (data e hora) e mostrar os acessos por dia.

**O que esse projeto mostra:** lógica de geração de códigos, redirecionamentos HTTP, índices únicos no banco.

---

## Nível 2

### Autenticação e permissões
**Objetivo:** aprender autenticação, autorização e segurança básica — tema que aparece em quase toda vaga.

**Requisitos**
- Cadastro (nome, e-mail único, senha) e login, que devolve um token (JWT).
- Rotas protegidas: só acessa com token válido.
- Dois perfis: `usuario` e `admin`.
- Qualquer usuário vê e edita o próprio perfil; só o admin lista todos os usuários e desativa contas.

**Regras de negócio**
- Senha guardada com hash (bcrypt ou argon2), nunca em texto puro.
- Senha com no mínimo 8 caracteres.
- E-mail já cadastrado → 409.
- Sem token ou token inválido → 401; token válido mas sem permissão → 403.
- Conta desativada não consegue fazer login.

**Desafios extras**
- Refresh token.
- Limite de tentativas de login (ex.: bloquear por 15 minutos após 5 falhas).
- Fluxo de "esqueci minha senha" com token de uso único (pode só registrar o link no log em vez de enviar e-mail).

**O que esse projeto mostra:** autenticação, autorização, hash de senha, diferença entre 401 e 403.

### Agendamento
**Objetivo:** praticar regras de negócio de verdade — o tipo de lógica que empresas mais valorizam.

**Requisitos**
- Cadastro de profissionais (ou recursos, como quadras) e serviços (nome, duração em minutos, preço).
- Clientes agendam um serviço com um profissional numa data e hora.
- Listar horários disponíveis de um profissional num dia.
- Cancelar um agendamento.

**Regras de negócio**
- Não pode haver dois agendamentos sobrepostos para o mesmo profissional (considerando a duração do serviço) → 409.
- Só é possível agendar dentro do horário de funcionamento (ex.: 9h às 18h) e em datas futuras.
- Cancelamento só até 2 horas antes do horário; depois disso → 422 (ou 400) com mensagem explicando.

**Desafios extras**
- Horário de funcionamento diferente por profissional e dias de folga.
- Testes cobrindo todos os casos de sobreposição (começa antes, termina depois, está contido etc.).
- Tratar concorrência: dois clientes tentando o mesmo horário ao mesmo tempo (transação ou restrição no banco).

**O que esse projeto mostra:** regras de negócio, lógica com datas e horários, testes de casos-limite, transações.

### Controle financeiro pessoal
**Objetivo:** praticar consultas SQL com agregação e relatórios.

**Requisitos**
- Usuários autenticados (pode reaproveitar o projeto de autenticação).
- Categorias (ex.: alimentação, transporte) e transações (descrição, valor, tipo `receita`/`despesa`, data, categoria).
- Listar transações com filtros por período, tipo e categoria.
- Relatório mensal: total de receitas, total de despesas, saldo e gasto por categoria.

**Regras de negócio**
- Cada usuário só vê as próprias transações e categorias.
- Valor sempre positivo; o tipo define se entra ou sai.
- Valores monetários sem erro de arredondamento (use tipo decimal ou centavos em inteiro, nunca float).

**Desafios extras**
- Orçamento por categoria com alerta quando passar de 80%.
- Transações recorrentes (ex.: aluguel todo dia 5).
- Exportar o relatório em CSV.

**O que esse projeto mostra:** GROUP BY e agregações, isolamento de dados por usuário, cuidado com dinheiro.

### API do portfólio
**Objetivo:** ter um site pessoal sempre no ar em que o backend é o projeto — o frontend pode ser simples, de um template ou gerado por IA (veja "Portfólio pessoal" em `vitrine.md`). Bom para fazer a partir do fim da fase 2, depois de ter pelo menos um projeto sólido.

**Requisitos**
- **Projetos:** a API serve a lista de projetos (título, descrição, tecnologias, links do GitHub e do deploy, destaque sim/não). Os dados ficam no banco, não fixos no frontend.
- **Área administrativa:** rotas protegidas por login (só a dona ou o dono do site) para criar, editar e remover projetos.
- **Formulário de contato:** `POST /contato` recebe nome, e-mail e mensagem, valida e salva no banco; o admin lista as mensagens recebidas.
- **Frontend** consumindo a API (gerado por IA ou template), com a URL da API configurável e CORS configurado no backend apenas para o domínio do site.

**Regras de negócio**
- Campos do contato validados (e-mail válido, mensagem com tamanho mínimo e máximo) → 400 se inválidos.
- Proteção contra spam no contato: limite de envios por IP (ex.: 3 por hora) → 429.
- Projetos "em destaque" aparecem primeiro.

**Desafios extras**
- **Integração com a API do GitHub:** buscar automaticamente estrelas, linguagens e data do último commit de cada repositório, com cache (ex.: atualizar no máximo a cada hora) para não estourar o limite de requisições.
- **Contador de visitas** por página, com relatório simples de acessos por dia.
- **Blog:** posts em Markdown cadastrados pela área administrativa, com rascunho/publicado.
- **Notificação** por e-mail ao receber um contato, enviada de forma assíncrona.
- Testes, Docker, CI e deploy (checklist do nível 3).

**O que esse projeto mostra:** API consumida por um frontend real, autenticação, CORS, rate limiting, integração com API externa e cache, deploy — tudo visível para quem acessar o site.

**No README:** deixar claro que o frontend foi gerado com IA ou veio de um template e que o foco é o backend; incluir o link do site no ar.

---

## Nível 3: Como evoluir um projeto do nível 2

Em vez de começar um projeto novo, evolua o melhor projeto do nível 2. Um projeto profundo impressiona mais que vários rasos. Checklist de evolução:

- [ ] **Testes** unitários das regras de negócio e alguns testes de integração das rotas principais.
- [ ] **Docker Compose** subindo a API e o banco com um comando.
- [ ] **Documentação** da API com Swagger/OpenAPI.
- [ ] **CI** com GitHub Actions rodando os testes a cada push.
- [ ] **Deploy** com URL pública no README.
- [ ] **Logs** estruturados e um endpoint de health check (`/health`).
- [ ] **Uma integração externa** que faça sentido (ex.: ViaCEP para endereço, um gateway de pagamento em modo de teste, envio de e-mail).
- [ ] **Uma tarefa assíncrona** (ex.: enviar e-mail de confirmação numa fila, ou lembrete de agendamento 1 dia antes).
- [ ] **Seção "Decisões técnicas" no README**, explicando por que escolheu cada tecnologia e o que faria diferente — é o material perfeito para a entrevista.
