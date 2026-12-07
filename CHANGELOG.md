# Changelog

Todas as mudanças relevantes do projeto ficam aqui. O formato segue o [Keep a Changelog](https://keepachangelog.com/pt-BR/1.1.0/) e as versões seguem o [versionamento semântico](https://semver.org/lang/pt-BR/) (as regras estão em [CONTRIBUTING.md](CONTRIBUTING.md)).

## [Não lançado]

## [5.1.0] - 2026-12-07

### Alterado
- `/devkit:candidatar`: a verificação diária do e-mail é oferecida no fim da primeira conversa, mesmo sem candidatura enviada (antes, só depois do primeiro envio). A tarefa agendada passa a manter os arquivos do devkit em dia sozinha: status e próxima ação no `candidaturas.md`, a pessoa do processo na coluna Contato e no `contatos.md`, candidatura feita por fora achada pelo e-mail de confirmação, "sem resposta" depois de 30 dias, avisos com URGENTE para datas dos próximos 2 dias e uma linha no `historico.md`. A primeira execução olha os últimos 30 dias, roda logo depois de criada e, se não conseguir ler o e-mail, a tarefa é apagada.

## [5.0.0] - 2026-12-07

O Mentor de Carreira (plugin `mentor`, só para o primeiro estágio) virou o **devkit** (plugin `devkit`): uma caixa de ferramentas de carreira para devs no Brasil de qualquer nível, do estágio a staff e gestão. O repositório passa a se chamar `devkit`, e o marketplace também.

### Alterado
- O plugin se chama `devkit`, e os atalhos passam a ser `/devkit:...`. Quem usava o `mentor` desinstala o antigo e instala o novo; a pasta `Documentos\Carreira` é aproveitada.
- Cada ferramenta se ajusta ao nível da pessoa (estágio, mudança de área, júnior, pleno, sênior, staff e principal, gestão) e funciona sem perfil: pergunta só o que falta.
- `/devkit:briefing`: só monta o perfil (sem fases nem diagnóstico), a partir do currículo, com o bloco "O que busca", o que não pode ser citado e palestras e publicações. Passa um perfil do mentor para o formato novo.
- `/devkit:curriculo`: cria, avalia e otimiza ou adapta para uma vaga, com o original preservado, a `base.md` otimizada e o PDF legível para ATS. Modelos por nível, modo enxuto para quem tem experiência, duas versões para quem busca gestão e carreira técnica, regras para carreira longa, NDA, PJ com vários contratos e currículo em inglês.
- `/devkit:candidatar`: sites por nível, filtro pelo perfil e pela pretensão, alertas (golpe, PJ disfarçado de CLT, estágio irregular), currículo adaptado só quando vale, `dados-candidatura.md` com pretensão e respostas-base, e a verificação diária do e-mail.
- `/devkit:mensagem`: dez tipos, incluindo resposta a recrutador (com aviso de golpe), desistência e aviso de disponibilidade para a rede. Envia só pelo LinkedIn e pelo e-mail, com um "sim"; WhatsApp só como texto para colar. Guarda os contatos em `contatos.md`.
- `/devkit:ajuda`: lista as ferramentas e sugere uma pelos arquivos da pessoa.

### Adicionado
- `/devkit:linkedin`: revisa e escreve título, "Sobre", experiências, projetos e competências, cuida do Open to Work e dos avisos à rede, e aplica campo a campo pelo Claude in Chrome. Guarda os textos em `linkedin.md`.
- `/devkit:github`: revisa o perfil e os repositórios, avisa primeiro de segredo commitado e aplica README por pull request (o merge é da pessoa), bio, descrição e topics. Guarda a revisão em `github.md`.
- `/devkit:post`: sugere ideias de post tiradas do trabalho real da pessoa (projeto, problema resolvido, decisão técnica, marco, palestra, transição) e revisa o rascunho que ela escreveu, apontando o que está vago, o que soa como IA e os riscos (NDA, discrição). Não escreve o post nem publica: o texto é dela, para não somar mais conteúdo genérico de IA ao LinkedIn. Guarda as ideias em `posts.md`.
- Palavras-chave por área em `skills/referencias/palavras-chave/`: backend, frontend, dados, mobile e gestão, com um bloco para pleno e sênior.
- Regras de escrita em `skills/referencias/escrita.md`, comuns a todos os textos: sem cara de IA e nunca inventar fato.

### Removido
- `/mentor:passos`, `/mentor:estudar`, `/mentor:entrevista` e `/mentor:proposta` (mentoria fica fora do escopo por enquanto) e `/mentor:vitrine` (virou o `/devkit:linkedin` e o `/devkit:github`).
- Os guias de estudo por área e as fases (Base, Vitrine, Candidatura).
- O caminho de enviar e trocar arquivos num Projeto sem pasta: sem pasta, a ferramenta entrega o resultado na conversa.

## [4.0.0] - 2026-12-07

### Alterado
- Redesenho do zero (v4), comando por comando. Foco só em estágio no Brasil. Os dados da pessoa passam a ficar em arquivos separados por assunto (`perfil.md`, `historico.md`...) em vez do `plano-de-carreira.md` único.

### Adicionado
- `/mentor:briefing`: monta o perfil em 2 ou 3 blocos de perguntas (matrícula, área, o que já sabe, vitrine, tempo, local, urgência e candidaturas), dá uma olhada rápida na vitrine e diz em que fase a pessoa está (Base, Vitrine ou Candidatura) e qual o maior obstáculo. Sugere criar a pasta `Documentos\Carreira` na primeira vez.
- `/mentor:passos`: confere o que saiu da semana anterior (feito, em parte ou não feito, com o motivo) e monta os passos da semana pela fase, dentro das horas desta semana. O que travou por dificuldade volta quebrado em partes menores. No primeiro uso oferece um lembrete semanal: tarefa agendada no Claude, evento na agenda (pelo conector ou por um arquivo `.ics`) ou nenhum.
- `/mentor:candidatar`: busca vagas de estágio no Chrome da pessoa (Claude in Chrome), nos sites em que ela está logada, filtra pelo perfil com alertas para vagas irregulares ou golpes e mostra todas para ela escolher. Preenche as candidaturas em abas, com o currículo adaptado a cada vaga sem inventar nada, deixa para ela documentos, testes e captcha, e envia só as que ela aprovar. Registra tudo em `candidaturas.md`, acompanha o status e pode criar uma verificação diária do e-mail que só atualiza as candidaturas.
- `/mentor:curriculo`: cria, avalia e otimiza o currículo ou adapta para uma vaga que chegou por fora dos sites de estágio. Segue o método do [resume-optimizer-star-ats](https://github.com/guithepc/resume-optimizer-star-ats), de guithepc, adaptado a estágio: bullets em XYZ e STAR, nunca inventar métricas, diagnóstico de cada bullet, auditoria de palavras-chave de ATS só com evidência. Lê o LinkedIn e todos os repositórios do GitHub por dentro para achar projetos escondidos. A versão anterior vai para `curriculos/versoes-anteriores/`.
- Guias por área em `skills/guias/`, começando pelo de backend: o essencial para estágio por fase, stacks, projetos, palavras-chave de ATS e temas de entrevista. Baseado no roadmap.sh, no techguide.sh (Alura) e na trilha de back-end do Bora na Tech. O `/mentor:passos` e o `/mentor:curriculo` passam a usar o guia.
- Guia de frontend em `skills/guias/frontend.md`, no mesmo formato: HTML e CSS, JavaScript, APIs e React na Base (com o site no ar); TypeScript, rotas, acessibilidade, layout do Figma e testes de componente na Vitrine. React como padrão sem outra pista, com Angular e Vue na tabela de stacks. Baseado no roadmap.sh e no techguide.sh (Alura).
- Guia de dados em `skills/guias/dados.md`, no mesmo formato, com análise de dados e BI no centro e engenharia e ciência de dados como desvio: planilhas, SQL, estatística descritiva, Power BI, Git e Python com pandas na Base; pergunta de negócio, limpeza, SQL intermediário, modelagem e DAX, dados abertos brasileiros e publicação na Vitrine. A entrevista inclui um grupo de negócio e comunicação (KPI, o caso "as vendas caíram 20%"). Baseado no roadmap.sh e no techguide.sh (Alura).
- Pasta da mentoria no app do Claude: com plano pago, um projeto do Cowork no Claude Desktop ligado a `Documentos\Carreira` ("Use an existing folder"); no plano gratuito ou só na web, os arquivos vão para um Projeto comum, e o mentor lê de lá e entrega no fim, completo, cada arquivo que mudou. O passo a passo fica no `/mentor:briefing`. O `perfil.md` passa a guardar o nome completo, que o briefing pergunta e o `/mentor:mensagem` e o `/mentor:curriculo` usam.
- Quem vem da v3: o `/mentor:briefing` aproveita o `plano-de-carreira.md` (na pasta da conversa ou em `~/.mentor-carreira/`) para montar o perfil novo, pergunta só o que falta e oferece passar as candidaturas em andamento. O plano antigo não é apagado.
- `/mentor:entrevista`: simula entrevistas de estágio (RH, técnica e teste de lógica) com avaliação no fim e exemplos de resposta melhor com as palavras da pessoa, e prepara para uma entrevista marcada a partir da vaga (com pesquisa na web sobre a empresa, quando der). Guarda os pontos a melhorar em `entrevistas.md` e atualiza a vaga no `candidaturas.md`. O `/mentor:passos` passa a recomendar o comando na fase Candidatura.
- `/mentor:estudar`: modo estudo a partir do [mentor-prompt](https://github.com/guithepc/mentor-prompt), de guithepc. O mentor guia com perguntas e nunca entrega a solução, no passo de estudo da semana, num assunto que a pessoa trouxer ou, sem passos, no próximo item do guia da área. A regra pessoal (o ponto fraco e a fuga) sai do que o mentor já sabe da pessoa. Pode gravar as regras no fim do `CLAUDE.md` de um repositório de estudo. Cada sessão vira uma linha no `historico.md`.
- `/mentor:vitrine`: revisa o GitHub (perfil e até 3 repositórios por dentro) e o LinkedIn, com uma lista do que falta por prioridade, sem nota. Avisa primeiro se houver segredo commitado. Escreve o que falta (README de projeto e de perfil, título, "Sobre" e projetos do LinkedIn) em XYZ e STAR, sem inventar número, e, com um "sim", aplica por pull request no GitHub ou campo a campo no LinkedIn pelo Claude in Chrome. O `/mentor:passos` passa a recomendar o comando, e o `/mentor:curriculo`, na fase Vitrine.
- `/mentor:mensagem`: escreve as mensagens da busca por estágio (indicação, recrutador, alguém da empresa, follow-up, agradecimento, resposta a recusa, pedido de prazo), sem cara de texto de IA (usa a skill humanizer se estiver instalada; senão, regras adaptadas do [humanizer](https://github.com/blader/humanizer), de blader). Sugere as que estão na hora pelo `candidaturas.md` e pelo `entrevistas.md`, procura o destinatário no LinkedIn se a pessoa pedir e, com um "sim", envia pelo LinkedIn ou e-mail dela. Atualiza a vaga no `candidaturas.md` para não repetir o follow-up.
- `/mentor:proposta`: avalia uma proposta de estágio, primeiro pela Lei do Estágio (com aviso claro para golpe ou vaga disfarçada) e depois pelo que vale além da bolsa. Compara propostas lado a lado com as prioridades da pessoa, sem nota, pesquisa a bolsa no mercado quando há busca na web (nunca faixa de memória) e ajuda a negociar, com os textos pelo `/mentor:mensagem`. Atualiza a vaga no `candidaturas.md` (proposta, aceita ou recusada por ela).
- `/mentor:ajuda`: mostra os comandos em dois grupos (o guia e a caixa de ferramentas), uma linha cada, e fecha com o comando que faz sentido agora pelos arquivos da pessoa (briefing, proposta em aberto, entrevista marcada, mensagem na hora ou passos). Com uma necessidade escrita junto, aponta o comando certo e oferece começar na hora; com uma dúvida sobre o plugin, responde curto.

### Removido
- Os atalhos da v3 que não voltaram: `/mentor:diagnostico` (virou o `/mentor:briefing`), `/mentor:checkin`, `/mentor:revisao` e `/mentor:rotina` (viraram o `/mentor:passos`), `/mentor:vagas` (virou o `/mentor:candidatar`), `/mentor:curriculo-avaliar`, `/mentor:curriculo-corrigir` e `/mentor:curriculo-adaptar` (viraram o `/mentor:curriculo`), `/mentor:agenda` e `/mentor:salvar`.
- A skill `mentor-carreira-dev` e as referências da v3, as tarefas agendadas (check-in semanal e fechamento do mês) e o relatório mensal.

## [3.0.2] - 2026-12-02

### Corrigido
- Nas conversas e Projetos do app do Claude, o mentor não oferecia as tarefas agendadas, porque procurava só a ferramenta da aba Code (`create_scheduled_task`). Agora ele aceita também os gatilhos agendados (`create_trigger`) criados para rodar no computador da pessoa, e decide pelo que a ferramenta faz, não pelo nome.

## [3.0.1] - 2026-12-02

### Corrigido
- O check-in e a revisão não recomendavam agendar as tarefas no app do Claude: a ferramenta de tarefas agendadas vem para ser carregada sob demanda e o mentor desistia sem procurar. Agora ele procura antes de decidir.

### Alterado
- A instalação no README recomenda usar o mentor dentro de um Projeto do app do Claude, passo a passo com prints.

## [3.0.0] - 2026-12-02

### Alterado
- Menos atalhos: `/mentor:progresso` e `/mentor:passos` viraram `/mentor:revisao`, que inclui o relatório mensal quando ele estiver vencido.
- `/mentor:vaga`, `/mentor:buscar-vagas`, `/mentor:candidaturas` e `/mentor:empresas` viraram `/mentor:vagas`, que decide a ação pelo que vem junto: nada (busca), uma vaga (análise), uma candidatura (registro) ou "empresas" (empresas-alvo).
- `/mentor:preparar` e `/mentor:historias` entraram no `/mentor:entrevista`: com o nome de uma empresa, ele monta a preparação antes de oferecer a simulação; com "historias", trabalha o banco de histórias STAR. O `/mentor:salvar` continua separado, para fechar a simulação por voz.
- `/mentor:github`, `/mentor:revisar-repo` e `/mentor:linkedin` viraram `/mentor:vitrine`, que descobre pelo link o que revisar (repositório, perfil do GitHub ou LinkedIn) e, sem nada junto, faz a avaliação geral com a nota de cada parte.
- `/mentor:curriculo` virou três: `/mentor:curriculo-avaliar` (nota e pendências salvas em `curriculos/avaliacao.md`, sem mexer no arquivo), `/mentor:curriculo-corrigir` (aplica as pendências, gera a nova versão e move a anterior para `versoes-anteriores/`) e `/mentor:curriculo-adaptar` (adapta o currículo a uma vaga, pelo nome de uma vaga do plano, pelo link ou pelo texto, e salva em `curriculos/adaptados/`).

### Removido
- `/mentor:cobranca`: para mudar o nível de cobrança, basta pedir na conversa ("pode pegar mais pesado", "vai com calma"); o mentor confirma e grava no plano.
- `/mentor:relatorio`: o relatório mensal passa a rodar no fechamento do mês agendado, dentro da `/mentor:revisao` ou quando a pessoa pede. Os nomes antigos dos atalhos removidos continuam sendo entendidos quando escritos na conversa.

### Adicionado
- Tarefas agendadas: no fim do diagnóstico ou do `/mentor:rotina`, o mentor oferece criar o check-in semanal e o fechamento do mês (relatório, candidaturas sem resposta, passos vencidos e empresas que abrem no mês). O `/mentor:checkin`, a `/mentor:revisao` e o relatório mensal recomendam, em uma linha, agendar a tarefa que falta; uma recusa vale por 30 dias. As tarefas só são criadas numa conversa aberta na pasta da mentoria, onde elas vão rodar. Nova referência `tarefas-agendadas.md` e seção opcional "Tarefas agendadas" no plano (sem mudança de formato).

## [2.2.0] - 2026-12-02

### Adicionado
- `/mentor:estudar`: modo estudo, em que o mentor guia com perguntas em vez de dar a resposta pronta. Funciona numa conversa (o plano ganha uma linha com o que a pessoa resolveu sozinha e onde travou) ou gravado no fim do `CLAUDE.md` de um repositório de estudo. Uma das regras vem do plano: o ponto fraco da pessoa e o que ela costuma fazer para fugir dele. Ideia do [mentor-prompt](https://github.com/guithepc/mentor-prompt).
- `/mentor:rotina` indica o modo estudo para os blocos de lógica e de estudo técnico.

## [2.1.0] - 2026-12-02

### Adicionado
- `/mentor:agenda`: lê a agenda da pessoa (TickTick, Todoist, Google Calendar ou o app conectado), sugere onde encaixar as tarefas do plano sem lotar dias cheios e cria os itens depois da aprovação.
- Modo automático: autorizado uma vez, a agenda é sincronizada no fim de cada conversa, sempre lendo a semana antes. Os itens do plugin ganham etiqueta própria e ficam registrados no plano para não duplicar.
- Seção opcional "Agenda" no plano (sem mudança de formato).

## [2.0.3] - 2026-12-01

### Alterado
- Descrições padronizadas com o plugin irmão: o plugin, o marketplace e todos os atalhos seguem o mesmo formato ("Atalho do <nome> (plugin <x>) — <o que faz>. Use quando o usuário digitar /<x>:<atalho>.").

## [2.0.2] - 2026-12-01

### Corrigido
- A linha com o nome da conversa só aparece quando o atalho abre a conversa. Um atalho usado no meio de uma conversa que já começou não repete a linha.

## [2.0.1] - 2026-12-01

### Corrigido
- Os atalhos agora seguem as regras gerais que eles pulavam: a primeira resposta começa com o nome da conversa (`<Tipo> - (DD/MM/AAAA)`) e a conversa sempre ganha uma linha no histórico do plano.

## [2.0.0] - 2026-12-01

**Formato do plano: 1** (sem mudança: o seu plano continua igual).

### Alterado
- **O mentor virou um plugin chamado `mentor`**, que se instala pelo app do Claude (Customize > Plugins) ou pelo Claude Code (`/plugin`). A instalação com `npx skills add` saiu do README.
- **Os atalhos mudaram de nome:** `/mentor-checkin` agora é `/mentor:checkin`, `/mentor-vaga` é `/mentor:vaga`, e assim por diante para todos. O mentor ainda entende o nome antigo e a palavra sozinha ("checkin").
- A pasta da mentoria não é mais fixa em `~/.mentor-carreira/`: o mentor usa primeiro a pasta ligada à conversa, se ela tiver um `plano-de-carreira.md`, e só depois `~/.mentor-carreira/`. Ele nunca cria arquivos da mentoria dentro de um projeto de código.
- Aviso do README deixa claro que o mentor não substitui conversar com gente da área.

### Adicionado
- Simulação de entrevista por voz no app do Claude: `/mentor:entrevista` e `/mentor:preparar` escrevem o roteiro por texto, a simulação acontece por voz e `/mentor:salvar` registra a avaliação no plano.
- `/mentor:salvar`: registra no plano a simulação da conversa, ou a partir de um relatório colado.
- Cada conversa ganha um nome com o tipo e a data, como `Check-in - (01/12/2026)`, no mesmo padrão do plugin `ingles`.
- Seção "Usar com um Projeto do Claude" no README, com as instruções prontas para o projeto.
- `scripts/empacotar.ps1`, que gera `dist/mentor.zip` para testar o plugin no app antes de publicar.

### Como migrar da 1.x
1. Remova os atalhos antigos para não ficarem duplicados: apague as pastas `mentor-*` e `mentor-carreira-dev` de `~/.claude/skills/` (e de `~/.agents/skills/`, se você instalou com `npx skills`).
2. Instale o plugin seguindo o README.
3. O seu plano e a pasta `~/.mentor-carreira/` continuam onde estão e funcionam sem mudança.

## [1.0.0] - 2026-12-01

Primeira versão lançada. **Formato do plano: 1.**

### Adicionado
- Mentor de carreira com diagnóstico, cinco fases, até 3 próximos passos, rotina semanal, check-in, relatório mensal e nível de cobrança ajustável.
- Arquivo de plano (`~/.mentor-carreira/plano-de-carreira.md`) com painel, candidaturas, empresas-alvo, banco de histórias e simulações de entrevista.
- Guia detalhado de backend: trilha, stacks, projetos e perguntas de entrevista.
- `/mentor:buscar-vagas`: busca vagas abertas, ordena pelas mais compatíveis e ajuda a preencher as candidaturas aprovadas.
- Leitura do currículo como um ATS e padrão XYZ nas experiências.
- `/mentor:revisar-repo`: revisão de cada repositório com nota.
- Pasta da mentoria padronizada, com currículos (atual, versões anteriores e adaptados por vaga) e roteiros de preparação para entrevistas.
- Campo "Formato do plano" e regra para migrar planos antigos sem perder conteúdo.
- Este changelog e as regras de versionamento.

[Não lançado]: https://github.com/jg-abreu/mentor-carreira-dev/compare/v4.0.0...HEAD
[4.0.0]: https://github.com/jg-abreu/mentor-carreira-dev/releases/tag/v4.0.0
[2.2.0]: https://github.com/jg-abreu/mentor-carreira-dev/releases/tag/v2.2.0
[2.1.0]: https://github.com/jg-abreu/mentor-carreira-dev/releases/tag/v2.1.0
[2.0.3]: https://github.com/jg-abreu/mentor-carreira-dev/releases/tag/v2.0.3
[2.0.2]: https://github.com/jg-abreu/mentor-carreira-dev/releases/tag/v2.0.2
[2.0.1]: https://github.com/jg-abreu/mentor-carreira-dev/releases/tag/v2.0.1
[2.0.0]: https://github.com/jg-abreu/mentor-carreira-dev/releases/tag/v2.0.0
[1.0.0]: https://github.com/jg-abreu/mentor-carreira-dev/releases/tag/v1.0.0
