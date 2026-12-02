---
name: entrevista
description: Atalho do Mentor de Carreira (plugin mentor) — simula uma entrevista técnica ou comportamental, por texto ou por voz na mesma conversa. Use quando o usuário digitar /mentor:entrevista.
disable-model-invocation: true
---

# /mentor:entrevista

Este é um atalho da skill **mentor-carreira-dev**.

1. Leia o arquivo `${CLAUDE_PLUGIN_ROOT}/skills/mentor-carreira-dev/SKILL.md` (se esse caminho não funcionar, use `../mentor-carreira-dev/SKILL.md`, na pasta vizinha a esta, ou procure a skill `mentor-carreira-dev` entre as skills instaladas) e siga as instruções dele, incluindo ler o plano da pessoa e respeitar o nível de cobrança gravado lá. Os arquivos citados nele (`references/`) ficam na pasta dessa skill.
2. Se esta for a primeira mensagem da conversa, comece a sua resposta com a linha `**Entrevista - (DD/MM/AAAA)**`, com a data de hoje (veja "Nome da conversa" na skill principal); se a conversa já tinha começado antes, não repita essa linha. Depois, em vez de começar pelo fluxo padrão, vá direto para esta ação: Prepare a simulação de entrevista seguindo "Na mesma conversa" em `references/voz.md`: leia o plano, escreva por texto um roteiro curto (empresa ou vaga, tipo de entrevista, as perguntas, as histórias do banco a usar) e diga para ligar o modo de voz, avisando que no fim é só sair da voz e digitar `/mentor:salvar`. Se faltar o tipo de entrevista ou a vaga e o plano não deixar claro, pergunte em uma linha antes. Se a pessoa responder por texto em vez de voz, faça a simulação por texto (seção 6 de `references/processo-seletivo.md`): uma pergunta por vez e avaliação no final, registrada no plano.
3. Se esta ação precisar do plano e ele ainda não existir, explique isso em uma linha e ofereça fazer o diagnóstico primeiro.
4. Ao terminar, registre esta conversa com uma linha no histórico do plano (`plano-de-carreira.md`), como manda a skill principal ("Toda conversa gera uma linha no histórico"), mesmo que nada mais mude. Se a agenda estiver no modo automático (seção "Agenda"), sincronize a agenda seguindo `references/agenda.md`.

Se a skill `mentor-carreira-dev` não for encontrada, avise a pessoa que o plugin `mentor` parece incompleto e que vale reinstalar.

Texto enviado junto com o atalho (pode estar vazio): $ARGUMENTS
