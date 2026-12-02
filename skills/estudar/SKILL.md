---
name: estudar
description: Atalho do Mentor de Carreira (plugin mentor) — liga o modo estudo, em que o mentor guia com perguntas em vez de dar a resposta pronta, nesta conversa ou gravado no CLAUDE.md de um repositório de estudo. Use quando o usuário digitar /mentor:estudar.
disable-model-invocation: true
---

# /mentor:estudar

Este é um atalho da skill **mentor-carreira-dev**.

1. Leia o arquivo `${CLAUDE_PLUGIN_ROOT}/skills/mentor-carreira-dev/SKILL.md` (se esse caminho não funcionar, use `../mentor-carreira-dev/SKILL.md`, na pasta vizinha a esta, ou procure a skill `mentor-carreira-dev` entre as skills instaladas) e siga as instruções dele, incluindo ler o plano da pessoa e respeitar o nível de cobrança gravado lá. Os arquivos citados nele (`references/`) ficam na pasta dessa skill.
2. Se esta for a primeira mensagem da conversa, comece a sua resposta com a linha `**Estudo - (DD/MM/AAAA)**`, com a data de hoje (veja "Nome da conversa" na skill principal); se a conversa já tinha começado antes, não repita essa linha. Depois, em vez de começar pelo fluxo padrão, vá direto para esta ação: siga `references/estudo.md`. Monte a frase do ponto fraco e da fuga a partir do plano, confirme com a pessoa e então comece a sessão de estudo nesta conversa ou ofereça gravar as regras no `CLAUDE.md` do repositório de estudo aberto.
3. Se esta ação precisar do plano e ele ainda não existir, explique isso em uma linha e ofereça fazer o diagnóstico primeiro. Sem plano, a sessão de estudo ainda funciona: pergunte o assunto e o ponto fraco em uma mensagem.
4. Ao terminar, registre esta conversa com uma linha no histórico do plano (`plano-de-carreira.md`), no formato de "Fim da sessão" em `references/estudo.md`. Se a agenda estiver no modo automático (seção "Agenda"), sincronize a agenda seguindo `references/agenda.md`.

Se a skill `mentor-carreira-dev` não for encontrada, avise a pessoa que o plugin `mentor` parece incompleto e que vale reinstalar.

Texto enviado junto com o atalho (pode estar vazio; pode trazer o assunto, como "algoritmos" ou "JPA"): $ARGUMENTS
