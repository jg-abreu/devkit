---
name: ajuda
description: Ajuda do devkit (plugin devkit) — mostra as ferramentas do devkit com uma linha cada, sugere o que faz sentido agora pelos arquivos da pessoa e aponta a ferramenta certa para uma necessidade ou dúvida sobre o plugin. Use quando o usuário digitar /devkit:ajuda ou perguntar o que o devkit faz ou quais são os comandos.
---

# /devkit:ajuda

Este comando mostra o que o devkit faz e por onde começar. Ele só lê: não grava nada (se ela aceitar começar outra ferramenta, valem as regras dela, inclusive o que ela grava).

Fale no idioma da pessoa (normalmente português do Brasil). Use o tom do campo "Tom" do `perfil.md`; se não houver, direto e acolhedor.

## 1. Antes de começar

**A pasta**, nesta ordem: a pasta aberta nesta conversa, se tiver `perfil.md` ou `historico.md`; senão `~/Documents/Carreira` (no Windows em português, `Documentos\Carreira`). Se existir, leia o `perfil.md`, o `candidaturas.md`, o `contatos.md` e o `avisos.md`, os que houver, e veja se existe `curriculos/base.md` (ou `base-en.md`). Sem pasta (ou sem acesso a arquivos), o comando funciona do mesmo jeito.

## 2. Com texto junto

Vale também para o que ela perguntar depois da lista.

- **Uma necessidade** ("quero arrumar meu LinkedIn", "um recrutador me chamou"): diga em uma linha qual ferramenta resolve e por quê, e ofereça começar agora, sem ela precisar digitar de novo. Se ela disser "sim", leia a skill daquela ferramenta (`${CLAUDE_PLUGIN_ROOT}/skills/<comando>/SKILL.md`; se esse caminho não funcionar, `../<comando>/SKILL.md`) e siga-a desde o começo, usando o que ela já escreveu como o texto enviado junto com o comando. Se duas servirem, diga qual você usaria primeiro. Sem perfil, não mande primeiro para o briefing: as ferramentas funcionam sem perfil.
- **Uma dúvida sobre o plugin** (onde ficam os dados, o que o devkit envia sozinho, como ligar a pasta): responda curto, com o que está na seção 4.
- **Fora do que o devkit faz** (vaga ou currículo para fora do Brasil, mentoria, plano de estudos, simulação de entrevista): diga em uma linha que o devkit ainda não faz isso e ofereça ajudar nesta conversa, sem as regras do devkit. Currículo em inglês para vaga no Brasil existe: é do `/devkit:curriculo`. Dúvida entre gestão e carreira técnica (IC): decidir é mentoria, então ofereça conversar sobre isso aqui, sem as regras do devkit, e diga em uma linha que, se ela quiser testar as duas no mercado, o `/devkit:curriculo` monta uma versão para cada trilha e o `/devkit:candidatar` usa a da vaga.

Nesses casos, não mostre a lista inteira.

## 3. Sozinho: a lista

Mostre as ferramentas, uma linha cada:

- `/devkit:briefing` — monta o seu perfil, para as outras ferramentas não perguntarem tudo de novo. Recomendado para começar.
- `/devkit:curriculo` — avalia, otimiza ou cria o currículo, ou adapta para uma vaga.
- `/devkit:linkedin` — revisa e escreve o perfil do LinkedIn e aplica com o seu "sim".
- `/devkit:github` — revisa o perfil e os repositórios do GitHub, escreve README, bio e descrição e aplica com o seu "sim".
- `/devkit:post` — sugere ideias de post tiradas do seu trabalho e revisa o rascunho que você escreveu (o post é seu: ele não escreve nem publica).
- `/devkit:candidatar` — busca vagas, se candidata com o seu "sim" e acompanha cada processo.
- `/devkit:mensagem` — escreve mensagens para recrutadores e contatos (indicação, follow-up, agradecimento, resposta) e envia com o seu "sim".

Depois da lista, uma linha: dá para escrever junto com o comando o que você quer (`/devkit:curriculo adapta para esta vaga`).

**A sugestão.** Feche com uma linha só: a ferramenta que faz sentido agora e o motivo, em poucas palavras. Escolha a primeira desta ordem que se aplica:

1. **Sem `perfil.md`** (ou sem pasta): `/devkit:briefing`.
2. **Avisos do e-mail sem "(visto)"** no `avisos.md`, ou candidatura em teste, entrevista ou proposta com a data da próxima ação antes de hoje: `/devkit:candidatar` ("a Stone marcou entrevista para o dia 12").
3. **Mensagem na hora**, pelas mesmas regras da seção 2 do `/devkit:mensagem`: follow-up (candidatura ou contato sem resposta há mais de 7 dias úteis desde o envio, sem follow-up anotado, com um contato); agradecimento (entrevista de hoje ou do último dia útil); resposta a recusa (recusa nos últimos 7 dias); ou recrutador sem resposta no `contatos.md`: `/devkit:mensagem`.
4. **Sem `curriculos/base.md` nem `base-en.md`:** `/devkit:curriculo`.
5. **Nenhuma:** só "É só escolher."

Só sugira; não comece a ferramenta sem ela pedir.

## 4. Como o devkit funciona (para as dúvidas)

- **Para quem:** devs no Brasil, de qualquer nível (estágio, júnior, pleno, sênior, staff, gestão e quem está mudando de área). Cada ferramenta se ajusta ao nível do perfil.
- **Os dados ficam numa pasta só sua**, `Documentos\Carreira`, um arquivo por assunto: `perfil.md`, `historico.md`, `curriculos/`, `linkedin.md`, `github.md`, `posts.md`, `candidaturas.md`, `dados-candidatura.md`, `contatos.md` e `avisos.md`. Nada vai para um projeto de código. Sem a pasta, as ferramentas ajudam do mesmo jeito, só não lembram na próxima conversa.
- **A pasta no app do Claude:** no Claude Desktop, em Projetos, crie um projeto e adicione a pasta em Context; no Claude Code, ela é aberta direto. O `/devkit:briefing` cria a pasta depois do seu "sim" ou explica como ligar.
- **Na sua conta** (LinkedIn, e-mail, sites de vaga, GitHub), o devkit só age pelo Claude in Chrome, pelo `gh` ou por um conector, e só com o seu "sim" para cada envio, publicação ou mudança. Sem eles, entrega o texto para você colar. WhatsApp: só o texto para colar. A única coisa que roda sozinha é a verificação diária do e-mail, oferecida no fim do seu primeiro `/devkit:candidatar`: uma tarefa agendada que lê o e-mail das candidaturas e atualiza o `candidaturas.md`, o `contatos.md`, o `avisos.md` e o `historico.md`, sem responder nem clicar em nada. O Claude não digita senha, documentos (CPF, RG, CNPJ) nem dados bancários, não responde testes e não resolve captcha.
- **Nada inventado:** currículo, perfil, posts e mensagens usam só o que você contou ou o que está nos seus arquivos e perfis.
