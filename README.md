# devkit

Uma caixa de ferramentas de carreira para **devs no Brasil, de qualquer nível**: estágio, júnior, pleno, sênior, staff, gestão e quem está mudando de área. É um plugin do Claude e funciona no app (conversas e Projetos) e no Claude Code.

**Instalar:** `jg-abreu/devkit`, no app do Claude ou no Claude Code · **Stack:** plugin do Claude · skills em Markdown

Cada ferramenta resolve uma coisa na hora: o currículo, o LinkedIn, o GitHub, um post, uma candidatura, uma mensagem. Com a extensão Claude in Chrome, o devkit também faz a parte chata no seu navegador (aplica o texto no LinkedIn, preenche a candidatura, envia a mensagem), sempre com o seu "sim" para cada envio.

## Sumário

- [O que faz](#o-que-faz)
- [Como instalar](#como-instalar)
- [Como foi feito](#como-foi-feito)
- [O que quebrou e o que aprendi](#o-que-quebrou-e-o-que-aprendi)
- [Testes](#testes)

## O que faz

### Comandos

Digite `/devkit` para ver todos na lista de comandos. Dá para escrever junto com o comando o que você quer (`/devkit:curriculo adapta para esta vaga`).

| Comando | O que faz |
|---|---|
| `/devkit:briefing` | Monta o seu perfil, para as outras ferramentas não perguntarem tudo de novo. Recomendado para começar. |
| `/devkit:curriculo` | Avalia, otimiza ou cria o currículo, ou adapta para uma vaga. Bullets com resultado, palavras-chave de ATS e PDF legível para os sistemas de seleção. |
| `/devkit:linkedin` | Revisa e escreve o perfil do LinkedIn e aplica campo a campo com o seu "sim". Cuida do Open to Work e da discrição se você está empregado. |
| `/devkit:github` | Revisa o perfil e os repositórios, escreve README, bio e descrição e aplica por pull request (o merge é seu). |
| `/devkit:post` | Sugere ideias de post tiradas do seu trabalho e revisa o rascunho que você escreveu. Não escreve nem publica: o post é seu. |
| `/devkit:candidatar` | Busca vagas, se candidata com o seu "sim" e acompanha cada processo. Precisa do Claude in Chrome. |
| `/devkit:mensagem` | Escreve e envia mensagens: indicação, recrutador, follow-up, agradecimento, resposta a proposta. |
| `/devkit:ajuda` | Mostra as ferramentas e sugere o que faz sentido agora. |

Nenhuma ferramenta exige o briefing antes: quem vai direto ao currículo, por exemplo, recebe só as perguntas que faltam.

### O que o devkit faz e o que não faz

- **Nada inventado.** Currículo, perfil, posts e mensagens usam só o que você contou ou o que está nos seus arquivos e perfis. Se falta um número, ele pergunta.
- **Um "sim" por ação.** Cada envio, publicação ou mudança na sua conta espera a sua confirmação para aquele item.
- **Discrição.** Se você está empregado e busca com discrição, o devkit não liga o Open to Work público, não usa o e-mail da empresa e não se candidata a vagas da empresa atual.
- **Limites.** Ele não digita senha, documentos (CPF, RG, CNPJ) nem dados bancários, não responde testes e não resolve captcha. WhatsApp: só o texto para você colar.
- **A única coisa automática** é a verificação diária do e-mail, oferecida no fim do seu primeiro `/devkit:candidatar`: uma tarefa agendada que lê o e-mail das candidaturas e atualiza sozinha o `candidaturas.md`, o `contatos.md`, o `avisos.md` e o `historico.md`, sem responder nem clicar em nada.

Fora do escopo por enquanto: vagas e currículos para fora do Brasil e mentoria (plano de estudos, simulação de entrevista).

## Como instalar

O plugin se chama `devkit`. Uma instalação traz todos os comandos.

### No app do Claude

1. Em **Plugins**, clique em **Add > Add marketplace**, cole `jg-abreu/devkit` e clique em **Sync**.
2. Adicione o plugin **devkit**, que aparece na lista.
3. **Para o devkit lembrar de você entre conversas** (recomendado): crie uma pasta `Carreira` dentro de `Documentos`. No Claude Desktop, em **Projects > New project**, crie um Projeto e, na página dele, clique em **Add folder** e escolha a pasta. Quando o app perguntar se o Claude pode alterar arquivos ali, escolha **Always allow**. Precisa de um plano pago, com o app aberto enquanto você usa.
4. Numa conversa nova do Projeto, digite `/devkit:briefing`.

Sem a pasta, o devkit ajuda do mesmo jeito; só não lembra de você na próxima conversa. Os nomes dos menus podem mudar entre versões do app.

### No Claude Code

```
/plugin marketplace add jg-abreu/devkit
/plugin install devkit@devkit
```

No Claude Code 2.1.275 ou mais novo, dá para fazer em um passo:

```
/plugin install devkit --marketplace jg-abreu/devkit
```

O devkit usa a pasta `~/Documents/Carreira` (no Windows em português, `Documentos\Carreira`) ou a pasta em que você abrir o Claude Code, se ela já tiver um `perfil.md`.

### Para agir na sua conta

LinkedIn, sites de vaga, e-mail e GitHub pelo navegador precisam da extensão Claude in Chrome (na Chrome Web Store), que pede um plano pago. O GitHub também funciona pelo `gh` no Claude Code. Sem nada disso, o devkit entrega o texto pronto para você colar.

### Vindo do Mentor de Carreira?

O devkit substitui o plugin `mentor` (versão 4). Desinstale o `mentor` e instale o `devkit`. A pasta `Documentos\Carreira` continua a mesma: o currículo, as candidaturas e o histórico são aproveitados, e o `/devkit:briefing` passa o seu perfil para o formato novo, perguntando só o que falta. Os comandos de mentoria (`passos`, `estudar`, `entrevista` e `proposta`) saíram; a versão 4 continua no histórico do repositório, na tag `v4.0.0`.

### Atualizar

O plugin se atualiza pelo marketplace. O que mudou em cada versão está no [CHANGELOG.md](CHANGELOG.md) e nas [releases](https://github.com/jg-abreu/devkit/releases).

## Como foi feito

Cada comando é uma skill, um arquivo de instruções em Markdown que o Claude lê quando você chama o comando:

```
.claude-plugin/        ← o manifesto do plugin e o do marketplace
skills/
  <comando>/SKILL.md   ← cada comando é uma skill
  referencias/         ← escondida do menu: escrita.md e palavras-chave/
scripts/empacotar.ps1  ← gera dist/devkit.zip para testar no app
```

### Onde ficam seus dados

Numa pasta só sua, um arquivo por assunto. Cada comando lê só o que precisa e acrescenta uma linha ao histórico.

```
Documentos\Carreira\
├── perfil.md               ← quem você é e o que busca
├── historico.md            ← uma linha por conversa
├── curriculos/             ← o original, a base otimizada, o PDF e as versões por vaga
├── linkedin.md             ← os textos aprovados do LinkedIn
├── github.md               ← o que foi revisado e os PRs abertos
├── posts.md                ← as ideias sugeridas e os posts revisados
├── candidaturas.md         ← as vagas e a próxima ação de cada uma
├── dados-candidatura.md    ← pretensão, disponibilidade e respostas-base
├── contatos.md             ← com quem você falou e quando
└── avisos.md               ← novidades do e-mail, se você ligar a verificação diária
```

O devkit nunca grava esses arquivos dentro de um projeto de código. Seu currículo original nunca é alterado: as versões novas ficam ao lado, e as antigas vão para `curriculos/versoes-anteriores/`.

### Créditos

- O `/devkit:curriculo` segue o método do [resume-optimizer-star-ats](https://github.com/guithepc/resume-optimizer-star-ats), de guithepc.
- Os textos seguem as regras do [humanizer](https://github.com/blader/humanizer), de blader (MIT), para não parecerem escritos por IA.
- As listas de palavras-chave usam o [roadmap.sh](https://roadmap.sh) e o [techguide.sh](https://techguide.sh) (Alura), adaptados ao mercado brasileiro.

## O que quebrou e o que aprendi

| Problema | Causa | Correção | Lição |
| --- | --- | --- | --- |
| No app do Claude, o plugin não recomendava agendar as tarefas | A ferramenta de tarefas agendadas só é carregada sob demanda, e ele desistia sem procurar | Ele procura a ferramenta antes de decidir | Uma ferramenta que não aparece na lista pode só não ter sido carregada |
| Nas conversas e Projetos do app, ele não oferecia as tarefas agendadas | Procurava a ferramenta pelo nome que ela tem na aba Code (`create_scheduled_task`) | Aceita também os gatilhos agendados (`create_trigger`) e decide pelo que a ferramenta faz, não pelo nome | O mesmo recurso tem nomes diferentes em cada lugar do app |
| A verificação diária do e-mail não tinha como saber em que pasta trabalhar | A tarefa agendada não tem um campo de pasta de trabalho | A instrução da tarefa leva o caminho completo da pasta de carreira | Uma tarefa agendada começa do zero: tudo o que ela precisa vai escrito na instrução |

## Testes

```
claude plugin validate .
```

Esse comando confere o formato do plugin. O comportamento de cada comando foi testado com pessoas simuladas, e as ações na conta foram testadas de verdade: aplicar um campo no LinkedIn, abrir um pull request de README num repositório, enviar uma mensagem pelo Gmail, e buscar, filtrar e abrir vagas em sites reais. Preencher um formulário de candidatura real, com anexo e respostas abertas, ainda não foi testado. O roteiro para testar com pessoas reais está em [docs/roteiro-teste-real.md](docs/roteiro-teste-real.md).

## Projetos relacionados

- **[Método dos Poliglotas](https://github.com/jg-abreu/professor-ingles):** plugin de inglês com exposição, roleplay e shadowing, útil para entrevista em inglês.

## Contribuindo

Issues (erros, informação desatualizada, ideias) são sempre bem-vindas. Pull requests são aceitos para correções de informação e listas de palavras-chave de novas áreas; mudanças nos comandos começam por uma issue. Os detalhes estão em [CONTRIBUTING.md](CONTRIBUTING.md).

## Aviso

O devkit dá orientação geral de carreira e não garante vagas. Leis, plataformas e sites mudam: confirme detalhes importantes nas fontes oficiais.

## Licença

[MIT](LICENSE)

---
[João Abreu](https://joaoabreu.dev) · Back-end · Java · Spring Boot
