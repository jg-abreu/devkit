---
name: ajuda
description: Ajuda do Mentor de Carreira (plugin mentor) — mostra os comandos do mentor com uma linha cada, sugere o que faz sentido agora pelos arquivos da pessoa e aponta o comando certo para uma necessidade ou dúvida sobre o plugin. Use quando o usuário digitar /mentor:ajuda ou perguntar o que o mentor faz ou quais são os comandos.
---

# /mentor:ajuda

Este comando mostra o que o mentor faz e por onde começar. Ele só lê: não grava nada (se ela aceitar começar outro comando, valem as regras daquele comando, inclusive o que ele grava).

Fale no idioma da pessoa (normalmente português do Brasil). Use o tom do campo "Tom" do `perfil.md`; se não houver, direto e acolhedor.

## 1. Antes de começar

**A pasta da mentoria**, nesta ordem: a pasta aberta nesta conversa, se tiver `perfil.md` ou `historico.md`; senão `~/Documents/Carreira` (no Windows em português, `Documentos\Carreira`); senão os arquivos da mentoria enviados ao Projeto desta conversa. Se existir, leia o `perfil.md` e o `candidaturas.md`, se houver. Sem pasta (ou sem acesso a arquivos), o comando funciona do mesmo jeito.

## 2. Com texto junto

Vale também para o que ela perguntar depois da lista.

- **Uma necessidade** ("quero arrumar meu LinkedIn", "tenho entrevista sexta"): diga em uma linha qual comando resolve e por quê, e ofereça começar agora, sem ela precisar digitar de novo. Se ela disser "sim", leia a skill daquele comando no plugin `mentor` (arquivo `${CLAUDE_PLUGIN_ROOT}/skills/<comando>/SKILL.md`; se esse caminho não funcionar, `../<comando>/SKILL.md`, na pasta vizinha a esta) e siga-a desde o começo, usando o que ela já escreveu como o texto enviado junto com o comando. Se dois comandos servirem, diga qual você usaria primeiro. Sem perfil, não mande primeiro para o briefing: as ferramentas resolvem sem perfil e oferecem o briefing no fim.
- **Uma dúvida sobre o plugin** (onde ficam os dados, o que o mentor envia sozinho, como funciona a pasta): responda curto, com o que está na seção 4.
- **Algo fora do mentor:** responda normalmente, se puder ajudar.

Nesses casos, não mostre a lista inteira.

## 3. Sozinho: a lista

Mostre os comandos em dois grupos, uma linha cada:

**O guia** (conhece você e acompanha a semana):
- `/mentor:briefing` — monta o seu perfil e diz em que fase você está. Comece por aqui.
- `/mentor:passos` — confere a semana que passou e monta os passos desta, dentro das horas que você tem.

**A caixa de ferramentas** (resolvem na hora, com ou sem perfil):
- `/mentor:curriculo` — cria, avalia e otimiza o currículo, ou adapta para uma vaga.
- `/mentor:vitrine` — revisa e escreve o GitHub e o LinkedIn.
- `/mentor:estudar` — modo estudo: o mentor guia com perguntas, sem dar a resposta pronta.
- `/mentor:candidatar` — busca vagas, se candidata com o seu "sim" e acompanha cada processo.
- `/mentor:mensagem` — escreve mensagens para recrutadores e contatos: indicação, follow-up, agradecimento.
- `/mentor:entrevista` — simula a entrevista (RH, técnica e lógica) e prepara para uma marcada.
- `/mentor:proposta` — avalia uma proposta pela Lei do Estágio, compara e ajuda a negociar.

Depois da lista, uma linha: dá para escrever junto com o comando o que você quer (`/mentor:curriculo adapta para esta vaga`).

**A sugestão.** Feche com uma linha só: o comando que faz sentido agora e o motivo, em poucas palavras. Escolha o primeiro desta ordem que se aplica:

1. **Sem `perfil.md`** (ou sem pasta): `/mentor:briefing`.
2. **Proposta em aberto** (status "proposta" no `candidaturas.md`): `/mentor:proposta` ("a proposta da Loja vence dia 8").
3. **Entrevista marcada** (status "entrevista" com uma data de hoje em diante na próxima ação): `/mentor:entrevista`.
4. **Mensagem na hora:** vaga "enviada" há mais de 7 dias úteis, com um contato e sem "follow-up em" na próxima ação; ou vaga em "entrevista" com a data da entrevista de ontem: `/mentor:mensagem`.
5. **Senão:** `/mentor:passos`, para ver ou conferir os passos da semana.

## 4. Como o mentor funciona (para as dúvidas)

- **Os dados ficam numa pasta só sua**, `Documentos\Carreira`, um arquivo por assunto: `perfil.md`, `historico.md`, `passos.md`, `candidaturas.md`, `entrevistas.md` e `curriculos/`. Nada vai para um projeto de código. Sem a pasta, o mentor ajuda do mesmo jeito, só não lembra na próxima conversa.
- **No app do Claude**, a pasta fica ligada a um projeto do Cowork (Claude Desktop, planos pagos, com o app aberto); no Claude Code, ela é aberta direto. Sem isso, os arquivos vão para um Projeto do app: o mentor lê de lá e, no fim, entrega o que mudou para você trocar. O `/mentor:briefing` cria a pasta depois do seu "sim" ou explica como montar.
- **Na sua conta** (LinkedIn, e-mail, sites de vaga, GitHub), o mentor só age pelo Claude in Chrome (sem ele, entrega o texto para você colar) e só com o seu "sim" para cada envio. Ele não digita senha, documentos (CPF, RG) nem dados bancários, não responde testes e não resolve captcha.
- **O público** é quem busca o primeiro estágio em tecnologia no Brasil. Estágio exige matrícula; quem não tem é orientado, nunca barrado.
