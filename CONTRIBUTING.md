# Como contribuir

Obrigado pelo interesse em melhorar o Mentor de Carreira! Este é um projeto pessoal mantido por uma pessoa, então as contribuições seguem algumas regras para o mentor continuar coerente.

## Issues: sempre bem-vindas

Abra uma issue para:
- **Reportar um erro**: o mentor deu um conselho errado, desatualizado ou estranho (cole o trecho da conversa, sem dados pessoais).
- **Avisar sobre informação desatualizada**: uma plataforma de vagas que mudou, um programa que acabou, uma regra que mudou.
- **Sugerir uma ideia**: um atalho novo, um assunto que falta, uma melhoria no plano.

Antes de abrir, veja se já existe uma issue parecida.

## Pull requests: aceitos para estas áreas

| Tipo de contribuição | Aceito? |
|---|---|
| Correções de informação (leis, plataformas, programas, links, erros de português) | ✅ Sim |
| Guias de novas áreas em `references/` (ex.: `frontend.md`, `mobile.md`, `dados.md`), seguindo o formato de `backend.md` | ✅ Sim |
| Novos modelos (mensagens, README, currículo) e novos projetos em `backend-projetos.md` | ✅ Sim |
| Mudanças na personalidade, nos fluxos, nas fases ou nos atalhos do mentor (`skills/mentor-carreira-dev/SKILL.md` e as pastas dos atalhos em `skills/`) | 💬 Abra uma issue primeiro para conversarmos |

Pull requests fora dessas áreas, ou sem uma issue prévia quando ela é pedida, podem ser fechados sem revisão. Não é nada pessoal: é a forma de manter o projeto organizado.

## Boas práticas

- **Uma mudança por pull request.** Fica mais fácil revisar.
- **Explique o porquê** na descrição: o que estava errado ou faltando, e de onde vem a informação (para leis e regras, inclua a fonte oficial).
- **Siga o estilo do projeto**: português do Brasil, tom direto e acolhedor, instruções que explicam o motivo em vez de só mandar.
- **Não coloque dados pessoais** (seus ou de outras pessoas) nos exemplos.
- **Teste** a mudança antes de enviar, sempre que possível: rode `claude plugin validate .` e instale o plugin a partir da sua cópia (no Claude Code, `/plugin marketplace add <caminho da pasta>`; no app, gere o zip com `scripts\empacotar.ps1` e envie em Customize > Plugins).

## Versões e changelog

O projeto usa [versionamento semântico](https://semver.org/lang/pt-BR/) e registra as mudanças em [CHANGELOG.md](CHANGELOG.md). Em pull requests, acrescente sua mudança na seção **Não lançado** do changelog; quem mantém o projeto decide o número da versão na hora do lançamento.

| Tipo de versão | Quando |
|---|---|
| **Major** (2.0.0) | Mudança que quebra o uso: atalho removido ou renomeado, ou plano que precisa de migração (o "Formato do plano" sobe) |
| **Minor** (1.1.0) | Funcionalidade nova: atalho, guia de área, seção opcional do plano |
| **Patch** (1.0.1) | Correções: informação desatualizada, links, português, instruções mais claras |

Se a mudança altera a estrutura do `plano-de-carreira.md`, suba o "Formato do plano" no modelo (`references/modelo-plano.md`) e acrescente uma linha na tabela de formatos dizendo o que mudou e como migrar.

### Lançando uma versão (quem mantém)

1. Mova os itens de **Não lançado** para uma seção nova com a versão e a data.
2. Suba o `version` em `.claude-plugin/plugin.json` para o mesmo número. É ele que faz o app e o Claude Code oferecerem a atualização.
3. Rode `claude plugin validate .`.
4. Faça o commit e crie a tag: `git tag -a v1.1.0 -m "v1.1.0"`.
5. Envie com `git push origin main --tags` e crie a release no GitHub com o texto da seção do changelog (`gh release create v1.1.0 --notes-file <arquivo>`).

## Tempo de resposta

Este projeto é mantido no tempo livre. Issues e pull requests podem levar alguns dias (ou mais) para serem respondidos. Obrigado pela paciência!
