---
name: salvar
description: Atalho do Mentor de Carreira (plugin mentor) — salva no plano a simulação de entrevista desta conversa (por texto ou voz), ou uma simulação a partir de um relatório colado. Use quando o usuário digitar /mentor:salvar.
disable-model-invocation: true
---

# /mentor:salvar

Este é um atalho da skill **mentor-carreira-dev**.

1. Leia o arquivo `${CLAUDE_PLUGIN_ROOT}/skills/mentor-carreira-dev/SKILL.md` (se esse caminho não funcionar, use `../mentor-carreira-dev/SKILL.md`, na pasta vizinha a esta, ou procure a skill `mentor-carreira-dev` entre as skills instaladas) e siga as instruções dele, incluindo ler o plano da pessoa e respeitar o nível de cobrança gravado lá. Os arquivos citados nele (`references/`) ficam na pasta dessa skill.
2. Em vez de começar pelo fluxo padrão, vá direto para esta ação: Salve a simulação seguindo "`/mentor:salvar`" em `references/voz.md`. Se nada foi colado junto, a simulação está nesta conversa: leia a conversa desde o roteiro preparado. Se a pessoa colou um relatório, use o relatório. Não refaça a entrevista. Se não houver simulação nem relatório, diga isso em uma linha.
3. Se esta ação precisar do plano e ele ainda não existir, explique isso em uma linha e ofereça fazer o diagnóstico primeiro.
4. Ao terminar, confira se a conversa ficou registrada com uma linha no histórico do plano (`plano-de-carreira.md`), como manda a skill principal ("Toda conversa gera uma linha no histórico"), mesmo que nada mais mude. Se a agenda estiver no modo automático (seção "Agenda"), sincronize a agenda seguindo `references/agenda.md`.

Se a skill `mentor-carreira-dev` não for encontrada, avise a pessoa que o plugin `mentor` parece incompleto e que vale reinstalar.

Texto enviado junto com o atalho (pode estar vazio): $ARGUMENTS
