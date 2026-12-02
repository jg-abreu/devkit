---
name: curriculo-corrigir
description: Atalho do Mentor de Carreira (plugin mentor) — corrige o currículo com base na última avaliação e gera a nova versão, guardando a anterior. Use quando o usuário digitar /mentor:curriculo-corrigir.
disable-model-invocation: true
---

# /mentor:curriculo-corrigir

Este é um atalho da skill **mentor-carreira-dev**.

1. Leia o arquivo `${CLAUDE_PLUGIN_ROOT}/skills/mentor-carreira-dev/SKILL.md` (se esse caminho não funcionar, use `../mentor-carreira-dev/SKILL.md`, na pasta vizinha a esta, ou procure a skill `mentor-carreira-dev` entre as skills instaladas) e siga as instruções dele, incluindo ler o plano da pessoa e respeitar o nível de cobrança gravado lá. Os arquivos citados nele (`references/`) ficam na pasta dessa skill.
2. Se esta for a primeira mensagem da conversa, comece a sua resposta com a linha `**Currículo - (DD/MM/AAAA)**`, com a data de hoje (veja "Nome da conversa" na skill principal); se a conversa já tinha começado antes, não repita essa linha. Depois, em vez de começar pelo fluxo padrão, vá direto para esta ação: corrija o currículo seguindo "Corrigir o currículo" em `references/vitrine.md`, a partir de `curriculos/avaliacao.md`. O texto enviado junto pode trazer os dados que as pendências pedem (links, números, datas): use-os. Se ele trouxer uma vaga, quem adapta o currículo para uma vaga é o `/mentor:curriculo-adaptar`: diga isso em uma linha e siga como ele.
3. Se esta ação precisar do plano e ele ainda não existir, explique isso em uma linha e ofereça fazer o diagnóstico primeiro.
4. Ao terminar, registre esta conversa com uma linha no histórico do plano (`plano-de-carreira.md`), como manda a skill principal ("Toda conversa gera uma linha no histórico"), mesmo que nada mais mude.

Se a skill `mentor-carreira-dev` não for encontrada, avise a pessoa que o plugin `mentor` parece incompleto e que vale reinstalar.

Texto enviado junto com o atalho (pode estar vazio): $ARGUMENTS
