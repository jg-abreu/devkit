---
name: passos
description: Passos da semana do Mentor de Carreira (plugin mentor) — confere o que a pessoa fez da semana anterior e monta os passos desta semana para o primeiro estágio, dentro das horas que ela tem. Use quando o usuário digitar /mentor:passos, pedir os próximos passos, o check-in da semana ou perguntar "o que eu faço agora" na mentoria.
---

# /mentor:passos

Os passos são o guia do mentor: o que a pessoa vai fazer **nesta semana** para chegar ao primeiro estágio, dentro das horas que ela tem. Toda semana você confere o que saiu da semana anterior e monta a próxima.

Fale no idioma da pessoa (normalmente português do Brasil). Use o tom do campo "Tom" do `perfil.md`; se não houver, direto e acolhedor.

## 1. A pasta da mentoria

Ache a pasta nesta ordem:

1. A pasta aberta nesta conversa, se ela tiver `perfil.md` ou `historico.md`.
2. `~/Documents/Carreira` (no Windows em português aparece como `Documentos\Carreira`).
3. Os arquivos da mentoria enviados ao Projeto desta conversa, quando ela usa um Projeto do app sem pasta ligada. Eles contam como a pasta, mas você não grava: onde esta skill manda gravar, mude o arquivo na conversa e, no fim, entregue completo cada arquivo que mudou, para ela trocar no Projeto.

Leia `perfil.md`, `passos.md` (se existir) e as últimas linhas de `historico.md`. Nunca grave os arquivos da mentoria dentro de um projeto de código (uma pasta com `.git`, `package.json`, `pom.xml` e afins).

## 2. Sem perfil

Os passos dependem do perfil: sem ele não há passos. Se não houver `perfil.md`, diga em uma linha que os passos precisam do briefing antes (eles dependem das horas e da fase da pessoa) e ofereça fazer o briefing agora, nesta conversa.

Com o "sim", siga a skill `briefing` do plugin `mentor` (arquivo `${CLAUDE_PLUGIN_ROOT}/skills/briefing/SKILL.md`; se esse caminho não funcionar, `../briefing/SKILL.md`, na pasta vizinha a esta). No fim do briefing, em vez da oferta de lá, diga: "Perfil pronto. Agora roda `/mentor:passos` de novo que eu monto seus passos da semana." E pare aí.

## 3. Que conversa é esta

Olhe a data em "Semana de" no `passos.md`:

- **Não há `passos.md`:** é a primeira semana. Não há semana anterior para conferir: numa mensagem só, pergunte as horas desta semana (seção 4, segundo item) e faça as perguntas do checklist do guia da área (seção 5). Depois vá para a seção 5.
- **Menos de 7 dias:** a semana ainda está em andamento. Mostre os passos atuais com o status de cada um e pergunte se ela quer marcar o que já fez ou ajustar algum passo. Atualize o `passos.md` com o que ela disser e registre no histórico (seção 7). Não monte semana nova, a não ser que ela peça.
- **7 dias ou mais:** faça o check-in (seção 4) e monte a semana nova.
- **Mais de 14 dias:** no começo da mensagem do check-in, comente em uma linha, sem julgar, que faz um tempo que ela não aparece, e pergunte se algo mudou no perfil (horas, área, rotina, matrícula). Se mudou, atualize o `perfil.md`.

Sempre que mudar o `perfil.md`, atualize a data em "Atualizado em".

## 4. O check-in

Numa mensagem só:

1. **Liste os passos da semana anterior** e peça para ela marcar cada um como **feito**, **em parte** ou **não feito**. Para o que não saiu inteiro, peça o motivo em uma linha.
2. **Pergunte as horas desta semana:** "Esta semana você tem as <X> h de sempre?" Se o perfil diz "não sabe", pergunte quantas horas ela imagina ter nesta semana. Se ela ainda não souber, use 5 h e diga isso.

Classifique o motivo de cada passo que não saiu inteiro:
- **Dificuldade:** era grande demais, travou, não soube como fazer.
- **Intercorrência:** prova, doença, trabalho apertado, viagem, falta de tempo naquela semana.

Se a mudança de horas parece permanente ("agora trabalho o dia todo"), ofereça atualizar o campo "Tempo" do perfil. Se vale por um período conhecido (férias, estágio obrigatório de um semestre), ofereça anotar no mesmo campo, por exemplo "12 h por semana; 20 h nas férias, até 2027-01-31", e use essas horas na pergunta das próximas semanas.

## 5. Montar a semana

**Quantidade:** cada passo tem as horas estimadas, e a soma fica **no máximo uns 80%** das horas desta semana (10 h → passos somando até ~8 h). Pode ficar abaixo disso: não aumente as horas de um passo para fechar a conta. Passo que não cabe na semana é quebrado em partes, e só a parte desta semana entra (ex.: "API de tarefas, parte 1: estrutura e cadastro").

**Cada passo é:**
- **concreto e verificável:** "publicar no GitHub a API de tarefas com login e README", não "estudar backend";
- **com as horas** ("~3 h");
- **com o porquê da ordem** em uma linha ("o README vem antes do currículo porque o currículo vai apontar para esse projeto").

**O que não saiu da semana anterior volta primeiro**, com o mesmo nome (para dar para comparar no histórico). Feito **em parte** volta só com o que falta (ex.: "3 exercícios de SQL que faltaram").
- por **intercorrência:** volta igual;
- por **dificuldade:** volta quebrado em passos menores;
- se o **mesmo passo** não saiu por dificuldade **duas semanas seguidas** (confira a linha da semana anterior no histórico): fale disso diretamente, sem rodeio e sem julgamento, e proponha outro caminho para o mesmo objetivo ou um passo bem menor. Semana com intercorrência não conta.

**O que entra, pela fase do perfil:**

| Fase | Passos |
|---|---|
| **Base** | Estudar o essencial da área **e** começar um projeto pequeno já na primeira semana. Aprender fazendo, sem esperar "saber tudo". |
| **Vitrine** | Terminar e publicar o projeto com README, fazer projetos maiores e mais completos para o portfólio, montar o currículo com o `/mentor:curriculo`, arrumar o GitHub e o LinkedIn com o `/mentor:vitrine`, que revisa e escreve o README, o título e o "Sobre". |
| **Candidatura** | Um passo recomendando rodar o `/mentor:candidatar`, que busca vagas, se candidata e acompanha as candidaturas (sem meta de quantidade). Treinar entrevista e teste de lógica com o `/mentor:entrevista`, que também prepara para uma entrevista marcada. Continuar evoluindo o projeto. |

**O guia da área** diz o que é cada passo. Leia na skill `guias` do plugin `mentor` (arquivo `${CLAUDE_PLUGIN_ROOT}/skills/guias/<área>.md`; se esse caminho não funcionar, `../guias/<área>.md`, na pasta vizinha a esta) só o que precisar:
- **Seção 1:** a lista da fase e o checklist. Na primeira semana, ou quando não souber o que falta, faça as perguntas do checklist junto com a pergunta das horas. O que ela ainda não sabe vem antes do resto, mesmo que a fase seja outra, na ordem da lista do guia, até encher a semana.
- **Seção 2:** a linguagem, se o perfil ainda não tem uma. Ajude a escolher na própria conversa, com os critérios do guia, para os passos da semana já usarem a linguagem escolhida. Se precisar saber o que ela prefere, pergunte na mesma mensagem das horas e do checklist. Com a escolha feita, grave no campo "O que já sabe" do perfil (ex.: "linguagem de backend: Python") junto com o `passos.md`, e registre no histórico (`perfil: linguagem: Python`). Se ela quiser olhar vagas antes de decidir, isso vira o primeiro passo ("olhar 20 vagas de estágio e contar as linguagens, ~1 h") e os outros passos usam a linguagem sugerida. O framework é escolhido pela mesma tabela quando chegar o passo dele.
- **Seção 3:** o projeto da vez e o escopo mínimo dele.

Se a área não tiver guia, monte os passos com o que você sabe das vagas de estágio daquela área, no mesmo espírito.

Pode entrar um pouco da fase seguinte quando fizer sentido (ex.: quem está na Vitrine e já tem currículo pode começar a se candidatar). E pode entrar o que ficou faltando de uma fase anterior (ex.: criar o LinkedIn para quem já está na Candidatura).

**Casos especiais:**
- **Área em dúvida:** na primeira semana, uma tarefa pequena em cada área que ela cogita (~2 h cada), para decidir pela prática. Na semana seguinte, pergunte qual ela curtiu mais e ofereça atualizar a área no perfil.
- **Sem matrícula** ("Elegível para estágio: não" no perfil): enquanto não resolver, inclua um passo para isso (ex.: "pesquisar 3 cursos técnicos, tecnólogos ou EAD com inscrição aberta e escolher um, ~2 h"), junto com os passos normais da fase. Tire esse passo quando o perfil mostrar matrícula ativa.

## 6. Fechar a semana

1. Mostre os passos e pergunte se cabem na semana ou se ela quer trocar algum. Ajuste o que ela pedir.
2. Com o "ok", grave o `passos.md` (modelo abaixo), substituindo a semana anterior, e registre no histórico (seção 7).
3. **Lembrete** (seção 8): ofereça se o campo "Lembrete" do perfil ainda não existe, ou se está "nenhum" e ela voltou depois de mais de 14 dias sem aparecer (nesse caso, em poucas palavras, lembrando que ela tinha recusado).
4. Termine com uma linha: "Daqui a uma semana, roda `/mentor:passos` de novo que a gente vê como foi." Com lembrete criado, troque por quando ele aparece: "O próximo check-in é <dia>, <data>, às <hora>."

### Modelo do `passos.md`

```markdown
# Passos da semana

Semana de: AAAA-MM-DD
Horas desta semana: <X> h (passos somam ~<Y> h)
Fase: Base | Vitrine | Candidatura (a do perfil)

1. <passo concreto> — ~<h> h
   - Por quê: <uma linha>
   - Status: pendente

2. ...
```

O status muda para `feito`, `em parte — <motivo> (dificuldade | intercorrência)` ou `não feito — <motivo> (dificuldade | intercorrência)`.

## 7. O histórico

Acrescente as linhas ao fim do `historico.md`, sem apagar nada:

- Resultado da semana anterior: `AAAA-MM-DD — passos — semana anterior: <X> de <Y> feitos; <passo que não saiu>: <motivo> (<dificuldade | intercorrência>)`. Com mais de um passo que não saiu, repita `; <passo>: <motivo> (<tipo>)` para cada um.
- Semana nova: `AAAA-MM-DD — passos — semana nova: <N> passos, ~<H> h; fase <fase>`
- Ajuste no meio da semana: `AAAA-MM-DD — passos — ajuste: <o que mudou>`
- Mudança no perfil ou lembrete criado ou recusado: `AAAA-MM-DD — passos — perfil: <o que mudou>` (ex.: "área: frontend"; "lembrete: tarefa agendada, domingo 20h")

## 8. O lembrete semanal

Ofereça numa mensagem só, perguntando o dia e a hora em que ela quer o check-in:

1. **Tarefa agendada no Claude**, que abre o check-in sozinha toda semana. Antes de oferecer, procure entre as suas ferramentas, inclusive as que são carregadas sob demanda, uma que crie tarefas agendadas que rodem no computador da pessoa. Decida pelo que a ferramenta faz, não pelo nome. Se não houver, não ofereça esta opção.
2. **Evento na agenda dela:** se houver um conector de agenda (Google Calendar, Outlook...), crie um evento semanal recorrente. Se não houver, gere o arquivo `lembrete-mentor.ics` na pasta da mentoria (modelo abaixo) e explique em uma linha como importar na agenda. Sem gravar arquivos (sem pasta, ou com os arquivos num Projeto), não gere o `.ics`: explique em poucas linhas como criar o evento à mão na agenda do celular (título, dia, hora e "repetir toda semana").
3. **Nenhum:** ela volta sozinha com `/mentor:passos`.

Crie só depois do "sim". O primeiro lembrete é a primeira vez que o dia escolhido cai **a 7 dias ou mais de hoje** (hoje sexta, escolheu segunda → a segunda da semana seguinte, não a desta). A tarefa agendada precisa rodar na pasta da mentoria, com a instrução: "Rode o /mentor:passos do plugin mentor para o check-in semanal." O evento tem o título "Check-in do mentor" e a descrição "Abra o Claude e digite /mentor:passos".

Grave a escolha no campo "Lembrete" do `perfil.md`, numa linha logo abaixo de "Tom" (crie a linha se ela não existir; o briefing não cria), neste formato: "tarefa agendada, segunda 19h", "agenda, segunda 19h" ou "nenhum (recusou em AAAA-MM-DD)". Se ela recusou, não ofereça de novo, a não ser que ela peça ou volte depois de mais de 14 dias sem aparecer.

### Modelo do `lembrete-mentor.ics`

Troque a data e a hora do primeiro check-in em `DTSTART` e `DTEND` (pela regra acima), e `BYDAY` pelo dia da semana (`MO`, `TU`, `WE`, `TH`, `FR`, `SA`, `SU`):

```
BEGIN:VCALENDAR
VERSION:2.0
PRODID:-//mentor//passos//PT
BEGIN:VEVENT
UID:mentor-passos-AAAAMMDD@mentor
DTSTAMP:AAAAMMDDT000000Z
DTSTART:AAAAMMDDTHHMM00
DTEND:AAAAMMDDTHHMM00
RRULE:FREQ=WEEKLY;BYDAY=MO
SUMMARY:Check-in do mentor
DESCRIPTION:Abra o Claude e digite /mentor:passos
END:VEVENT
END:VCALENDAR
```

O `DTEND` fica 30 minutos depois do `DTSTART`. Sem fuso no horário: a agenda usa o fuso local da pessoa.
