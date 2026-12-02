---
name: vagas
description: Atalho do Mentor de Carreira (plugin mentor) — busca vagas, analisa uma vaga colada, registra candidaturas e cuida das empresas-alvo, conforme o que vier junto. Use quando o usuário digitar /mentor:vagas.
disable-model-invocation: true
---

# /mentor:vagas

Este é um atalho da skill **mentor-carreira-dev**.

1. Leia o arquivo `${CLAUDE_PLUGIN_ROOT}/skills/mentor-carreira-dev/SKILL.md` (se esse caminho não funcionar, use `../mentor-carreira-dev/SKILL.md`, na pasta vizinha a esta, ou procure a skill `mentor-carreira-dev` entre as skills instaladas) e siga as instruções dele, incluindo ler o plano da pessoa e respeitar o nível de cobrança gravado lá. Os arquivos citados nele (`references/`) ficam na pasta dessa skill.
2. Se esta for a primeira mensagem da conversa, comece a sua resposta com a linha `**Vagas - (DD/MM/AAAA)**`, com a data de hoje (veja "Nome da conversa" na skill principal); se a conversa já tinha começado antes, não repita essa linha. Depois, em vez de começar pelo fluxo padrão, vá direto para a ação que o texto enviado junto pede:
   - **Nada junto:** busque vagas seguindo `references/busca-e-candidatura.md` — buscar, descartar as incompatíveis, ordenar por compatibilidade, mostrar até 10 com os links e esperar a pessoa dizer quais aprova. Só depois, uma vaga por vez, ajude a preencher a candidatura, mostre o resumo e envie apenas com um "sim" explícito para aquela vaga. No fim, lembre em uma linha as candidaturas abertas há mais tempo sem resposta.
   - **Link ou texto de uma vaga:** analise a vaga (seção "Análise de vaga").
   - **Uma candidatura nova ou uma mudança de status** ("me candidatei na X", "a Y me chamou para o teste"): registre ou atualize na tabela de candidaturas do plano, atualize o painel e diga em que etapa a pessoa mais está travando, se já houver dados suficientes.
   - **"empresas"** (ou pedido parecido): monte ou revise a lista de empresas-alvo (seção "Painel, candidaturas, empresas-alvo e histórias"), considerando objetivo, área, local e modalidade.
   - Se não der para saber qual das quatro a pessoa quer, pergunte em uma linha.
3. Se esta ação precisar do plano e ele ainda não existir, explique isso em uma linha e ofereça fazer o diagnóstico primeiro.
4. Ao terminar, registre esta conversa com uma linha no histórico do plano (`plano-de-carreira.md`), como manda a skill principal ("Toda conversa gera uma linha no histórico"), mesmo que nada mais mude. Se a agenda estiver no modo automático (seção "Agenda"), sincronize a agenda seguindo `references/agenda.md`.

Se a skill `mentor-carreira-dev` não for encontrada, avise a pessoa que o plugin `mentor` parece incompleto e que vale reinstalar.

Texto enviado junto com o atalho (pode estar vazio): $ARGUMENTS
