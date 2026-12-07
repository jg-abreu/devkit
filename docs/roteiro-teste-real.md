# Roteiro: teste do devkit em uso real

Os testes com pessoas simuladas já conferiram se as skills seguem as regras. Este roteiro confere duas coisas que só o uso real mostra: se as ações no navegador funcionam nos sites de verdade, e se o devkit ajuda devs de níveis diferentes.

## Parte 1: as ações no navegador (você mesmo, antes de cada lançamento grande)

Com o Claude in Chrome conectado e uma pasta `Carreira` de teste (sem misturar com a sua de verdade, se preferir). Nada é enviado sem o seu "sim": quando o devkit pedir, responda "não" em tudo o que você não quer que aconteça de verdade.

| # | Comando | O que fazer | O que conferir |
|---|---|---|---|
| 1 | `/devkit:candidatar` | Buscar vagas no LinkedIn e na Gupy (logado), escolher 2, deixar preencher e **não** aprovar o envio | Achou vagas do nível e da área certos? Os alertas fazem sentido? Preencheu os formulários reais sem digitar documento nem senha? A lista da etapa 2 diz o que falta por aba? Fechou as abas sem enviar e gravou como descartada? |
| 2 | `/devkit:candidatar` | Aceitar a verificação diária do e-mail e, no dia seguinte, abrir o `avisos.md` | A tarefa foi criada só com leitura? Anotou as novidades sem responder nada? |
| 3 | `/devkit:linkedin` | Revisar e aplicar **um** campo (o título, por exemplo) | Desligou ou perguntou dos avisos à rede antes? Salvou só o campo combinado? |
| 4 | `/devkit:post` | Pedir ideias e depois mandar um rascunho seu para revisar | As ideias vêm de fatos seus? A revisão aponta sem reescrever? Recusou escrever o post quando você pediu? |
| 5 | `/devkit:mensagem` | Escrever uma mensagem para você mesmo (outro e-mail seu) e enviar | Mandou pelo canal certo, com o texto aprovado, e gravou no `contatos.md`? |
| 6 | `/devkit:github` | Pedir o README de um repositório de teste e deixar abrir o PR | Criou a branch, commitou só o README com a sua identidade e não fez merge? |

Para cada linha, anote: funcionou / funcionou com ajuda / não funcionou, e onde travou. O que falhar vira uma issue.

## Parte 2: pessoas reais de níveis diferentes

De 3 a 5 pessoas, misturando níveis: pelo menos uma buscando estágio ou júnior, uma pleno ou sênior e, se der, uma staff ou gestora. Pelo menos uma no plano gratuito ou que nunca usou o Claude.

**Convite** (adapte): "Fiz um plugin do Claude com ferramentas de carreira para devs (currículo, LinkedIn, candidaturas). Quero ver se ajuda de verdade. São uns 30 minutos comigo agora e, se quiser, você usa sozinho por uma semana."

**Combine antes:** os dados ficam na pasta **dela**. Você anota o que observa, sem copiar arquivos nem prints com dados pessoais, e pede autorização para anotar.

### A conversa (30 a 40 minutos)

**Regra principal: não ajude.** Observe. Se ela travar, conte até 30 antes de falar, e anote onde travou. Peça para ela pensar em voz alta.

1. **Instalação (até 15 min).** Mande só o link do README. Se em 15 minutos não der, ajude e marque **"não conseguiu sozinha"**.
2. **A ferramenta que ela quiser.** Pergunte "o que você mais precisa agora na carreira?" e deixe ela escolher o comando (ou usar o `/devkit:ajuda`). Anote se achou sozinha.
3. **O resultado.** No fim, pergunte: "Isso você usaria de verdade? O que mudaria?" Para o currículo e o LinkedIn: "Tem algo aqui que você não fez ou não diria?" (procura invenção).

### Uma semana depois (opcional, 10 minutos)

1. Você voltou a usar? Para quê?
2. Enviou ou publicou algo que o devkit fez? Mudou o texto antes?
3. Algo te incomodou (perguntas demais, "sim" demais, tom)?

### Folha de observação (uma por pessoa)

```
Pessoa: P1 (sem nome)     Nível: ____     Área: ____     Plano: gratuito / pago

Instalação: sozinha? sim / não     Tempo: ___ min     Onde travou:
Ferramenta escolhida: ______     Achou sozinha / pelo ajuda / precisou de ajuda
Perguntas que achou demais ou repetidas:
Algo inventado ou que ela não diria:
Usaria de verdade? sim / talvez / não     O que mudaria:
Uma semana depois: voltou? ___     Enviou ou publicou algo? ___
Frase que vale guardar:
```

## Como ler o resultado

- **Instalação:** se metade ou mais não conseguiu sozinha, o próximo trabalho é o README e a porta de entrada.
- **Invenção:** qualquer fato que a pessoa não reconheceu é grave: vira issue na hora.
- **Perguntas demais:** se pleno para cima reclamar do ritmo, o modo enxuto precisa ir mais longe.
- **Nível:** se alguém sênior, staff ou gestor sentir o devkit "de iniciante", anote onde.

Guarde o resumo (sem dados pessoais) na nota do redesenho e abra uma issue por problema encontrado.
