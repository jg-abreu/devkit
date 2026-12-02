---
name: mensagem
description: Atalho do Mentor de Carreira para Devs Iniciantes (plugin mentor) — escreve uma mensagem para indicação, recrutador, follow-up ou resposta a recusa. Use quando o usuário digitar /mentor:mensagem.
disable-model-invocation: true
---

# /mentor:mensagem

Este é um atalho da skill **mentor-carreira-dev**.

1. Leia o arquivo `${CLAUDE_PLUGIN_ROOT}/skills/mentor-carreira-dev/SKILL.md` (se esse caminho não funcionar, use `../mentor-carreira-dev/SKILL.md`, na pasta vizinha a esta, ou procure a skill `mentor-carreira-dev` entre as skills instaladas) e siga as instruções dele, incluindo ler o plano da pessoa e respeitar o nível de cobrança gravado lá. Os arquivos citados nele (`references/`) ficam na pasta dessa skill.
2. Em vez de começar pelo fluxo padrão, vá direto para esta ação: Escreva a mensagem que a pessoa precisa usando references/mensagens.md, personalizada com os dados dela. Se ela não disse qual mensagem e para quem, pergunte. Entregue o texto pronto para ela revisar e enviar; não envie nada por ela.
3. Se esta ação precisar do plano e ele ainda não existir, explique isso em uma linha e ofereça fazer o diagnóstico primeiro.

Se a skill `mentor-carreira-dev` não for encontrada, avise a pessoa que o plugin `mentor` parece incompleto e que vale reinstalar.

Texto enviado junto com o atalho (pode estar vazio): $ARGUMENTS
