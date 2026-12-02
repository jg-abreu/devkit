---
name: vitrine
description: Atalho do Mentor de Carreira (plugin mentor) — revisa a vitrine (perfil do GitHub, cada repositório e LinkedIn), descobrindo pelo link o que revisar, ou faz a avaliação geral com a nota de cada parte. Use quando o usuário digitar /mentor:vitrine.
disable-model-invocation: true
---

# /mentor:vitrine

Este é um atalho da skill **mentor-carreira-dev**.

1. Leia o arquivo `${CLAUDE_PLUGIN_ROOT}/skills/mentor-carreira-dev/SKILL.md` (se esse caminho não funcionar, use `../mentor-carreira-dev/SKILL.md`, na pasta vizinha a esta, ou procure a skill `mentor-carreira-dev` entre as skills instaladas) e siga as instruções dele, incluindo ler o plano da pessoa e respeitar o nível de cobrança gravado lá. Os arquivos citados nele (`references/`) ficam na pasta dessa skill.
2. Se esta for a primeira mensagem da conversa, comece a sua resposta com a linha `**Vitrine - (DD/MM/AAAA)**`, com a data de hoje (veja "Nome da conversa" na skill principal); se a conversa já tinha começado antes, não repita essa linha. Depois, em vez de começar pelo fluxo padrão, vá direto para a ação que o texto enviado junto pede. O link diz o que revisar:
   - **Link de um repositório** (`github.com/<usuário>/<repositório>`), ou `repo <nome>` quando o usuário do GitHub estiver no plano: revise esse repositório por dentro seguindo `references/revisao-repositorios.md`.
   - **"repos"** (ou pedido parecido): faça a triagem dos repositórios públicos e revise primeiro os principais (no máximo 4 por vez), seguindo `references/revisao-repositorios.md`.
   - **Link de um perfil do GitHub** (`github.com/<usuário>`) ou **"github"**: revise o perfil como um todo (fixados, README de perfil, visão geral) seguindo `references/vitrine.md` (e `references/backend.md`, se a área for backend).
   - **Link do LinkedIn** (`linkedin.com/in/...`) ou **"linkedin"**: revise o perfil seguindo `references/vitrine.md`. Se não conseguir abrir o link, peça para a pessoa colar o título, o "Sobre" e as seções principais.
   - **Nada junto:** faça a avaliação geral. Dê a nota do GitHub e do LinkedIn ("Nota da vitrine" em `references/vitrine.md`), use a nota do currículo que já está no plano (sem reavaliar; se não houver, indique `/mentor:curriculo-avaliar`), diga qual parte está mais fraca e comece por ela. Pegue os links no plano; se faltarem, peça.
   - **Um currículo** (arquivo ou "curriculo"): o currículo tem atalhos próprios. Diga isso em uma linha e siga como em `/mentor:curriculo-avaliar`.
   - Se não der para saber o que a pessoa quer, pergunte em uma linha.

   Qualquer alteração nos repositórios ou nos perfis só com um "sim" explícito da pessoa. Grave as notas no painel e, para repositórios, na tabela "Repositórios" do plano.
3. Se esta ação precisar do plano e ele ainda não existir, explique isso em uma linha e ofereça fazer o diagnóstico primeiro.
4. Ao terminar, registre esta conversa com uma linha no histórico do plano (`plano-de-carreira.md`), como manda a skill principal ("Toda conversa gera uma linha no histórico"), mesmo que nada mais mude.

Se a skill `mentor-carreira-dev` não for encontrada, avise a pessoa que o plugin `mentor` parece incompleto e que vale reinstalar.

Texto enviado junto com o atalho (pode estar vazio): $ARGUMENTS
