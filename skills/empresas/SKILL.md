---
name: empresas
description: Atalho do Mentor de Carreira para Devs Iniciantes (plugin mentor) — monta ou revisa a lista de empresas-alvo. Use quando o usuário digitar /mentor:empresas.
disable-model-invocation: true
---

# /mentor:empresas

Este é um atalho da skill **mentor-carreira-dev**.

1. Leia o arquivo `${CLAUDE_PLUGIN_ROOT}/skills/mentor-carreira-dev/SKILL.md` (se esse caminho não funcionar, use `../mentor-carreira-dev/SKILL.md`, na pasta vizinha a esta, ou procure a skill `mentor-carreira-dev` entre as skills instaladas) e siga as instruções dele, incluindo ler o plano da pessoa e respeitar o nível de cobrança gravado lá. Os arquivos citados nele (`references/`) ficam na pasta dessa skill.
2. Em vez de começar pelo fluxo padrão, vá direto para esta ação: Monte ou revise a lista de empresas-alvo (seção "Painel, candidaturas, empresas-alvo e histórias"), considerando o objetivo, a área, o local e a modalidade da pessoa.
3. Se esta ação precisar do plano e ele ainda não existir, explique isso em uma linha e ofereça fazer o diagnóstico primeiro.

Se a skill `mentor-carreira-dev` não for encontrada, avise a pessoa que o plugin `mentor` parece incompleto e que vale reinstalar.

Texto enviado junto com o atalho (pode estar vazio): $ARGUMENTS
