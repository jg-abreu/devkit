# Mentor de Carreira para Devs Iniciantes

Um plugin para o Claude (app e Claude Code) que funciona como um **mentor de carreira** para quem busca o **primeiro estágio ou a primeira vaga júnior** em tecnologia no Brasil.

Em vez de dicas genéricas, o mentor:

- **faz um diagnóstico** de onde você está (formação, conhecimentos, projetos, GitHub, LinkedIn, tempo disponível);
- **identifica sua fase** — Fundamentos, Construção, Vitrine, Candidatura ou Ajuste fino;
- **define no máximo 3 próximos passos** concretos, com o motivo de cada um;
- monta uma **rotina semanal de estudos** com base nas horas que você realmente tem;
- **analisa vagas**: você cola uma vaga e ele diz o quanto você atende e se vale se candidatar;
- **busca vagas para você**: procura vagas abertas, ordena pelas mais compatíveis com o seu perfil e, para as que você aprovar, preenche a candidatura junto com você. Ele nunca digita senhas ou documentos e só envia depois do seu "sim" (veja "Busca de vagas" abaixo);
- **simula entrevistas por texto ou por voz**, com avaliação registrada no plano;
- tem um **modo estudo** em que guia com perguntas em vez de dar a resposta pronta;
- faz **check-ins semanais** rápidos para manter o ritmo;
- tem **nível de cobrança ajustável**: gentil, equilibrado ou linha dura;
- mantém um **painel com seus números** (horas, projetos, candidaturas, entrevistas), uma **tabela de candidaturas**, uma lista de **empresas-alvo** e um **banco de histórias** para entrevistas;
- faz um **relatório mensal** comparando sua evolução com o mês anterior;
- **organiza seus arquivos** numa pasta da mentoria: o plano, os currículos (versão atual, versões anteriores e versões adaptadas por vaga) e os roteiros de preparação para entrevistas;
- **guarda seu progresso** no arquivo `plano-de-carreira.md` e, na próxima conversa, continua de onde parou;
- conhece o **mercado brasileiro**: regras da Lei do Estágio, onde encontrar vagas (LinkedIn, Gupy, CIEE, Nube...) e como funcionam os programas de estágio.

Serve para qualquer área, com um guia detalhado para **backend**.

## Instalação

O mentor é um plugin chamado `mentor`. Uma instalação traz o mentor e todos os atalhos.

### No app do Claude (recomendado: tem modo de voz)

1. Nas configurações, deixe ligada a criação e edição de arquivos (execução de código).
2. Em **Customize > Plugins**, clique em **Add > Add marketplace** e cole `jg-abreu/mentor-carreira-dev`. Depois instale o plugin **mentor**.
3. Crie uma pasta para a mentoria (por exemplo, `Documentos\Carreira`) e converse com o Claude **dentro dessa pasta**. É lá que ficam seu plano, seus currículos e seus roteiros de preparação.

Plugins instalados no app também aparecem no Claude Code da mesma conta. Os nomes dos menus podem mudar entre versões do app.

### No Claude Code

```
/plugin marketplace add jg-abreu/mentor-carreira-dev
/plugin install mentor@mentor-carreira
```

A pasta da mentoria fica em `~/.mentor-carreira/`, a não ser que você abra o Claude Code numa pasta que já tenha um `plano-de-carreira.md`.

### Onde ficam seus arquivos

O mentor procura o plano primeiro na pasta da conversa e depois em `~/.mentor-carreira/`. Se a conversa só tiver acesso à pasta dela, ele pergunta antes de criar a mentoria ali. Ele nunca espalha arquivos da mentoria dentro de um projeto de código.

```
<pasta da mentoria>/
├── plano-de-carreira.md
├── curriculos/
│   ├── atual/                 ← a versão em uso
│   ├── versoes-anteriores/
│   └── adaptados/             ← versões adaptadas a uma vaga
├── preparacao/                ← roteiros de preparação para entrevistas
└── candidaturas-arquivadas.md
```

### Atualizar

O plugin se atualiza pelo marketplace. O que mudou em cada versão está no [CHANGELOG.md](CHANGELOG.md) e nas [releases](https://github.com/jg-abreu/mentor-carreira-dev/releases). Se o formato do seu plano mudar, o mentor atualiza o arquivo na próxima conversa sem apagar nada.

**Vindo da versão 1.x?** Os atalhos mudaram de `/mentor-checkin` para `/mentor:checkin`. Apague as pastas `mentor-*` e `mentor-carreira-dev` de `~/.claude/skills/` (e de `~/.agents/skills/`, se você usou `npx skills`) para não ficarem duplicadas, e instale o plugin. Seu plano continua igual.

## Como usar

Basta conversar com o Claude. Por exemplo:

- "Me mentora, quero conseguir estágio em backend"
- "Quais os próximos passos para eu conseguir minha primeira vaga?"
- "Vamos revisar meu progresso"
- "Estou pronto para começar a me candidatar?"
- "Revisa o README do meu projeto pensando em recrutadores"

### Atalhos

Digite `/mentor` para ver todos na lista de comandos.

| Atalho | O que faz |
|---|---|
| `/mentor:diagnostico` | Diagnóstico completo e novo plano |
| `/mentor:checkin` | Check-in semanal rápido |
| `/mentor:progresso` | Revisão completa do progresso |
| `/mentor:passos` | Próximos passos atuais |
| `/mentor:rotina` | Monta ou ajusta a rotina de estudos |
| `/mentor:estudar` | Modo estudo: o mentor guia com perguntas em vez de dar a resposta pronta |
| `/mentor:agenda` | Lê sua agenda, sugere onde encaixar passos, candidaturas, follow-ups e check-ins, e cria as tarefas |
| `/mentor:vaga` | Analisa uma vaga (cole o texto ou link junto) |
| `/mentor:buscar-vagas` | Busca vagas abertas, ordena as mais compatíveis e ajuda a se candidatar às que você aprovar |
| `/mentor:candidaturas` | Registra ou atualiza candidaturas |
| `/mentor:empresas` | Monta ou revisa as empresas-alvo |
| `/mentor:entrevista` | Simula uma entrevista, por texto ou por voz, com avaliação |
| `/mentor:preparar` | Prepara você para a entrevista numa empresa e oferece treinar por voz |
| `/mentor:salvar` | Salva no plano a simulação que você acabou de fazer |
| `/mentor:mensagem` | Escreve mensagens (indicação, recrutador, follow-up...) |
| `/mentor:proposta` | Avalia, compara e negocia propostas |
| `/mentor:historias` | Prepara histórias STAR para entrevistas |
| `/mentor:github` / `/mentor:curriculo` / `/mentor:linkedin` | Revisa sua vitrine |
| `/mentor:revisar-repo` | Revisa cada repositório por dentro (README, código, testes, segurança), com nota por projeto |
| `/mentor:relatorio` | Relatório mensal |
| `/mentor:cobranca` | Muda o nível de cobrança |
| `/mentor:ajuda` | Lista os atalhos |

## Simulação de entrevista por voz

Entrevista é falada, e treinar falando mostra o que o texto esconde. No app do Claude, numa conversa dentro da pasta da mentoria, tudo acontece na mesma conversa:

1. **Digite** `/mentor:entrevista` (ou `/mentor:preparar <empresa>`). O mentor lê seu plano e escreve o roteiro da simulação: a vaga, o tipo de entrevista, as perguntas e as histórias do seu banco que valem usar.
2. **Ligue o modo de voz** e responda. Ele faz uma pergunta por vez, como um entrevistador. Para encerrar, diga *encerrar entrevista*.
3. **Saia da voz e digite** `/mentor:salvar`. Ele lê a simulação na própria conversa, dá as notas por critério e registra tudo no plano.

O mentor recebe só a transcrição, não o áudio: ele avalia o que você disse (clareza, estrutura, exemplos), não tom de voz ou sotaque.

## Modo estudo

Com `/mentor:estudar`, o mentor para de entregar a resposta pronta. Ele pergunta até você chegar na resposta, pede o porquê de cada decisão, manda tentar antes de pesquisar a sintaxe e pede o desenho antes do código. Uma das regras é sua: o mentor lê no plano em que você trava e o que costuma fazer em vez de insistir (pedir a solução, pular para uma feature nova), confirma com você e não deixa você fugir para lá. Se você tentou duas vezes e continua travado, ele ajuda um degrau por vez: uma dica, depois parte da solução, depois a solução explicada e um problema parecido para você resolver sozinho.

Dá para usar de dois jeitos:

- **Numa conversa:** digite `/mentor:estudar algoritmos` (ou o assunto que for) e a conversa vira uma sessão de estudo. No fim, o plano ganha uma linha com o que você resolveu sozinho e onde travou.
- **Num repositório de estudo**, como uma pasta de exercícios de algoritmos: no Claude Code, rode `/mentor:estudar` dentro dele e o mentor oferece gravar as regras no fim do `CLAUDE.md`. Daí em diante, toda conversa naquele repositório já começa no modo estudo. Ele não faz commit, e não serve para projetos de trabalho, em que você precisa de código pronto.

A ideia veio do [mentor-prompt](https://github.com/guithepc/mentor-prompt), de guithepc.

## Agenda

O mentor coloca na sua agenda os próximos passos, as candidaturas da semana, os follow-ups, a preparação para entrevistas, a rotina e o check-in. Funciona com o app de tarefas ou calendário que você tiver conectado ao Claude (TickTick, Todoist, Google Calendar, Microsoft To Do…).

1. **Lê a sua semana primeiro:** compromissos, dias cheios, tarefas atrasadas e o que o plugin `ingles` já marcou.
2. **Sugere** onde cada item cabe, com o motivo, sem lotar os dias cheios.
3. **Cria** depois do seu "sim".

Na primeira vez (`/mentor:agenda`) ele pergunta se pode fazer isso sozinho daqui pra frente. Com o "sim", a agenda passa a ser atualizada no fim de cada conversa, sempre lendo a semana antes, e ele só pergunta de novo se a semana não comportar tudo. Ele nunca apaga tarefas e nunca mexe nas que você criou sem perguntar. Para desligar, é só pedir.

**Uma permissão só:** na primeira vez que o plugin criar uma tarefa, o app do Claude pede permissão para usar o conector da sua agenda. Escolha **Always allow** para não ser perguntado de novo.

**Sem abrir o Claude:** no Projeto da mentoria, em **Scheduled**, crie uma tarefa semanal que rode `/mentor:agenda` (por exemplo, domingo à noite).

**TickTick:** ele ainda não está no diretório de conectores do Claude. Para usar, conecte um servidor MCP de TickTick; enquanto isso, o plugin entrega a lista pronta para você copiar.

## Usar com um Projeto do Claude

Um Projeto do Claude deixa todas as conversas da mentoria num lugar só. Crie um projeto (por exemplo, "Carreira") e cole isto nas instruções do projeto:

```
Toda conversa neste projeto é uma conversa de mentoria de carreira.
Use o plugin "mentor" (skill mentor-carreira-dev) desde a primeira mensagem.
Leia e salve o plano (plano-de-carreira.md) na pasta da mentoria desta conversa,
seguindo as regras do mentor para escolher a pasta.
Use uma conversa nova para cada check-in, revisão ou simulação de entrevista.
Responda sempre em português do Brasil.
```

**Não coloque o plano nos arquivos do projeto.** Ali o Claude só lê, não atualiza: o mentor leria o plano, mas não conseguiria salvar o check-in, as candidaturas ou a simulação. O plano fica na pasta da mentoria.

## Busca de vagas

O `/mentor:buscar-vagas` funciona melhor quando o Claude consegue controlar um navegador: aí ele busca e preenche as candidaturas com você. No app do Claude, isso depende da extensão Claude in Chrome conectada (ou do navegador do app, quando disponível). Sem navegador, ele busca na web e entrega os links e os textos prontos, ou trabalha com as vagas que você colar. O resultado pode variar entre o app e o Claude Code.

## Estrutura

```
.claude-plugin/
├── plugin.json                      # o plugin "mentor"
└── marketplace.json                 # o marketplace, para instalar pelo GitHub
skills/
├── mentor-carreira-dev/             # o mentor
│   ├── SKILL.md                     # instruções principais
│   └── references/
│       ├── backend.md               # trilha de backend e checklist de autoavaliação
│       ├── backend-stacks.md        # stack por objetivo e roteiro por linguagem
│       ├── backend-projetos.md      # enunciados completos de projetos
│       ├── backend-entrevista.md    # perguntas técnicas de entrevista
│       ├── recursos-estudo.md       # materiais gratuitos para estudar
│       ├── vitrine.md               # GitHub, LinkedIn, currículo, nota e portfólio
│       ├── modelos-vitrine.md       # modelos de README, currículo e LinkedIn
│       ├── processo-seletivo.md     # candidaturas, testes, dinâmicas e entrevistas
│       ├── voz.md                   # simulação de entrevista por voz e /mentor:salvar
│       ├── estudo.md                # modo estudo e bloco para o CLAUDE.md
│       ├── mensagens.md             # modelos de mensagens
│       ├── propostas.md             # avaliar, comparar e negociar propostas
│       ├── busca-e-candidatura.md   # buscar vagas e candidatura assistida
│       ├── revisao-repositorios.md  # revisão de cada repositório
│       ├── mercado-brasil.md        # Lei do Estágio, onde e quando procurar
│       ├── agenda.md                # ler a agenda, sugerir e criar as tarefas
│       └── modelo-plano.md          # formato do arquivo de progresso
└── <atalho>/SKILL.md                # um atalho por pasta: checkin, vaga, salvar... (/mentor:checkin)
scripts/
└── empacotar.ps1                    # gera dist/mentor.zip, para testar o plugin no app antes de publicar
```

## Projetos relacionados

- **[Professor de Inglês](https://github.com/jg-abreu/professor-ingles):** se seu objetivo inclui entrevista em inglês, o professor pode usar o banco de histórias do mentor para simular a entrevista em inglês.

## Contribuindo

- **Issues** (erros, informação desatualizada, ideias) são sempre bem-vindas.
- **Pull requests** são aceitos para correções de informação, guias de novas áreas (frontend, mobile, dados) e novos modelos. Mudanças na personalidade e nos fluxos do mentor começam por uma issue.

Os detalhes estão em [CONTRIBUTING.md](CONTRIBUTING.md).

## Aviso

Este mentor dá orientação geral de carreira. Ele não tem todas as respostas e não substitui conversar com gente da área, mas serve de base para você saber por onde ir. Ele também não garante vagas, e as informações sobre leis e plataformas podem mudar — confirme detalhes importantes nas fontes oficiais ou na sua instituição de ensino.

## Licença

[MIT](LICENSE)
