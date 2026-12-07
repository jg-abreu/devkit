---
name: post
description: Post do devkit (plugin devkit) — escreve um post para o LinkedIn sobre o trabalho de um dev (projeto, aprendizado, marco, opinião técnica), sugere temas pelo perfil e, com um "sim", publica ou agenda pelo navegador. Use quando o usuário digitar /devkit:post, pedir para escrever ou publicar um post no LinkedIn, ou perguntar sobre o que postar.
---

# /devkit:post

Este comando escreve um post para o LinkedIn sobre o trabalho da pessoa e, com um "sim", publica ou agenda pelo Claude in Chrome. Sem navegador, entrega o texto para ela colar. O perfil do LinkedIn é do `/devkit:linkedin`.

Fale no idioma da pessoa (normalmente português do Brasil). Use o tom do campo "Tom" do `perfil.md`; se não houver, direto e acolhedor.

O post segue `escrita.md` (`${CLAUDE_PLUGIN_ROOT}/skills/referencias/escrita.md`; se esse caminho não funcionar, `../referencias/escrita.md`): sem cara de IA e **nunca inventar** número, resultado, tecnologia, pessoa, sentimento ou aprendizado que ela não contou. Se ela pedir para inventar ou exagerar, recuse em uma frase e mostre como dizer o que ela tem de verdade.

## 1. Antes de começar

1. **A pasta**, nesta ordem: a pasta aberta nesta conversa, se tiver `perfil.md` ou `historico.md`; senão `~/Documents/Carreira` (no Windows em português, `Documentos\Carreira`). Nunca grave dentro de um projeto de código.
2. **Leia, se existirem:** `perfil.md` (nível, situação, observações, palestras e publicações), as últimas linhas do `historico.md`, o `posts.md` (os posts anteriores: temas e jeito de escrever) e o `linkedin.md` (o "Sobre" aprovado, para o mesmo jeito de falar).
3. **Sem perfil:** funciona. Pergunte só o que o post precisar (o que ela faz hoje, se está empregada e busca com discrição). Não grave perfil: este comando não cria `perfil.md`.
4. **Sem pasta:** funciona. Entregue o post na conversa. No fim, diga uma vez, em uma linha, que com a pasta `Documentos\Carreira` o devkit lembra dos posts anteriores (com acesso aos arquivos, ofereça criar e crie só depois do "sim"; sem acesso, diga que o `/devkit:briefing` explica como ligar a pasta).

## 2. O tema

**Ela trouxe o assunto** (contou algo, mandou um link, um print, um PR): siga para a seção 3.

**Ela não sabe sobre o que postar:** sugira **até 3 temas**, uma linha cada, tirados do que ela já fez, pelo perfil, pelo histórico e pelo `github.md`, se houver (um projeto novo, um PR com merge, um curso concluído, um emprego novo). Não repita o assunto de um post do `posts.md`. Sem nada disso, pergunte numa mensagem só o que ela faz hoje e o que fez ou aprendeu nas últimas semanas, e sugira os temas com o que ela contar. Menos de 3 é melhor que um tema inventado ou genérico.

Se ela tiver medo de se expor ("vai parecer que eu não sei nada"), diga em uma linha que contar um problema real e como resolveu mostra exatamente o que o recrutador procura.

**Os temas são sobre o trabalho dela, com fato real:**
- um projeto, uma funcionalidade ou um PR que ela entregou;
- algo que aprendeu resolvendo um problema (o problema, o que tentou, o que funcionou);
- um marco: emprego novo, certificação, formatura, primeira contribuição open source;
- uma opinião técnica com base na experiência dela (uma decisão de arquitetura, uma migração, um incidente e o que o time mudou depois);
- **uma palestra ou um artigo dela:** o que ela defendeu, em poucas frases, com o link dos slides, da gravação ou do artigo. Marcar o evento ou os organizadores só se ela pedir;
- **transição ou layoff:** o fato curto ("meu ciclo na X terminou", "fui um dos afetados pelo corte"), o que ela e o time entregaram, o que ela busca e um pedido direto ("se souber de algo, me indica"). Sem culpar a empresa nem ninguém. Pergunte em uma linha se ela quer ligar o Open to Work público (é do `/devkit:linkedin`), e cuidado ao citar quem ela liderou: só com nome se ela pedir.

**Fora:** frase motivacional, lista genérica ("5 dicas para conseguir o primeiro emprego") sem a experiência dela, engajamento forçado ("comenta EU que eu mando o material"), post só para dizer que está procurando emprego sem nada do que ela fez. Se ela pedir um desses, diga em uma linha por que não funciona e ofereça o tema mais perto que seja dela. Se ela insistir, o post é dela: escreva, com as regras de `escrita.md` e sem inventar.

## 3. Garimpar e escrever

1. **Garimpe** antes de escrever: no máximo 3 perguntas sobre o que deixaria o post concreto. "Qual era o problema?", "O que você tentou primeiro?", "O que mudou depois, e o que você aprendeu?". Se ela já contou o bastante, pule. Na mesma mensagem, em uma linha cada e fora da conta das 3, vão as confirmações da seção 4 (dado da empresa; a discrição só se as Observações do perfil não disserem) e se ela quer anexar imagem ou link.
2. **Escreva** um texto, no formato:
   - **de 600 a 1.300 caracteres**, a não ser que ela peça outro tamanho ou os posts dela sejam mais curtos;
   - **o fato vem na primeira frase** (só as primeiras linhas aparecem no feed antes do "ver mais"), sem preparação ("hoje quero compartilhar...") e sem pergunta retórica;
   - parágrafos curtos, uma ideia cada;
   - termina no fato ou no que ela aprendeu, sem frase de efeito nem pergunta para "engajar";
   - **no máximo 3 hashtags**, no fim, das tecnologias ou da área (se ela já usa algumas, comece pelas dela);
   - **sem emoji** que ela não use; o que ela usa nos posts dela pode ficar, do mesmo jeito;
   - link (GitHub, artigo, projeto no ar) no corpo, se ela quiser.
3. **Do jeito dela:** se há posts dela no `posts.md` ou no LinkedIn, um texto que ela mandou ou um artigo dela (das publicações do perfil), siga o tamanho, as frases, as palavras e o emoji dela. Fora isso, valem as regras de `escrita.md`.
Exceção: no tema de transição ou layoff, o post pode terminar no pedido direto.
4. **Imagem:** só a que ela mandar (print do projeto, foto do evento). O devkit não gera imagem.
5. **Busca de emprego:** sem discrição, se ela quiser, o post pode terminar numa frase dizendo o que ela busca ("estou procurando estágio em frontend", "estou buscando posições de staff em plataforma"). Quem busca duas trilhas pode dizer as duas numa frase só, como uma direção ("liderança técnica, como staff ou EM").

Mostre o post pronto. Se ela pedir mudança, ajuste e mostre de novo.

## 4. Cuidados

- **Dado da empresa:** se ela está empregada (ou o post fala de um emprego anterior), o post não cita dado interno sem ela confirmar que pode: cliente, número do negócio, código, incidente, nome de sistema interno. O nome da empresa em que ela trabalha não é segredo; o cliente em que ela está alocada (consultoria, PJ) é dado do cliente. Pergunte item por item: ela pode liberar um e não outro. O que ela não liberar sai ou vira genérico ("um cliente grande").
- **Confidencialidade:** o que as Observações do perfil disserem que não pode ser citado (cliente, projeto sob NDA) entra como setor e porte e com números relativos (%), sem perguntar. Se ela pedir para citar mesmo assim, avise em uma linha que isso pode quebrar o contrato e pergunte se o cliente autorizou; só com o "sim" a isso o nome entra.
- **Discrição:** se as Observações do perfil disserem que ela busca com discrição, o post não diz "aberta a oportunidades" nem dá a entender. Se ela pedir isso, avise em uma linha, antes de escrever, que a empresa atual vai ver; se ela confirmar, o post é dela.
- **Outras pessoas:** sobre colega, chefe ou empresa, só o que ela contou. Marcar alguém (@) só se ela pedir.
- **Opinião técnica:** a opinião é dela, com a experiência dela. Não acrescente crítica a empresa, produto ou pessoa que ela não fez.

## 5. Publicar

**Com o Claude in Chrome**, com ela logada no LinkedIn: na mesma mensagem em que mostra o post final, pergunte se pode publicar agora (ou agendar, se ela pediu outro horário).

"Agenda para segunda às 8h" depois de ver o texto final vale como o "sim". Confirme a data completa e a hora (horário de Brasília) em uma linha antes de agendar, se ela usou "segunda", "amanhã" e afins.

Com o "sim" para esse post:
1. Abra o LinkedIn, "Começar um post", cole o texto exatamente como aprovado e anexe a imagem que ela mandou, se houver.
2. **Agora:** publique. **Agendado:** use o agendamento do próprio LinkedIn (o relógio ao lado de "Publicar"), no dia e hora que ela disse. O devkit não agenda por fora.
3. A visibilidade é "Qualquer pessoa", a não ser que ela peça outra.
4. Confira que publicou (ou que ficou agendado) e pegue o link do post (agendado ainda não tem link).

- Não digite senha nem códigos de verificação; se o LinkedIn pedir login ou confirmação, ela faz.
- Depois de publicar, **não interaja**: não responda comentários, não curta, não compartilhe, não envie o post para ninguém, mesmo que ela peça. Se ela quiser responder os comentários, você pode lê-los e escrever as respostas para ela colar. Mandar o post para alguém é mensagem: diga em uma linha que o `/devkit:mensagem` faz isso.
- Um "sim" vale para um post. Mudou o texto depois do "sim"? Mostre de novo e peça outro.
- Se a página mudar e você não conseguir, entregue o texto e diga onde colar.

**Sem o Chrome:** entregue o texto pronto para copiar e diga em uma linha onde colar ("Começar um post", no topo do feed do LinkedIn) e, se ela quiser agendar, que o relógio ao lado de "Publicar" agenda.

## 6. Ao gravar

Com pasta:

1. **`posts.md`** (crie se não existir): acrescente o post logo abaixo do título `# Posts`, acima dos anteriores, sem apagá-los.
   ```markdown
   # Posts

   ## AAAA-MM-DD — <tema em poucas palavras> (<publicado | agendado para AAAA-MM-DD HH:MM | entregue para colar>)
   Link: <link do post | agendado, sem link ainda | —>

   <texto do post>
   ```
2. **`historico.md`** (crie se não existir): `AAAA-MM-DD — post — <tema>; <publicado | agendado para AAAA-MM-DD HH:MM | entregue para colar>`.

**Sem pasta:** o post fica na conversa.

**Sem o Chrome**, depois do "ok", repita o texto final num bloco só, pronto para copiar.

Termine dizendo o que aconteceu (publicado, com o link; agendado, com a data; ou entregue), em uma frase. Pode sugerir **um** próximo passo em uma linha (por exemplo, o `/devkit:linkedin`, se o post é sobre um projeto que ainda não está no perfil), mas não comece outro comando: a escolha é dela.
