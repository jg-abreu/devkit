# Mentor de Carreira para Devs Iniciantes

Um plugin para o Claude (app e Claude Code) para quem busca o **primeiro estágio em tecnologia no Brasil**.

O mentor é duas coisas ao mesmo tempo:

- **Um guia:** conhece você com um briefing, diz em que fase você está (Base, Vitrine ou Candidatura) e monta os passos de cada semana dentro das horas que você tem. Na conversa seguinte, continua de onde parou.
- **Uma caixa de ferramentas:** comandos que resolvem na hora, com ou sem perfil: otimizar o currículo, revisar o GitHub e o LinkedIn, estudar com perguntas, se candidatar, escrever mensagens, simular entrevistas e avaliar propostas.

A ajuda é específica para a sua área, com guias escritos para **backend**, **frontend** e **dados**. Para outras áreas, o mentor usa o que sabe do mercado de estágio.

## Comandos

Digite `/mentor` para ver todos na lista de comandos. Dá para escrever junto com o comando o que você quer (`/mentor:curriculo adapta para esta vaga`).

**O guia**

| Comando | O que faz |
|---|---|
| `/mentor:briefing` | Monta o seu perfil e diz em que fase você está. Comece por aqui. |
| `/mentor:passos` | Confere a semana que passou e monta os passos desta, dentro das horas que você tem. |

**A caixa de ferramentas**

| Comando | O que faz |
|---|---|
| `/mentor:curriculo` | Cria, avalia e otimiza o currículo, ou adapta para uma vaga. |
| `/mentor:vitrine` | Revisa e escreve o GitHub (perfil e repositórios) e o LinkedIn. |
| `/mentor:estudar` | Modo estudo: o mentor guia com perguntas e não entrega a resposta pronta. |
| `/mentor:candidatar` | Busca vagas, se candidata com o seu "sim" e acompanha cada processo. Precisa do Claude in Chrome. |
| `/mentor:mensagem` | Escreve mensagens para recrutadores e contatos: indicação, follow-up, agradecimento. |
| `/mentor:entrevista` | Simula a entrevista (RH, técnica e lógica) e prepara você para uma entrevista marcada. |
| `/mentor:proposta` | Avalia uma proposta pela Lei do Estágio, compara propostas e ajuda a negociar. |
| `/mentor:ajuda` | Mostra os comandos e sugere o que faz sentido agora. |

## Instalação

O mentor é um plugin chamado `mentor`. Uma instalação traz todos os comandos.

### No app do Claude, com um Projeto ligado a uma pasta

É o jeito recomendado: o mentor lê e grava os seus arquivos numa pasta do seu computador, e toda conversa do Projeto já começa sabendo quem você é. Precisa do **Claude Desktop** num **plano pago** (Pro, Max, Team ou Enterprise), com o app aberto enquanto você usa. Os nomes dos menus podem mudar entre versões do app.

**1. Adicione o marketplace.** Em **Plugins**, clique em **Add > Add marketplace**, cole `jg-abreu/mentor-carreira-dev` e clique em **Sync**.

![Adicionar o marketplace jg-abreu/mentor-carreira-dev](docs/prints/01-marketplace.png)

**2. Adicione o plugin Mentor.** Ele aparece na lista de plugins. Na página dele dá para ver os comandos e a versão instalada.

![Página do plugin Mentor instalado](docs/prints/02-plugin.png)

**3. Crie a pasta e o Projeto.** Crie uma pasta `Carreira` dentro de `Documentos` (pode ficar vazia). No app, em **Projects > New project**, dê um nome (por exemplo, "Carreira") e clique em **Create project**.

![Criar o Projeto Carreira](docs/prints/03-projeto.png)

**4. Ligue a pasta ao Projeto.** Na página do Projeto, clique em **Add folder** e escolha `Documentos\Carreira`.

![Escolher a pasta da mentoria](docs/prints/04-pasta.png)

Quando o app perguntar se o Claude pode alterar arquivos nessa pasta, escolha **Always allow**. Sem isso, o mentor lê o perfil mas não consegue gravar o que muda.

![Permitir que o Claude altere os arquivos da pasta](docs/prints/05-permissao.png)

Pronto: o Projeto mostra **Context · 1 linked folder**.

![Projeto com a pasta ligada](docs/prints/06-pasta-ligada.png)

**5. Comece.** Numa conversa nova do Projeto, digite `/mentor:briefing`.

Plugins instalados no app também aparecem no Claude Code da mesma conta.

### No plano gratuito ou só pela web

O app não liga uma pasta do computador a um Projeto comum. O mentor funciona do mesmo jeito, com uma diferença: ele lê os arquivos, mas não grava.

1. Instale o plugin (passos 1 e 2 acima).
2. Rode `/mentor:briefing` numa conversa. No fim, ele entrega o `perfil.md` e o `historico.md`.
3. Em [claude.ai/projects](https://claude.ai/projects), crie um Projeto (o plano gratuito tem até 5) e envie os dois arquivos aos arquivos do Projeto.
4. Use o mentor nas conversas desse Projeto. No fim de cada uma, ele entrega completo cada arquivo que mudou, para você trocar no Projeto.

### No Claude Code

```
/plugin marketplace add jg-abreu/mentor-carreira-dev
/plugin install mentor@mentor-carreira
```

O mentor usa a pasta `~/Documents/Carreira` (no Windows em português, `Documentos\Carreira`) ou a pasta em que você abrir o Claude Code, se ela já tiver um `perfil.md`.

## Onde ficam seus dados

Numa pasta só sua, um arquivo por assunto. Cada comando lê só o que precisa e acrescenta uma linha ao histórico.

```
Documentos\Carreira\
├── perfil.md         ← quem você é: curso, área, o que sabe, vitrine, horas, fase
├── historico.md      ← uma linha por conversa
├── passos.md         ← os passos da semana
├── candidaturas.md   ← as vagas e a próxima ação de cada uma
├── entrevistas.md    ← o que foi bem e o que melhorar em cada simulação
└── curriculos/       ← o currículo base e as versões por vaga
```

O mentor nunca grava esses arquivos dentro de um projeto de código. Sem a pasta, ele ajuda do mesmo jeito, só não lembra de você na próxima conversa.

## O que o mentor faz na sua conta

No LinkedIn, no e-mail, nos sites de vaga e no GitHub, o mentor só age pela extensão Claude in Chrome, e só com o seu "sim" para cada envio. Sem a extensão, ele entrega o texto pronto para você colar. Ele não digita senha, documentos (CPF, RG) nem dados bancários, não responde testes e não resolve captcha.

## Atualizar

O plugin se atualiza pelo marketplace. O que mudou em cada versão está no [CHANGELOG.md](CHANGELOG.md) e nas [releases](https://github.com/jg-abreu/mentor-carreira-dev/releases).

**Vindo da versão 3?** A versão 4 foi refeita do zero, com comandos novos. O plano antigo (`plano-de-carreira.md`) não é apagado: rode `/mentor:briefing`, e o mentor aproveita o que está nele para montar o perfil novo, perguntando só o que falta.

## Créditos

- O `/mentor:curriculo` segue o método do [resume-optimizer-star-ats](https://github.com/guithepc/resume-optimizer-star-ats), de guithepc.
- O `/mentor:estudar` é baseado no [mentor-prompt](https://github.com/guithepc/mentor-prompt), de guithepc.
- O `/mentor:mensagem` usa as regras do [humanizer](https://github.com/blader/humanizer), de blader (MIT), para as mensagens não parecerem escritas por IA.
- Os guias por área usam o [roadmap.sh](https://roadmap.sh), o [techguide.sh](https://techguide.sh) (Alura) e, no de backend, o [Bora na Tech](https://boranatech.com.br/roadmaps), adaptados a estágio no Brasil.

## Projetos relacionados

- **[Método dos Poliglotas](https://github.com/jg-abreu/professor-ingles):** plugin de inglês com exposição, roleplay e shadowing, útil para entrevista em inglês.

## Contribuindo

Issues (erros, informação desatualizada, ideias) são sempre bem-vindas. Pull requests são aceitos para correções de informação e guias de novas áreas; mudanças nos comandos começam por uma issue. Os detalhes estão em [CONTRIBUTING.md](CONTRIBUTING.md).

## Aviso

Este mentor dá orientação geral de carreira. Ele não substitui conversar com gente da área e não garante vagas. Leis e plataformas mudam: confirme detalhes importantes nas fontes oficiais ou na sua instituição de ensino.

## Licença

[MIT](LICENSE)
