---
name: curriculo-avaliar
description: Atalho do Mentor de Carreira (plugin mentor) — avalia o currículo (nota, leitura por ATS, padrão XYZ) e salva a lista de pendências, sem mexer no arquivo. Use quando o usuário digitar /mentor:curriculo-avaliar.
disable-model-invocation: true
---

# /mentor:curriculo-avaliar

Este é um atalho da skill **mentor-carreira-dev**.

1. Leia o arquivo `${CLAUDE_PLUGIN_ROOT}/skills/mentor-carreira-dev/SKILL.md` (se esse caminho não funcionar, use `../mentor-carreira-dev/SKILL.md`, na pasta vizinha a esta, ou procure a skill `mentor-carreira-dev` entre as skills instaladas) e siga as instruções dele, incluindo ler o plano da pessoa e respeitar o nível de cobrança gravado lá. Os arquivos citados nele (`references/`) ficam na pasta dessa skill.
2. Se esta for a primeira mensagem da conversa, comece a sua resposta com a linha `**Currículo - (DD/MM/AAAA)**`, com a data de hoje (veja "Nome da conversa" na skill principal); se a conversa já tinha começado antes, não repita essa linha. Depois, em vez de começar pelo fluxo padrão, vá direto para esta ação: avalie o currículo seguindo "Avaliar o currículo" em `references/vitrine.md`. Use o arquivo enviado junto; se não houver, o de `curriculos/atual/` indicado no campo "Currículo base" do plano; se não houver nenhum, peça o arquivo ou o texto. Se houver uma versão por idioma, avalie a principal e confira a coerência da outra. Não altere o currículo: no fim, diga que `/mentor:curriculo-corrigir` aplica as correções.
3. Se esta ação precisar do plano e ele ainda não existir, explique isso em uma linha e ofereça fazer o diagnóstico primeiro.
4. Ao terminar, registre esta conversa com uma linha no histórico do plano (`plano-de-carreira.md`), como manda a skill principal ("Toda conversa gera uma linha no histórico"), mesmo que nada mais mude.

Se a skill `mentor-carreira-dev` não for encontrada, avise a pessoa que o plugin `mentor` parece incompleto e que vale reinstalar.

Texto enviado junto com o atalho (pode estar vazio): $ARGUMENTS
