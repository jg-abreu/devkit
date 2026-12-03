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
- tem **nível de cobrança ajustável**: gentil, equilibrado ou linha dura (para trocar, é só pedir: "pode pegar mais pesado");
- mantém um **painel com seus números** (horas, projetos, candidaturas, entrevistas), uma **tabela de candidaturas**, uma lista de **empresas-alvo** e um **banco de histórias** para entrevistas;
- faz um **relatório mensal** comparando sua evolução com o mês anterior;
- **organiza seus arquivos** numa pasta da mentoria: o plano, os currículos (versão atual, versões anteriores e versões adaptadas por vaga) e os roteiros de preparação para entrevistas;
- **guarda seu progresso** no arquivo `plano-de-carreira.md` e, na próxima conversa, continua de onde parou;
- conhece o **mercado brasileiro**: regras da Lei do Estágio, onde encontrar vagas (LinkedIn, Gupy, CIEE, Nube...) e como funcionam os programas de estágio.

Serve para qualquer área, com um guia detalhado para **backend**.

## Instalação

O mentor é um plugin chamado `mentor`. Uma instalação traz o mentor e todos os atalhos.

### Recomendado: app do Claude + um Projeto

O jeito recomendado é instalar o plugin no app do Claude para computador e usar o mentor dentro de um **Projeto**:

- todas as conversas da mentoria ficam juntas, com as mesmas instruções;
- a pasta da mentoria fica ligada ao Projeto, então toda conversa já começa lendo o seu plano;
- tem **modo de voz** para simular entrevistas;
- as **tarefas agendadas** (check-in semanal e fechamento do mês) ficam e rodam dentro do Projeto.

Antes de começar, deixe ligada nas configurações a criação e edição de arquivos (execução de código). Os nomes dos menus podem mudar entre versões do app.

**1. Adicione o marketplace.** Em **Plugins**, clique em **Add > Add marketplace**, cole `jg-abreu/mentor-carreira-dev` e clique em **Sync**.

![Adicionar o marketplace jg-abreu/mentor-carreira-dev](docs/prints/01-marketplace.png)

**2. Adicione o plugin Mentor.** Ele aparece na lista de plugins. Na página dele dá para ver os atalhos e a versão instalada.

![Página do plugin Mentor instalado](docs/prints/02-plugin.png)

**3. Crie um Projeto.** Em **Projects > New project**, dê um nome (por exemplo, "Carreira") e clique em **Create project**.

![Criar o Projeto Carreira](docs/prints/03-projeto.png)

**4. Ligue a pasta da mentoria ao Projeto.** Na página do Projeto, clique em **Add folder**, abaixo da caixa de mensagem, e escolha a pasta onde vão ficar seu plano, seus currículos e seus roteiros (por exemplo, `Documentos\Carreira`; pode ser uma pasta vazia).

![Escolher a pasta da mentoria](docs/prints/04-pasta.png)

Quando o app perguntar se o Claude pode alterar arquivos nessa pasta, escolha **Always allow**. Sem isso, o mentor lê o plano mas não consegue salvar o check-in, as candidaturas ou a simulação.

![Permitir que o Claude altere os arquivos da pasta](docs/prints/05-permissao.png)

Pronto: o Projeto mostra **Context · 1 linked folder**.

![Projeto com a pasta ligada](docs/prints/06-pasta-ligada.png)

**5. Cole as instruções do Projeto.** Clique em **Instructions > Add** e cole:

```
Toda conversa neste projeto é uma conversa de mentoria de carreira.
Use o plugin "mentor" (skill mentor-carreira-dev) desde a primeira mensagem.
Leia e salve o plano (plano-de-carreira.md) na pasta da mentoria desta conversa,
seguindo as regras do mentor para escolher a pasta.
Use uma conversa nova para cada check-in, revisão ou simulação de entrevista.
Responda sempre em português do Brasil.
```

**6. Teste.** Numa conversa nova do Projeto, digite `/mentor`: a lista de atalhos aparece. Comece por `/mentor:diagnostico`.

![Atalhos do mentor numa conversa do Projeto](docs/prints/07-atalhos.png)

**Não coloque o plano nos arquivos do Projeto** (em Context, como arquivo enviado). Ali o Claude só lê, não atualiza. O plano fica na pasta ligada.

Plugins instalados no app também aparecem no Claude Code da mesma conta.

### Sem Projeto

Também funciona numa conversa comum do app aberta na pasta da mentoria: o mentor procura o plano na pasta da conversa. Você só perde as instruções fixas e as conversas agrupadas.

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

**Vindo da versão 2.x?** Alguns atalhos foram juntados: `/mentor:progresso` e `/mentor:passos` viraram `/mentor:revisao`; `/mentor:vaga`, `/mentor:buscar-vagas`, `/mentor:candidaturas` e `/mentor:empresas` viraram `/mentor:vagas`; `/mentor:preparar` e `/mentor:historias` viraram `/mentor:entrevista <empresa>` e `/mentor:entrevista historias`; `/mentor:github`, `/mentor:revisar-repo` e `/mentor:linkedin` viraram `/mentor:vitrine` (cole o link); `/mentor:curriculo` virou `/mentor:curriculo-avaliar`, com o `/mentor:curriculo-corrigir` para aplicar as correções e o `/mentor:curriculo-adaptar` para adaptar a uma vaga; o `/mentor:relatorio` virou a tarefa agendada do fechamento do mês (pedir "faz meu relatório" continua funcionando). Seu plano continua igual.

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
| `/mentor:revisao` | Revisão completa do progresso, com o relatório mensal quando estiver vencido |
| `/mentor:rotina` | Monta ou ajusta a rotina de estudos e oferece agendar o check-in e o fechamento do mês |
| `/mentor:estudar` | Modo estudo: o mentor guia com perguntas em vez de dar a resposta pronta |
| `/mentor:agenda` | Lê sua agenda, sugere onde encaixar passos, candidaturas, follow-ups e check-ins, e cria as tarefas |
| `/mentor:vagas` | Sozinho, busca vagas e ajuda a se candidatar às que você aprovar; com um link ou texto, analisa a vaga; com "me candidatei na X", registra; com "empresas", cuida das empresas-alvo |
| `/mentor:entrevista` | Simula uma entrevista, por texto ou por voz, com avaliação; com o nome de uma empresa (`/mentor:entrevista Itaú`), prepara você para ela antes; com "historias", prepara suas histórias STAR |
| `/mentor:salvar` | Salva no plano a simulação que você acabou de fazer |
| `/mentor:mensagem` | Escreve mensagens (indicação, recrutador, follow-up...) |
| `/mentor:proposta` | Avalia, compara e negocia propostas |
| `/mentor:vitrine` | Revisa o que você colar: link de um repositório (por dentro, com nota), do perfil do GitHub ou do LinkedIn. Sozinho, dá a nota de cada parte e diz por onde começar |
| `/mentor:curriculo-avaliar` | Avalia o currículo (nota, leitura por ATS, padrão XYZ) e salva a lista do que corrigir |
| `/mentor:curriculo-corrigir` | Corrige o currículo com base na avaliação e gera a nova versão, guardando a anterior |
| `/mentor:curriculo-adaptar` | Adapta o currículo para uma vaga: o nome de uma vaga do seu plano (`/mentor:curriculo-adaptar Itaú`), o link ou o texto dela |
| `/mentor:ajuda` | Lista os atalhos |

## Simulação de entrevista por voz

Entrevista é falada, e treinar falando mostra o que o texto esconde. No app do Claude, numa conversa dentro da pasta da mentoria, tudo acontece na mesma conversa:

1. **Digite** `/mentor:entrevista` (ou `/mentor:entrevista <empresa>`). O mentor lê seu plano e escreve o roteiro da simulação: a vaga, o tipo de entrevista, as perguntas e as histórias do seu banco que valem usar.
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

## Tarefas agendadas

No app do Claude para computador, o mentor oferece (no fim do diagnóstico ou do `/mentor:rotina`) criar duas tarefas agendadas, para o ritmo não depender de você lembrar:

- **Check-in semanal:** no dia da sua rotina, abre uma conversa já com as perguntas do check-in.
- **Fechamento do mês:** no dia 1, gera o relatório mensal sozinho, marca como "sem resposta" as candidaturas paradas há mais de 30 dias, lista os passos vencidos e as empresas-alvo que abrem vagas no mês, e te avisa com um resumo.

Num Projeto, elas são criadas para rodar no seu computador, porque é ali que está a pasta da mentoria, e aparecem em **Scheduled**, na barra lateral. Elas só rodam com o app aberto e o computador ligado (se o app estiver fechado na hora, rodam quando ele abrir). O fechamento grava no plano sem você olhando, então precisa de permissão para editar arquivos. Sem tarefas agendadas (na web ou no celular), o `/mentor:agenda` coloca o check-in no seu calendário.

![As duas tarefas do mentor em Scheduled, rodando neste computador, no Projeto Carreira](docs/prints/08-tarefas.png)

**TickTick:** ele ainda não está no diretório de conectores do Claude. Para usar, conecte um servidor MCP de TickTick; enquanto isso, o plugin entrega a lista pronta para você copiar.

## Busca de vagas

O `/mentor:vagas` funciona melhor quando o Claude consegue controlar um navegador: aí ele busca e preenche as candidaturas com você. No app do Claude, isso depende da extensão Claude in Chrome conectada (ou do navegador do app, quando disponível). Sem navegador, ele busca na web e entrega os links e os textos prontos, ou trabalha com as vagas que você colar. O resultado pode variar entre o app e o Claude Code.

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

- **[Método dos Poliglotas](https://github.com/jg-abreu/professor-ingles):** plugin de inglês com exposição, roleplay e shadowing. Se seu objetivo inclui entrevista em inglês, o roleplay de entrevista pode usar o banco de histórias do mentor.

## Contribuindo

- **Issues** (erros, informação desatualizada, ideias) são sempre bem-vindas.
- **Pull requests** são aceitos para correções de informação, guias de novas áreas (frontend, mobile, dados) e novos modelos. Mudanças na personalidade e nos fluxos do mentor começam por uma issue.

Os detalhes estão em [CONTRIBUTING.md](CONTRIBUTING.md).

## Aviso

Este mentor dá orientação geral de carreira. Ele não tem todas as respostas e não substitui conversar com gente da área, mas serve de base para você saber por onde ir. Ele também não garante vagas, e as informações sobre leis e plataformas podem mudar — confirme detalhes importantes nas fontes oficiais ou na sua instituição de ensino.

## Licença

[MIT](LICENSE)
