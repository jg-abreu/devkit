---
name: entrevista
description: Atalho do Mentor de Carreira (plugin mentor) — simula uma entrevista por texto ou por voz; com o nome de uma empresa, monta antes a preparação para ela; com a palavra historias, trabalha o banco de histórias STAR. Use quando o usuário digitar /mentor:entrevista.
disable-model-invocation: true
---

# /mentor:entrevista

Este é um atalho da skill **mentor-carreira-dev**.

1. Leia o arquivo `${CLAUDE_PLUGIN_ROOT}/skills/mentor-carreira-dev/SKILL.md` (se esse caminho não funcionar, use `../mentor-carreira-dev/SKILL.md`, na pasta vizinha a esta, ou procure a skill `mentor-carreira-dev` entre as skills instaladas) e siga as instruções dele, incluindo ler o plano da pessoa e respeitar o nível de cobrança gravado lá. Os arquivos citados nele (`references/`) ficam na pasta dessa skill.
2. Se esta for a primeira mensagem da conversa, comece a sua resposta com a linha do nome da conversa, com a data de hoje (veja "Nome da conversa" na skill principal): `**Preparação - <empresa> - (DD/MM/AAAA)**` quando for preparar para uma empresa, `**Histórias - (DD/MM/AAAA)**` quando for trabalhar as histórias, e `**Entrevista - (DD/MM/AAAA)**` nos outros casos; se a conversa já tinha começado antes, não repita essa linha. Depois, em vez de começar pelo fluxo padrão, vá direto para a ação que o texto enviado junto pede:
   - **Nada junto, ou o tipo de entrevista** ("técnica", "comportamental"): prepare a simulação seguindo "Na mesma conversa" em `references/voz.md`: leia o plano, escreva por texto um roteiro curto (empresa ou vaga, tipo de entrevista, as perguntas, as histórias do banco a usar) e diga para ligar o modo de voz, avisando que no fim é só sair da voz e digitar `/mentor:salvar`. Se faltar o tipo de entrevista ou a vaga e o plano não deixar claro, pergunte em uma linha antes. Se a pessoa responder por texto em vez de voz, faça a simulação por texto (seção 6 de `references/processo-seletivo.md`): uma pergunta por vez e avaliação no final, registrada no plano.
   - **O nome de uma empresa** (com ou sem a vaga): monte o roteiro de preparação para a empresa (`references/processo-seletivo.md`, seção "Preparação para uma empresa específica") e salve em `preparacao/<empresa>.md`, na pasta da mentoria. Se faltar a vaga e o plano não disser, pergunte em uma linha. No fim, ofereça treinar agora: se a pessoa aceitar, escreva o roteiro da simulação com as perguntas prováveis dessa empresa, como no item acima, e diga para ligar o modo de voz e, no fim, digitar `/mentor:salvar`.
   - **"historias"** (ou pedido parecido): ajude a preparar ou melhorar as histórias do banco de histórias, no formato STAR (`references/processo-seletivo.md`), e grave-as no plano.
   - Se não der para saber qual das três a pessoa quer, pergunte em uma linha.
3. Se esta ação precisar do plano e ele ainda não existir, explique isso em uma linha e ofereça fazer o diagnóstico primeiro.
4. Ao terminar, registre esta conversa com uma linha no histórico do plano (`plano-de-carreira.md`), como manda a skill principal ("Toda conversa gera uma linha no histórico"), mesmo que nada mais mude. Se a agenda estiver no modo automático (seção "Agenda"), sincronize a agenda seguindo `references/agenda.md`.

Se a skill `mentor-carreira-dev` não for encontrada, avise a pessoa que o plugin `mentor` parece incompleto e que vale reinstalar.

Texto enviado junto com o atalho (pode estar vazio): $ARGUMENTS
