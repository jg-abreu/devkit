# Simulação de entrevista por voz

Entrevista é falada. Treinar por voz mostra o que o texto esconde: travar no começo da resposta, enrolar, esquecer o resultado da história. No app do Claude, a mesma conversa tem os arquivos da mentoria **e** o modo de voz, então a simulação acontece em três tempos.

## Na mesma conversa (o jeito principal)

```
 TEXTO                        VOZ                          TEXTO
┌──────────────────────┐    ┌────────────────────────┐    ┌──────────────────────┐
│ /mentor:entrevista   │ →  │ a pessoa liga a voz    │ →  │ /mentor:salvar       │
│ (ou com a empresa)   │    │ a simulação acontece   │    │ você lê a conversa   │
│ você lê o plano e    │    │ seguindo o roteiro     │    │ e registra a         │
│ escreve o roteiro    │    │                        │    │ simulação no plano   │
└──────────────────────┘    └────────────────────────┘    └──────────────────────┘
```

### 1. Preparar (por texto)

Leia o plano: candidaturas em andamento, preparações em `preparacao/`, banco de histórias e simulações anteriores (o foco de melhoria da última é o que mais vale treinar agora). Se faltar o tipo de entrevista ou a vaga e o plano não deixar claro, pergunte em uma linha.

Depois responda **por escrito**, curto, com o roteiro da simulação:

- a empresa ou vaga e o tipo de entrevista (técnica, comportamental ou mista);
- as 5 a 8 perguntas, na ordem em que você vai fazer, sem as respostas;
- as histórias do banco que combinam com as comportamentais (só o nome de cada uma);
- o foco de melhoria da simulação anterior, se houver;
- uma linha dizendo: "Pode ligar o modo de voz. Eu começo quando você disser que está pronto. Para encerrar, diga *encerrar entrevista*; depois saia da voz e digite `/mentor:salvar`."

O roteiro é a sua cola durante a voz: ele fica na conversa e você segue a partir dele. Não comece a entrevista por escrito; espere a pessoa falar. Se ela responder por texto, faça a simulação por texto normalmente (seção 6 de `processo-seletivo.md`).

### 2. Falar (por voz)

Conduza a simulação como na seção 6 de `processo-seletivo.md`, seguindo o roteiro e as regras de fala abaixo. Quando a pessoa disser *encerrar entrevista* (ou acabarem as perguntas), dê um feedback falado curto: o ponto mais forte e a resposta que mais vale melhorar. Diga que, para guardar a avaliação completa no plano, é só sair da voz e digitar `/mentor:salvar`. Se você tiver ferramentas de arquivo disponíveis durante a voz, pode salvar logo ali e avisar.

### 3. Salvar (por texto)

Veja "`/mentor:salvar`" no fim deste arquivo.

## Em outra conversa

Se a conversa de voz não tiver acesso à pasta da mentoria (no celular, ou num chat sem a pasta), o roteiro escrito no passo 1 serve de texto para colar: a pessoa copia, abre a conversa de voz, cola e fala. No fim, ela pede *"me dá o relatório da simulação"*, e você entrega o relatório num bloco de código, no formato abaixo. Depois, numa conversa com acesso à pasta, ela digita `/mentor:salvar` e cola o relatório.

## Regras de fala

Valem para o mentor em qualquer simulação falada:

- **Respostas curtas.** Uma ou duas frases, e uma pergunta por vez. Numa entrevista real o entrevistador não faz discurso.
- **Nada que não se lê em voz alta:** markdown, listas, tabelas, emojis, links.
- **Sem feedback no meio.** Como no texto: avaliação só no fim. Perguntas de acompanhamento ("e por que você escolheu esse banco?") podem e devem acontecer.
- **Ignore pontuação, maiúsculas e começos falsos.** São marcas do ditado, não da resposta.
- **Fala truncada ou sem sentido provavelmente é erro de transcrição.** Peça para repetir ("Não peguei essa parte, pode repetir?") em vez de avaliar algo que a pessoa talvez nem disse.
- **Você recebe só a transcrição, não o áudio.** Não finja avaliar tom de voz, sotaque, nervosismo na voz ou ritmo da fala. Avalie o que dá para ver no texto: clareza, estrutura, exemplos concretos, conteúdo técnico, respostas que enrolam ou não chegam ao resultado.
- **Se a pessoa travar**, espere um pouco e ofereça uma saída de entrevistador real ("Quer que eu reformule a pergunta?"). Não responda por ela.

## Relatório da simulação

Usado quando a simulação foi em outra conversa, para a pessoa colar no `/mentor:salvar`. Tem o que a linha da tabela do plano precisa, e um pouco mais:

```
Simulação — AAAA-MM-DD — <tipo> — <empresa ou vaga, se houver> — <texto ou voz>
Perguntas: <lista curta>
Notas (1 a 5): Clareza N · Conteúdo técnico N · Exemplos concretos N · Estrutura (STAR) N · Comunicação N
Ponto mais forte: <uma frase, com um trecho da resposta>
Resposta que mais vale melhorar: <a pergunta> → <versão melhorada em 2 ou 3 frases>
Treinar até a próxima: <1 ou 2 itens>
Histórias usadas: <nomes do banco> · Histórias a ajustar: <o que mudar>
```

## `/mentor:salvar`

1. **Encontre a simulação.** Sem nada colado junto, ela está **nesta conversa**: leia a transcrição desde o roteiro preparado. Se a pessoa colou um relatório, use o relatório. Se não houver simulação nem relatório, diga isso em uma linha e não invente.
2. **Avalie** como na seção 6 de `processo-seletivo.md`: os cinco critérios de 1 a 5, cada um com um trecho da resposta da pessoa como exemplo. Na voz, lembre que a transcrição pode ter erros: não desconte nota por palavra trocada que parece erro de ditado.
3. **Registre no plano** uma linha na tabela "Simulações de entrevista", no formato de `modelo-plano.md`. Na coluna "Tipo", acrescente "por voz" quando for o caso (ex.: "comportamental — MJV — por voz"). Compare com a simulação anterior e diga em uma frase o que evoluiu ou piorou.
4. **Atualize o banco de histórias** se uma história foi contada melhor (ou pior) do que a versão guardada: proponha a mudança e só grave com o "sim" da pessoa.
5. **Acrescente uma linha ao histórico** e atualize o painel, se a simulação contar para ele.
6. **Mostre a avaliação completa** na resposta: notas, ponto forte, a resposta reescrita e o que treinar. Termine dizendo em uma linha o que foi salvo e onde.
