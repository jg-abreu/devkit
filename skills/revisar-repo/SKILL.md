---
name: revisar-repo
description: Atalho do Mentor de Carreira (plugin mentor) — revisa cada repositório do GitHub (README, código, testes, segurança e histórico) e dá uma nota por repositório, com as correções em ordem de impacto. Use quando o usuário digitar /mentor:revisar-repo.
disable-model-invocation: true
---

# /mentor:revisar-repo

Este é um atalho da skill **mentor-carreira-dev**.

1. Leia o arquivo `${CLAUDE_PLUGIN_ROOT}/skills/mentor-carreira-dev/SKILL.md` (se esse caminho não funcionar, use `../mentor-carreira-dev/SKILL.md`, na pasta vizinha a esta, ou procure a skill `mentor-carreira-dev` entre as skills instaladas) e siga as instruções dele, incluindo ler o plano da pessoa e respeitar o nível de cobrança gravado lá. Os arquivos citados nele (`references/`) ficam na pasta dessa skill.
2. Se esta for a primeira mensagem da conversa, comece a sua resposta com a linha `**Repositórios - (DD/MM/AAAA)**`, com a data de hoje (veja "Nome da conversa" na skill principal); se a conversa já tinha começado antes, não repita essa linha. Depois, em vez de começar pelo fluxo padrão, vá direto para esta ação: siga o fluxo de `references/revisao-repositorios.md`. Se a pessoa indicou um repositório, revise só ele; se não, faça a triagem dos repositórios públicos e revise primeiro os principais (no máximo 4 por vez). Qualquer alteração nos repositórios só com um "sim" explícito da pessoa.
3. Se esta ação precisar do plano e ele ainda não existir, explique isso em uma linha e ofereça fazer o diagnóstico primeiro.
4. Ao terminar, registre esta conversa com uma linha no histórico do plano (`plano-de-carreira.md`), como manda a skill principal ("Toda conversa gera uma linha no histórico"), mesmo que nada mais mude. Se a agenda estiver no modo automático (seção "Agenda"), sincronize a agenda seguindo `references/agenda.md`.

Se a skill `mentor-carreira-dev` não for encontrada, avise a pessoa que o plugin `mentor` parece incompleto e que vale reinstalar.

Texto enviado junto com o atalho (pode estar vazio; pode trazer o nome ou o link de um repositório): $ARGUMENTS
