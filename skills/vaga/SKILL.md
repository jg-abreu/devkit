---
name: vaga
description: Atalho do Mentor de Carreira para Devs Iniciantes (plugin mentor) — analisa uma vaga e diz se vale se candidatar. Use quando o usuário digitar /mentor:vaga.
disable-model-invocation: true
---

# /mentor:vaga

Este é um atalho da skill **mentor-carreira-dev**.

1. Leia o arquivo `${CLAUDE_PLUGIN_ROOT}/skills/mentor-carreira-dev/SKILL.md` (se esse caminho não funcionar, use `../mentor-carreira-dev/SKILL.md`, na pasta vizinha a esta, ou procure a skill `mentor-carreira-dev` entre as skills instaladas) e siga as instruções dele, incluindo ler o plano da pessoa e respeitar o nível de cobrança gravado lá. Os arquivos citados nele (`references/`) ficam na pasta dessa skill.
2. Em vez de começar pelo fluxo padrão, vá direto para esta ação: Analise a vaga (seção "Análise de vaga"). Se a pessoa não enviou o texto ou o link da vaga junto com o atalho, peça.
3. Se esta ação precisar do plano e ele ainda não existir, explique isso em uma linha e ofereça fazer o diagnóstico primeiro.

Se a skill `mentor-carreira-dev` não for encontrada, avise a pessoa que o plugin `mentor` parece incompleto e que vale reinstalar.

Texto enviado junto com o atalho (pode estar vazio): $ARGUMENTS
