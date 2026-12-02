---
name: curriculo-adaptar
description: Atalho do Mentor de Carreira (plugin mentor) — adapta o currículo para uma vaga (pelo nome de uma vaga do plano, pelo link ou pelo texto) e salva a versão adaptada sem mexer no currículo base. Use quando o usuário digitar /mentor:curriculo-adaptar.
disable-model-invocation: true
---

# /mentor:curriculo-adaptar

Este é um atalho da skill **mentor-carreira-dev**.

1. Leia o arquivo `${CLAUDE_PLUGIN_ROOT}/skills/mentor-carreira-dev/SKILL.md` (se esse caminho não funcionar, use `../mentor-carreira-dev/SKILL.md`, na pasta vizinha a esta, ou procure a skill `mentor-carreira-dev` entre as skills instaladas) e siga as instruções dele, incluindo ler o plano da pessoa e respeitar o nível de cobrança gravado lá. Os arquivos citados nele (`references/`) ficam na pasta dessa skill.
2. Se esta for a primeira mensagem da conversa, comece a sua resposta com a linha `**Currículo - <empresa> - (DD/MM/AAAA)**`, com a data de hoje (veja "Nome da conversa" na skill principal); se a conversa já tinha começado antes, não repita essa linha. Depois, em vez de começar pelo fluxo padrão, vá direto para esta ação: adapte o currículo base para a vaga seguindo "Currículo adaptado para cada vaga" em `references/vitrine.md`. Descubra a vaga pelo texto enviado junto:
   - **O nome de uma vaga ou empresa** ("Empresa B", "Itaú estágio backend"): procure na tabela de candidaturas e nas empresas-alvo do plano, e em `preparacao/`. Para adaptar, você precisa da descrição da vaga (as palavras-chave vêm dela): se ela não estiver em nenhum desses lugares, peça o link ou o texto da vaga em uma linha.
   - **Um link ou o texto da vaga:** use-o. Se a vaga ainda não está no plano, ofereça registrá-la na tabela de candidaturas quando a pessoa se candidatar.
   - **Nada junto:** pergunte para qual vaga.

   Salve em `curriculos/adaptados/<empresa>-<vaga>.<ext>`, sem mexer no currículo base de `curriculos/atual/`. Se o currículo base tiver pendências de maior impacto em `curriculos/avaliacao.md`, diga em uma linha que `/mentor:curriculo-corrigir` resolve isso para todas as vagas de uma vez.
3. Se esta ação precisar do plano e ele ainda não existir, explique isso em uma linha e ofereça fazer o diagnóstico primeiro.
4. Ao terminar, registre esta conversa com uma linha no histórico do plano (`plano-de-carreira.md`), como manda a skill principal ("Toda conversa gera uma linha no histórico"), mesmo que nada mais mude.

Se a skill `mentor-carreira-dev` não for encontrada, avise a pessoa que o plugin `mentor` parece incompleto e que vale reinstalar.

Texto enviado junto com o atalho (pode estar vazio): $ARGUMENTS
