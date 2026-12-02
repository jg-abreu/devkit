# Tarefas agendadas

Duas coisas da mentoria dependem só da data: o check-in da semana e o fechamento do mês. Em vez de depender de a pessoa lembrar, elas podem virar tarefas agendadas, que abrem uma conversa sozinhas no horário combinado.

## Quando oferecer

- **No fim do diagnóstico e do `/mentor:rotina`**, se as tarefas ainda não existem: ofereça as duas, em uma ou duas linhas (o que cada uma faz e quando roda). Crie só com o "sim".
- **No fim do `/mentor:checkin` e da `/mentor:revisao`, e quando a pessoa pedir o relatório mensal**, se a tarefa que faz aquilo sozinha ainda não existe: recomende em uma linha, ligando ao que acabou de acontecer. Exemplos: "Você fez este check-in à mão; quer que ele abra sozinho toda sexta às 12h?" e "Este relatório pode sair sozinho todo dia 1; quer que eu agende?". Recomende só a tarefa que falta.
- **Como saber se já existem:** a seção "Tarefas agendadas" do plano. Se a ferramenta permitir listar as tarefas, confira também ali: se a pessoa apagou uma tarefa pelo app, ela não existe mais, mesmo que o plano diga que sim (corrija o plano).
- **Só se houver uma ferramenta de agendamento que sirva.** Ela serve se cria uma tarefa que continua existindo depois desta conversa e, no horário, abre sozinha uma conversa nova **que alcança a pasta da mentoria neste computador**. O nome muda conforme o lugar do app:
  - na aba Code do app do Claude para computador, as tarefas agendadas (algo como `create_scheduled_task`), que rodam na pasta da conversa;
  - nas conversas e Projetos do app, os gatilhos agendados (algo como `create_trigger`), **desde que criados com a opção de rodar no computador da pessoa** (algo como exigir o computador ou o dispositivo). Sem essa opção, o gatilho roda só na nuvem e não enxerga o plano: não serve.
  
  **Não servem:** lembretes que voltam para esta mesma conversa (como `send_later`, `CronCreate` ou `/loop`) e tarefas que rodam só na nuvem (como `/schedule`, `RemoteTrigger` ou um gatilho sem a opção do computador). **Procure antes de decidir:** no app, essas ferramentas costumam vir entre as que precisam ser carregadas antes do uso; faça uma busca de ferramentas com termos como "scheduled task", "schedule" e "trigger", e só conclua que não existe depois de procurar. Se nenhuma servir, não recomende, não ofereça e não explique como criar à mão: o `/mentor:agenda` já coloca o check-in no calendário da pessoa.
- **Se a pessoa recusar**, registre "recusou em AAAA-MM-DD" na seção e não recomende de novo por 30 dias, a não ser que ela peça. Depois disso, recomende no máximo uma vez por mês, sempre em uma linha.
- **A conversa precisa estar na pasta da mentoria.** Uma tarefa agendada da aba Code roda na pasta da conversa em que foi criada e, quando roda, ninguém está olhando para aprovar acesso a outra pasta. Num gatilho, coloque no texto o caminho absoluto da pasta e, se a ferramenta deixar escolher o Projeto ou a pasta, escolha os da mentoria. Se esta conversa estiver aberta em outra pasta (um projeto de código, por exemplo), não crie: diga em uma linha que a tarefa precisa ser criada numa conversa aberta na pasta da mentoria (diga o caminho) e que basta rodar ali `/mentor:rotina`.

Avise em uma linha as duas condições que mais surpreendem: as tarefas rodam só com o app aberto e o computador ligado (no caso do gatilho, é por isso que ele precisa da opção do computador) (se o app estiver fechado na hora, rodam quando ele abrir), e o fechamento do mês grava no plano sem ninguém olhando, então precisa de permissão para editar arquivos.

## As duas tarefas

Cada execução começa do zero, sem lembrar desta conversa. Por isso o texto da tarefa precisa ser completo: o caminho absoluto da pasta da mentoria e o que fazer. Troque `<pasta>` pelo caminho real da pasta da mentoria antes de criar.

### Check-in semanal

- **Quando:** no dia e horário do check-in na rotina (padrão: domingo, 19h). Em cron, por exemplo, `0 19 * * 0`.
- **Nome:** `Mentor - check-in semanal`
- **Texto da tarefa:**

  > Use a skill mentor-carreira-dev (plugin mentor). A pasta da mentoria é `<pasta>`, com o arquivo `plano-de-carreira.md`. Faça o check-in semanal (seção "Check-in semanal" da skill): leia o plano, comece com a linha do nome da conversa e faça as três perguntas de uma vez. Espere a pessoa responder nesta conversa antes de mexer no plano. Se o último check-in ou revisão foi há mais de 3 semanas, proponha a revisão completa em vez do check-in.

### Fechamento do mês

- **Quando:** dia 1 de cada mês, 9h. Em cron, `0 9 1 * *`.
- **Nome:** `Mentor - fechamento do mês`
- **Texto da tarefa:**

  > Use a skill mentor-carreira-dev (plugin mentor). A pasta da mentoria é `<pasta>`, com o arquivo `plano-de-carreira.md`. Faça o fechamento do mês seguindo "Fechamento do mês" em `references/tarefas-agendadas.md`. Ninguém vai responder perguntas durante esta execução: não pergunte nada, faça só o que está descrito lá e termine com o resumo.

## Fechamento do mês

Roda sem a pessoa. Faça só isto, nesta ordem, e não invente nada que não esteja no plano:

1. **Relatório mensal** do mês que acabou (seção "Relatório mensal" da skill principal), com os números do painel, do histórico e da tabela de candidaturas. Onde faltar dado, escreva "não informado" em vez de estimar. Zere a coluna "Este mês" do painel e atualize a data do último relatório.
2. **Candidaturas paradas:** marque como "sem resposta" as que estão em "enviada" há mais de 30 dias. Se a tabela passar de umas 30 linhas, arquive as encerradas conforme `modelo-plano.md`.
3. **Passos vencidos:** liste os próximos passos com prazo já passado. Não mude os passos nem os prazos: isso se decide com a pessoa.
4. **Empresas-alvo:** liste as que costumam abrir vagas no mês que começa.
5. **Histórico:** acrescente a linha `AAAA-MM-DD — fechamento do mês — relatório de <mês>; <n> candidaturas marcadas sem resposta; <n> passos vencidos` e atualize "Última atualização".
6. **Agenda:** se a seção "Agenda" estiver no modo automático, sincronize seguindo `agenda.md`, sem perguntar. Se precisar perguntar algo (semana cheia, item criado pela pessoa), não mexa e anote no resumo.

Termine com um resumo curto, que é o que a pessoa vai ler na notificação: o painel do mês com as setas de tendência, o que foi marcado ou arquivado, os passos vencidos, as empresas que abrem no mês e um convite para uma `/mentor:revisao` se houver passos vencidos ou se a fase parecer parada.

Se o plano não existir na pasta, ou não der para gravar nele, não crie nada: diga isso no resumo, em uma linha.

## A seção "Tarefas agendadas" no plano

Depois de criar, registre no plano (formato em `modelo-plano.md`): o nome de cada tarefa, quando roda e a data em que foi criada. Se a pessoa mudar o dia do check-in na rotina, ofereça atualizar a tarefa também. Se ela pedir para parar, desative ou apague a tarefa com a ferramenta (apagar só com o "sim" dela) e registre no plano e no histórico.
