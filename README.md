# Mentor de Carreira para Devs Iniciantes

Uma skill para agentes de IA (Claude Code, Cursor, Codex e outros) que funciona como um **mentor de carreira** para quem busca o **primeiro estágio ou a primeira vaga júnior** em tecnologia no Brasil.

Em vez de dicas genéricas, o mentor:

- **faz um diagnóstico** de onde você está (formação, conhecimentos, projetos, GitHub, LinkedIn, tempo disponível);
- **identifica sua fase** — Fundamentos, Construção, Vitrine, Candidatura ou Ajuste fino;
- **define no máximo 3 próximos passos** concretos, com o motivo de cada um;
- monta uma **rotina semanal de estudos** com base nas horas que você realmente tem;
- **analisa vagas**: você cola uma vaga e ele diz o quanto você atende e se vale se candidatar;
- **busca vagas para você**: procura vagas abertas, ordena pelas mais compatíveis com o seu perfil e, para as que você aprovar, preenche a candidatura junto com você. Ele nunca digita senhas ou documentos e só envia depois do seu "sim" (precisa de um agente com acesso ao navegador, como o Claude in Chrome);
- faz **check-ins semanais** rápidos para manter o ritmo;
- tem **nível de cobrança ajustável**: gentil, equilibrado ou linha dura;
- mantém um **painel com seus números** (horas, projetos, candidaturas, entrevistas), uma **tabela de candidaturas**, uma lista de **empresas-alvo** e um **banco de histórias** para entrevistas;
- faz um **relatório mensal** comparando sua evolução com o mês anterior;
- **organiza seus arquivos** numa pasta só (`~/.mentor-carreira/`): o plano, os currículos (versão atual, versões anteriores e versões adaptadas por vaga) e os roteiros de preparação para entrevistas;
- **guarda seu progresso** num arquivo (`~/.mentor-carreira/plano-de-carreira.md`) e, na próxima conversa, continua de onde parou;
- conhece o **mercado brasileiro**: regras da Lei do Estágio, onde encontrar vagas (LinkedIn, Gupy, CIEE, Nube...) e como funcionam os programas de estágio.

Serve para qualquer área, com um guia detalhado para **backend**.

## Instalação

```bash
npx skills add jg-abreu/mentor-carreira-dev -g
```

Isso instala o mentor e todos os atalhos. Para atualizar, rode o mesmo comando de novo: o que mudou em cada versão está no [CHANGELOG.md](CHANGELOG.md) e nas [releases](https://github.com/jg-abreu/mentor-carreira-dev/releases). Se o formato do seu plano tiver mudado, o mentor atualiza o arquivo na próxima conversa sem apagar nada. Se preferir instalar manualmente, copie todas as pastas de `skills/` para `~/.claude/skills/` (Claude Code). Os atalhos precisam ficar na mesma pasta que `mentor-carreira-dev`.

## Como usar

Basta conversar com o agente. Por exemplo:

- "Me mentora, quero conseguir estágio em backend"
- "Quais os próximos passos para eu conseguir minha primeira vaga?"
- "Vamos revisar meu progresso"
- "Estou pronto para começar a me candidatar?"
- "Revisa o README do meu projeto pensando em recrutadores"

### Atalhos

No Claude Code, digite `/mentor` para ver todos na lista de comandos.

| Atalho | O que faz |
|---|---|
| `/mentor-diagnostico` | Diagnóstico completo e novo plano |
| `/mentor-checkin` | Check-in semanal rápido |
| `/mentor-progresso` | Revisão completa do progresso |
| `/mentor-passos` | Próximos passos atuais |
| `/mentor-rotina` | Monta ou ajusta a rotina de estudos |
| `/mentor-vaga` | Analisa uma vaga (cole o texto ou link junto) |
| `/mentor-buscar-vagas` | Busca vagas abertas, ordena as mais compatíveis e ajuda a se candidatar às que você aprovar |
| `/mentor-candidaturas` | Registra ou atualiza candidaturas |
| `/mentor-empresas` | Monta ou revisa as empresas-alvo |
| `/mentor-entrevista` | Simula uma entrevista, com avaliação |
| `/mentor-preparar` | Prepara você para a entrevista numa empresa |
| `/mentor-mensagem` | Escreve mensagens (indicação, recrutador, follow-up...) |
| `/mentor-proposta` | Avalia, compara e negocia propostas |
| `/mentor-historias` | Prepara histórias STAR para entrevistas |
| `/mentor-github` / `/mentor-curriculo` / `/mentor-linkedin` | Revisa sua vitrine |
| `/mentor-revisar-repo` | Revisa cada repositório por dentro (README, código, testes, segurança), com nota por projeto |
| `/mentor-relatorio` | Relatório mensal |
| `/mentor-cobranca` | Muda o nível de cobrança |
| `/mentor-ajuda` | Lista os atalhos |

## Estrutura

```
skills/
├── mentor-carreira-dev/             # o mentor
│   ├── SKILL.md                     # instruções principais
│   └── references/
│       ├── backend.md               # trilha de backend e checklist de autoavaliação
│       ├── backend-stacks.md        # stack por objetivo e roteiro por linguagem
│       ├── backend-projetos.md      # enunciados completos de projetos
│       ├── backend-entrevista.md    # perguntas técnicas de entrevista
│       ├── recursos-estudo.md       # materiais gratuitos para estudar
│       ├── vitrine.md               # GitHub, LinkedIn, currículo, nota e portfólio
│       ├── modelos-vitrine.md       # modelos de README, currículo e LinkedIn
│       ├── processo-seletivo.md     # candidaturas, testes, dinâmicas e entrevistas
│       ├── mensagens.md             # modelos de mensagens
│       ├── propostas.md             # avaliar, comparar e negociar propostas
│       ├── busca-e-candidatura.md   # buscar vagas e candidatura assistida
│       ├── revisao-repositorios.md  # revisão de cada repositório
│       ├── mercado-brasil.md        # Lei do Estágio, onde e quando procurar
│       └── modelo-plano.md          # formato do arquivo de progresso
└── mentor-<atalho>/SKILL.md         # um atalho por pasta (/mentor-checkin, /mentor-vaga...)
```

## Contribuindo

- **Issues** (erros, informação desatualizada, ideias) são sempre bem-vindas.
- **Pull requests** são aceitos para correções de informação, guias de novas áreas (frontend, mobile, dados) e novos modelos. Mudanças na personalidade e nos fluxos do mentor começam por uma issue.

Os detalhes estão em [CONTRIBUTING.md](CONTRIBUTING.md).

## Aviso

Este mentor dá orientação geral de carreira. Ele não tem todas as respostas e não substitui conversar com gente da área, mas serve de base para você saber por onde ir. Ele também não garante vagas, e as informações sobre leis e plataformas podem mudar — confirme detalhes importantes nas fontes oficiais ou na sua instituição de ensino.

## Licença

[MIT](LICENSE)
