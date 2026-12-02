# Agenda

O mentor coloca na agenda da pessoa o que ela combinou fazer: os próximos passos, as candidaturas da semana, os follow-ups, a preparação para entrevistas e os check-ins. Antes de colocar qualquer coisa, ele **lê como a semana dela já está** e sugere onde cada item cabe. Depois da primeira aprovação, ele passa a fazer isso sozinho.

## Com que agenda funciona

Com o app de tarefas ou de calendário que a pessoa tiver conectado ao Claude: TickTick, Todoist, Google Calendar, Microsoft To Do, Outlook, Notion… Use a ferramenta que estiver disponível na conversa para **ler** e **criar ou atualizar** itens.

- Se a pessoa usa um app que **não está conectado**, diga isso em uma linha e explique que ela precisa conectar esse app ao Claude (pelo diretório de conectores, ou por um servidor MCP no caso de apps que não estão lá, como o TickTick). Enquanto isso, entregue a lista pronta para ela copiar: um item por linha, com dia, hora e duração.
- Nunca peça nem digite senhas, chaves ou tokens da agenda. A conexão é feita pela própria pessoa.

## O que entra na agenda

| Item | Quando | Duração |
|---|---|---|
| Cada próximo passo | Até a data "até" do passo; se o passo for grande, em blocos ao longo dos dias | O que a pessoa estimou, ou blocos de 1 a 2 h |
| Candidaturas da meta da semana | Espalhadas pela semana (ex.: 5 candidaturas → 2 ou 3 blocos) | 30 a 60 min por bloco |
| Follow-up de candidatura ou mensagem | Na data combinada no plano | 15 min |
| Preparação para entrevista marcada | Nos dias antes da entrevista, mais a própria entrevista com o horário | Conforme `processo-seletivo.md` |
| Rotina de estudos | Como está na seção "Rotina semanal" do plano | As horas de cada bloco |
| Check-in semanal | Um dia fixo da semana (pergunte na primeira vez) | 15 min |
| Relatório mensal | No fim do mês | 30 min |

Itens que se repetem (o check-in, os blocos de estudo) entram como **tarefa recorrente** se o app permitir; senão, crie só os da semana.

## O fluxo

### 1. Ler a agenda atual

Antes de sugerir qualquer coisa, leia o período em que os itens vão entrar (padrão: os próximos 7 dias):

- compromissos com horário (faculdade, trabalho, entrevistas, eventos): esses horários estão ocupados;
- quantas tarefas cada dia já tem, para saber quais dias estão cheios;
- tarefas atrasadas;
- itens criados por este plugin ou pelo plugin `ingles` (veja "Como marcar os itens"), para não duplicar e para não marcar uma candidatura em cima de uma aula de inglês.

Se não houver horários nos compromissos (só tarefas com data), considere cheio um dia com 5 ou mais tarefas.

### 2. Sugerir

Monte a sugestão: cada item com dia, hora (se o app usar hora) e duração, e o motivo em poucas palavras. Por exemplo:

> Quinta está cheia (6 tarefas e faculdade à noite). Sugiro as 2 candidaturas na quarta às 15h, que está livre, e o check-in no domingo às 19h.

Regras para escolher:
- Respeite a rotina, os horários que a pessoa disse preferir e as horas por semana do plano.
- Prazos primeiro: entrevista marcada e follow-up com data vêm antes de tudo.
- Prefira dias com menos tarefas. Não lote um dia que já está cheio.
- Se a semana não comporta tudo, diga isso e sugira o que adiar ou reduzir, de acordo com a prioridade dos passos, em vez de encaixar à força. O nível de cobrança vale aqui também: no "linha dura", diga com clareza o que vai ficar para trás.

### 3. Criar

- **Primeira vez (configuração):** mostre a sugestão e peça a aprovação. Pergunte também, uma vez: "Posso fazer isso sozinho daqui pra frente, sempre olhando sua agenda antes?". Grave a resposta na seção "Agenda" do plano (veja abaixo).
- **Modo automático:** crie ou atualize sem perguntar e, no fim da resposta, conte em até três linhas o que colocou, onde e por quê. Só pare e pergunte antes de criar se:
  - a semana não comporta os itens;
  - for preciso mexer num item que **a pessoa** criou (nunca mexa nele sem perguntar);
  - a agenda não puder ser lida (sem ler, não crie: entregue a lista).
- **Modo manual** (a pessoa não autorizou o automático): sempre mostre a sugestão e espere o "sim".

## Como marcar os itens

Para reconhecer depois o que foi criado pelo plugin:

- use a etiqueta ou tag `mentor` se o app tiver etiquetas; senão, termine o título com ` · carreira`;
- títulos curtos e claros: `Candidatar em 2 vagas`, `Follow-up MJV (Thais)`, `Preparar entrevista — Bemobi`, `Check-in de carreira`;
- registre cada item criado na tabela "Itens na agenda" do plano, com o identificador que o app devolver.

O plugin `ingles` usa a etiqueta `ingles`. Os dois leem os itens um do outro para não se sobrepor, mas cada um só edita os próprios.

## Sincronizar (depois de cada atividade)

Quando a agenda estiver no modo automático, no fim de qualquer conversa que mude o plano (check-in, passos novos ou concluídos, candidaturas, entrevista marcada, rotina ajustada):

1. Leia a agenda do período, como no passo 1.
2. Compare com o plano:
   - item que deixou de fazer sentido (o passo foi concluído, a candidatura foi enviada): marque como concluído;
   - item novo (passo novo, follow-up, entrevista): encontre um horário livre e crie;
   - item que mudou de data no plano: atualize.
3. Atualize a tabela "Itens na agenda" e conte o que mudou em até três linhas.

Nunca apague itens. Conclua ou atualize. Apagar fica para a pessoa.

## A seção "Agenda" no plano

Crie a seção na primeira configuração (veja `modelo-plano.md`):

```markdown
## Agenda
- **App:** <TickTick, Todoist, Google Calendar…> · **Lista ou calendário:** <nome>
- **Modo:** automático | manual — _autorizado em AAAA-MM-DD_
- **Preferências:** <dia do check-in, horários para candidaturas, horários a evitar, período lido (padrão 7 dias)>

### Itens na agenda
| Item | Data | ID no app | Situação |
|---|---|---|---|
| Candidatar em 2 vagas | AAAA-MM-DD 15:00 | <id> | aberto / concluído |
```

Para desligar o modo automático, a pessoa diz isso com as próprias palavras ou usa `/mentor:agenda`. Mude o **Modo** para manual e registre no histórico.

## Rodar sem abrir o Claude

Para a agenda ficar em dia mesmo nas semanas em que a pessoa não conversa com o mentor, ela pode criar uma tarefa agendada no app do Claude (no Projeto da mentoria, em **Scheduled**) que rode `/mentor:agenda` uma vez por semana, por exemplo no domingo à noite.
