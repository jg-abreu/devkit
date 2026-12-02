---
name: preparar
description: Atalho do Mentor de Carreira (plugin mentor) — monta um roteiro de preparação para a entrevista numa empresa específica e oferece treinar por voz. Use quando o usuário digitar /mentor:preparar.
disable-model-invocation: true
---

# /mentor:preparar

Este é um atalho da skill **mentor-carreira-dev**.

1. Leia o arquivo `${CLAUDE_PLUGIN_ROOT}/skills/mentor-carreira-dev/SKILL.md` (se esse caminho não funcionar, use `../mentor-carreira-dev/SKILL.md`, na pasta vizinha a esta, ou procure a skill `mentor-carreira-dev` entre as skills instaladas) e siga as instruções dele, incluindo ler o plano da pessoa e respeitar o nível de cobrança gravado lá. Os arquivos citados nele (`references/`) ficam na pasta dessa skill.
2. Se esta for a primeira mensagem da conversa, comece a sua resposta com a linha `**Preparação - <empresa> - (DD/MM/AAAA)**`, com a data de hoje (veja "Nome da conversa" na skill principal); se a conversa já tinha começado antes, não repita essa linha. Depois, em vez de começar pelo fluxo padrão, vá direto para esta ação: Monte o roteiro de preparação para a empresa (references/processo-seletivo.md, seção "Preparação para uma empresa específica") e salve em `preparacao/<empresa>.md`, na pasta da mentoria. Se a pessoa não disse a empresa e a vaga junto com o atalho, pergunte. No fim, ofereça treinar agora por voz: se ela aceitar, escreva o roteiro da simulação com as perguntas prováveis dessa empresa, como em "Na mesma conversa" de `references/voz.md`, e diga para ligar o modo de voz e, no fim, digitar `/mentor:salvar`.
3. Se esta ação precisar do plano e ele ainda não existir, explique isso em uma linha e ofereça fazer o diagnóstico primeiro.
4. Ao terminar, registre esta conversa com uma linha no histórico do plano (`plano-de-carreira.md`), como manda a skill principal ("Toda conversa gera uma linha no histórico"), mesmo que nada mais mude. Se a agenda estiver no modo automático (seção "Agenda"), sincronize a agenda seguindo `references/agenda.md`.

Se a skill `mentor-carreira-dev` não for encontrada, avise a pessoa que o plugin `mentor` parece incompleto e que vale reinstalar.

Texto enviado junto com o atalho (pode estar vazio): $ARGUMENTS
