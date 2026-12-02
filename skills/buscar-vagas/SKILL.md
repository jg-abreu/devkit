---
name: buscar-vagas
description: Atalho do Mentor de Carreira (plugin mentor) — busca vagas abertas, ordena as mais compatíveis com o perfil, entrega os links e ajuda a preencher as candidaturas que a pessoa aprovar. Use quando o usuário digitar /mentor:buscar-vagas.
disable-model-invocation: true
---

# /mentor:buscar-vagas

Este é um atalho da skill **mentor-carreira-dev**.

1. Leia o arquivo `${CLAUDE_PLUGIN_ROOT}/skills/mentor-carreira-dev/SKILL.md` (se esse caminho não funcionar, use `../mentor-carreira-dev/SKILL.md`, na pasta vizinha a esta, ou procure a skill `mentor-carreira-dev` entre as skills instaladas) e siga as instruções dele, incluindo ler o plano da pessoa e respeitar o nível de cobrança gravado lá. Os arquivos citados nele (`references/`) ficam na pasta dessa skill.
2. Se esta for a primeira mensagem da conversa, comece a sua resposta com a linha `**Vagas - (DD/MM/AAAA)**`, com a data de hoje (veja "Nome da conversa" na skill principal); se a conversa já tinha começado antes, não repita essa linha. Depois, em vez de começar pelo fluxo padrão, vá direto para esta ação: siga o fluxo de `references/busca-e-candidatura.md` — buscar vagas, descartar as incompatíveis, ordenar as restantes por compatibilidade, mostrar até 10 com os links e esperar a pessoa dizer quais aprova. Só depois disso, uma vaga por vez, ajude a preencher a candidatura, mostre o resumo e envie apenas com um "sim" explícito para aquela vaga.
3. Se esta ação precisar do plano e ele ainda não existir, explique isso em uma linha e ofereça fazer o diagnóstico primeiro.
4. Ao terminar, registre esta conversa com uma linha no histórico do plano (`plano-de-carreira.md`), como manda a skill principal ("Toda conversa gera uma linha no histórico"), mesmo que nada mais mude. Se a agenda estiver no modo automático (seção "Agenda"), sincronize a agenda seguindo `references/agenda.md`.

Se a skill `mentor-carreira-dev` não for encontrada, avise a pessoa que o plugin `mentor` parece incompleto e que vale reinstalar.

Texto enviado junto com o atalho (pode estar vazio; pode trazer um recorte, como "só remoto" ou "só Java"): $ARGUMENTS
