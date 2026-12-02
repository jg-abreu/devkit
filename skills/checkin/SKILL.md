---
name: checkin
description: Atalho do Mentor de Carreira (plugin mentor) — faz o check-in semanal rápido do progresso. Use quando o usuário digitar /mentor:checkin.
disable-model-invocation: true
---

# /mentor:checkin

Este é um atalho da skill **mentor-carreira-dev**.

1. Leia o arquivo `${CLAUDE_PLUGIN_ROOT}/skills/mentor-carreira-dev/SKILL.md` (se esse caminho não funcionar, use `../mentor-carreira-dev/SKILL.md`, na pasta vizinha a esta, ou procure a skill `mentor-carreira-dev` entre as skills instaladas) e siga as instruções dele, incluindo ler o plano da pessoa e respeitar o nível de cobrança gravado lá. Os arquivos citados nele (`references/`) ficam na pasta dessa skill.
2. Se esta for a primeira mensagem da conversa, comece a sua resposta com a linha `**Check-in - (DD/MM/AAAA)**`, com a data de hoje (veja "Nome da conversa" na skill principal); se a conversa já tinha começado antes, não repita essa linha. Depois, em vez de começar pelo fluxo padrão, vá direto para esta ação: Faça o check-in semanal (seção "Check-in semanal").
3. Se esta ação precisar do plano e ele ainda não existir, explique isso em uma linha e ofereça fazer o diagnóstico primeiro.
4. Ao terminar, registre esta conversa com uma linha no histórico do plano (`plano-de-carreira.md`), como manda a skill principal ("Toda conversa gera uma linha no histórico"), mesmo que nada mais mude. Se a agenda estiver no modo automático (seção "Agenda"), sincronize a agenda seguindo `references/agenda.md`. Se o check-in semanal ainda não for uma tarefa agendada, recomende agendar em uma linha, seguindo "Quando oferecer" em `references/tarefas-agendadas.md`. Só recomende se você tiver a ferramenta de tarefas agendadas do app do Claude para computador (algo como `create_scheduled_task`); `CronCreate`, `/loop`, `/schedule`, `RemoteTrigger` e automações de outros apps não servem, e sem a ferramenta certa não diga nada sobre agendar. Antes de decidir, procure essa ferramenta: no app ela costuma vir entre as ferramentas que precisam ser carregadas antes do uso (por uma busca de ferramentas, com termos como "scheduled task"); só conclua que ela não existe depois de procurar.

Se a skill `mentor-carreira-dev` não for encontrada, avise a pessoa que o plugin `mentor` parece incompleto e que vale reinstalar.

Texto enviado junto com o atalho (pode estar vazio): $ARGUMENTS
