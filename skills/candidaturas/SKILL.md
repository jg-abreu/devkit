---
name: candidaturas
description: Atalho do Mentor de Carreira para Devs Iniciantes (plugin mentor) — registra ou atualiza candidaturas no plano. Use quando o usuário digitar /mentor:candidaturas.
disable-model-invocation: true
---

# /mentor:candidaturas

Este é um atalho da skill **mentor-carreira-dev**.

1. Leia o arquivo `${CLAUDE_PLUGIN_ROOT}/skills/mentor-carreira-dev/SKILL.md` (se esse caminho não funcionar, use `../mentor-carreira-dev/SKILL.md`, na pasta vizinha a esta, ou procure a skill `mentor-carreira-dev` entre as skills instaladas) e siga as instruções dele, incluindo ler o plano da pessoa e respeitar o nível de cobrança gravado lá. Os arquivos citados nele (`references/`) ficam na pasta dessa skill.
2. Em vez de começar pelo fluxo padrão, vá direto para esta ação: Registre novas candidaturas ou atualize o status das existentes na tabela de candidaturas do plano e atualize o painel. Em seguida, diga em que etapa a pessoa mais está travando, se já houver dados suficientes.
3. Se esta ação precisar do plano e ele ainda não existir, explique isso em uma linha e ofereça fazer o diagnóstico primeiro.

Se a skill `mentor-carreira-dev` não for encontrada, avise a pessoa que o plugin `mentor` parece incompleto e que vale reinstalar.

Texto enviado junto com o atalho (pode estar vazio): $ARGUMENTS
