# Vitrine: GitHub, LinkedIn e Currículo

A "vitrine" é tudo o que um recrutador vê antes de falar com a pessoa. Para quem não tem experiência profissional, ela é o que decide se a pessoa passa da triagem.

Um recrutador costuma gastar poucos segundos na primeira olhada. Por isso, o mais importante é **clareza**: deixar óbvio o que a pessoa sabe fazer e onde estão as provas disso.

Arquivo complementar: `modelos-vitrine.md` — modelos prontos de README de projeto, README de perfil, currículo e LinkedIn, para preencher com os dados da pessoa.

## Índice
1. Padrão XYZ: como escrever conquistas
2. GitHub
3. LinkedIn
4. Currículo
5. Leitura por ATS
6. Antes e depois: reescrevendo frases fracas
7. Avaliar o currículo (`/mentor:curriculo-avaliar`)
8. Corrigir o currículo (`/mentor:curriculo-corrigir`)
9. Currículo adaptado para cada vaga (`/mentor:curriculo-adaptar`)
10. Nota da vitrine
11. Portfólio pessoal (site próprio)

## Padrão XYZ: como escrever conquistas

A fórmula X-Y-Z (popularizada por recrutadores do Google) é o padrão para escrever **conquistas** em toda a vitrine — currículo, LinkedIn e GitHub:

> **Realizei [X], conforme medido por [Y], ao fazer [Z].**

- **X — o que foi conquistado:** o resultado, começando por um verbo de ação (desenvolvi, reduzi, garanti, automatizei).
- **Y — como se mede:** um número ou uma evidência verificável (182 testes, 20 endpoints, tempo de resposta, sistema no ar, usuários reais).
- **Z — como foi feito:** as tecnologias e a abordagem.

A ordem das partes pode variar para a frase soar natural em português; o que importa é que as três estejam lá.

| Sem XYZ | Com XYZ |
|---|---|
| "Fiz testes na API." | "Garanti a estabilidade da API **[X]** com 182 testes automatizados rodando a cada push **[Y]**, usando JUnit 5, Mockito e MockMvc no GitHub Actions **[Z]**." |
| "Fiz o deploy do projeto." | "Coloquei o sistema no ar com zero downtime nos deploys **[X/Y]**, rodando 2 instâncias com failover atrás do nginx e deploy automático via GitHub Actions **[Z]**." |
| "Implementei lista de espera." | "Eliminei lacunas na fila de espera **[X]**, sem nenhuma vaga perdida entre cancelamentos **[Y]**, ao promover o próximo da lista numa única transação no PostgreSQL **[Z]**." |
| "Atendente de loja." | "Mantive o caixa sem divergências **[X]** em cerca de 50 atendimentos por dia **[Y]**, sendo o responsável pelo fechamento diário **[Z]**." |

**Onde aplicar:**
- **Currículo:** todos os tópicos de projetos e experiências.
- **LinkedIn:** a descrição da experiência e dos projetos em destaque; no "Sobre", uma ou duas conquistas no padrão XYZ valem mais que adjetivos.
- **GitHub:** na seção "Destaques" do README de cada projeto (veja `modelos-vitrine.md`) e, de forma curta, no README de perfil.

**Regras do XYZ para quem está começando:**
- **Nunca invente o Y.** Se não houver métrica, use uma evidência verificável: "no ar em tutoring.exemplo.dev", "com 3 perfis de acesso", "182 testes". Pergunte à pessoa pelos números reais ("quantos testes?", "quantos endpoints?", "quantas pessoas usam?").
- **Nem todo tópico precisa de número.** Forçar métricas vazias ("melhorei o código em 50%") prejudica a credibilidade. Melhor uma evidência concreta que um número inventado.
- **Uma ideia por tópico.** Se a frase ficar longa demais, divida em dois tópicos.
- **Projetos pessoais também têm Y:** testes, cobertura, desempenho medido, deploy, integrações, usuários de teste.

## GitHub

**O que fazer**
- **Fixar (pin) os 2 a 4 melhores projetos** no perfil. O resto pode existir, mas não deve competir com os melhores.
- **README de perfil** (repositório com o mesmo nome do usuário): uma apresentação curta — quem é, o que estuda, área de interesse, tecnologias, como contatar. Sem exageros de badges e animações.
- **README em cada projeto fixado**, com: o que o projeto faz e por quê; uma seção de **destaques no padrão XYZ** (2 a 4 conquistas); tecnologias; como rodar localmente; principais endpoints ou funcionalidades (prints ou GIF ajudam); o que a pessoa aprendeu ou faria diferente.
- **Link do projeto no ar**, se houver deploy.

**Erros comuns**
- Projetos de tutorial fixados como se fossem próprios — se for de curso, diga isso e mostre o que acrescentou.
- Repositórios sem README, ou com o README padrão do framework.
- Senhas, tokens ou `.env` commitados (além de feio, é um risco de segurança — oriente a revogar a chave e remover do histórico).
- Um único commit gigante ("first commit") com o projeto inteiro.

O "quadradinho verde" de contribuições não precisa estar cheio. Não incentive commits artificiais.

## LinkedIn

- **Título (headline)**: diga o que a pessoa é e o que busca. Ex.: "Estudante de Ciência da Computação | Desenvolvedor Backend (Java, Spring Boot) | Em busca de estágio".
- **Foto e banner** simples e profissionais.
- **Sobre**: 3 a 5 frases — o que estuda, o que já construiu (com uma ou duas conquistas no padrão XYZ), o que busca.
- **Experiência e projetos** com 2 a 3 tópicos no padrão XYZ cada, e link do GitHub ou do projeto no ar.
- **Formação** com previsão de conclusão — recrutadores de estágio filtram por isso.
- **Ativar "Open to Work"** (pode ser visível só para recrutadores).
- **Localização correta**, porque muitas buscas filtram por cidade.

Publicar conteúdo sobre o que está aprendendo e conectar-se com pessoas da área ajuda, mas é opcional. Não deixe isso substituir projetos e candidaturas.

## Currículo

- **Uma página.** Para estágio, não existe motivo para mais.
- **Ordem sugerida**: contato (e-mail, telefone, cidade, LinkedIn, GitHub) → resumo de 2 linhas → formação → projetos → habilidades técnicas → experiências (se houver, inclusive fora de TI) → idiomas.
- **Projetos são a experiência de quem não tem experiência.** Para cada um: nome, tecnologias, link e 2 a 4 tópicos no padrão XYZ.
- **Seja honesto nos níveis de conhecimento.** Listar 15 tecnologias que a pessoa viu uma vez gera perguntas que ela não sabe responder na entrevista.
- **Formato simples** (sem colunas complicadas, ícones ou gráficos de habilidade em "barrinhas"), porque muitos sistemas de triagem (ATS), como os da Gupy, leem mal layouts elaborados. Exporte em PDF.
- **Adapte as palavras-chave para cada vaga**: se a vaga diz "APIs REST" e "PostgreSQL" e a pessoa sabe isso, essas palavras precisam aparecer.
- Dados pessoais como RG, CPF, estado civil e foto **não são necessários**.

Experiências fora de TI (atendimento, monitoria, trabalho voluntário, projetos da faculdade) contam: mostram responsabilidade e habilidades interpessoais.

## Leitura por ATS

Os sistemas de triagem (ATS), como o da Gupy, extraem o texto do currículo e comparam com a vaga. Se o texto sair embaralhado ou incompleto, o currículo perde pontos antes de uma pessoa vê-lo. Você não tem como rodar o ATS de cada empresa, mas consegue fazer uma verificação aproximada:

**Teste de extração (faça sempre que tiver o PDF):** extraia o texto do arquivo (ler o PDF já faz isso) e confira:
- O texto sai **completo**: nome, contato, todas as seções e todos os tópicos.
- O texto sai **na ordem de leitura**: nada de colunas misturadas, com o tópico de um projeto no meio de outro.
- **Contato no corpo do documento**, não só em cabeçalho, rodapé, imagem ou ícone (alguns ATS ignoram essas áreas).
- **Datas legíveis** e perto do item a que se referem.
- **Nenhuma informação só em imagem** (logo com o nome, foto com texto, gráfico de habilidades).

Se o PDF for uma imagem escaneada, o ATS não lê nada: avise e peça uma versão exportada de um editor de texto.

**Estrutura que os ATS leem bem:**
- Uma coluna; sem tabelas, caixas de texto ou colunas lado a lado.
- Títulos de seção convencionais: "Resumo", "Formação", "Experiência", "Projetos", "Habilidades", "Idiomas" (ou os equivalentes em inglês).
- Fontes comuns, sem ícones no lugar de palavras (escreva "E-mail:", não só um ícone de envelope).
- Arquivo em PDF gerado a partir do texto (ou .docx, se a vaga pedir).

**Palavras-chave da vaga:** quando houver uma vaga, conte quantos termos importantes dela (tecnologias, conceitos, responsabilidades) aparecem **com a mesma grafia** no currículo — por exemplo, "7 de 9 termos da vaga aparecem; faltam 'APIs RESTful' e 'metodologias ágeis'". Só sugira acrescentar termos que a pessoa realmente domina. Essa checagem entra no currículo adaptado por vaga e na análise de vaga; ela não muda a nota geral, que avalia o currículo sem uma vaga específica.

## Antes e depois: reescrevendo frases fracas

A diferença entre uma vitrine fraca e uma forte costuma estar nas frases. Para conquistas (tópicos de projetos e experiências), use o **padrão XYZ** (seção 1). Para o resto (títulos, resumos, listas de habilidades), uma frase forte diz **o quê**, **com o quê** e **o que tem de interessante**. Use estes exemplos para mostrar à pessoa o padrão — e depois reescreva as frases *dela*, com os dados reais dela.

| Antes (fraco) | Depois (forte) | O que mudou |
|---|---|---|
| "Fiz um sistema em Java." | "API de agendamento em Java/Spring Boot com autenticação JWT, bloqueio de horários sobrepostos e testes automatizados." | Diz o que é, com quê e o que tem de interessante |
| "Projeto de lista de tarefas." | "API REST de tarefas com filtros, paginação e PostgreSQL, publicada no Render com documentação Swagger." | Mostra detalhes técnicos e que está no ar |
| "Conhecimentos em Java, Python, C, C++, JavaScript, PHP, Go, React, Angular, Docker, Kubernetes, AWS..." | "Java e Spring Boot (projetos completos) · SQL e PostgreSQL · Git e Docker · Noções de Python" | Foco no que domina, com nível honesto |
| "Sou esforçado, proativo e gosto de aprender." | "Desenvolvi 3 APIs completas nos últimos 6 meses estudando à noite enquanto trabalhava." | Prova a qualidade em vez de só afirmá-la |
| "Atendente de loja (2023–2024)." | "Atendente — atendimento de cerca de 50 clientes por dia e responsável pelo fechamento de caixa." | Mostra responsabilidade, mesmo fora de TI |
| Título do LinkedIn: "Estudante" | "Estudante de ADS · Desenvolvedor Backend (Java, Spring Boot) · Em busca de estágio" | Diz área, stack e objetivo |
| README: "Projeto feito para estudo." | "API de controle financeiro com relatórios mensais por categoria. Destaque: cálculo sem erro de arredondamento usando centavos em inteiros." | Explica o que faz e o que tem de especial |

Regras ao reescrever:
- **Nunca invente.** Números e resultados só se forem reais — pergunte à pessoa ("quantos usuários?", "quanto tempo levava antes?"). Se não houver número, descreva o desafio técnico.
- **Verbos de ação** no início das linhas: desenvolvi, implementei, automatizei, reduzi, integrei.
- **Mostre a reescrita lado a lado** com o original, para a pessoa aprender o padrão e conseguir fazer sozinha da próxima vez.

## Avaliar o currículo

Fluxo do `/mentor:curriculo-avaliar`. Só diagnostica: não altere o arquivo.

1. **Leia o currículo** e faça o teste de extração (seção "Leitura por ATS"). Diga o resultado explicitamente.
2. **Dê a nota** pelos 5 critérios do currículo (seção "Nota da vitrine").
3. **Liste as pendências** em ordem de impacto: o que está errado, onde (seção e trecho), por que pesa e o que fazer. Para frases fracas, mostre uma sugestão de reescrita (seção "Antes e depois"), mas marque como sugestão: números e resultados só entram com dados reais, então anote o que precisa perguntar à pessoa.
4. **Salve a avaliação** em `curriculos/avaliacao.md`, na pasta da mentoria, substituindo a anterior (a nota anterior fica no painel do plano). Formato:

   ```markdown
   # Avaliação do currículo

   _Arquivo avaliado: curriculos/atual/<arquivo> · Avaliado em: AAAA-MM-DD · Nota: <n>/10 (anterior: <n>)_

   ## Teste de extração
   <completo e na ordem certa | o que saiu errado>

   ## Nota por critério
   | Critério | Pontos (0–2) | Por quê |
   |---|---|---|

   ## Pendências (em ordem de impacto)
   - [ ] <o que corrigir> — _onde:_ <seção/trecho> — _por quê:_ <motivo>
   - [ ] <...> — _precisa de:_ <dado que só a pessoa sabe, ex.: "quantos usuários?">
   ```

5. **Atualize a nota do currículo** no painel do plano (guardando a anterior) e termine dizendo a pendência de maior impacto e que `/mentor:curriculo-corrigir` aplica as correções.

## Corrigir o currículo

Fluxo do `/mentor:curriculo-corrigir`.

1. **Leia `curriculos/avaliacao.md`.** Se ela não existir, ou se o arquivo avaliado não for mais o currículo base do plano (ou mudou depois da data da avaliação), avalie antes, de forma resumida (nota e pendências), salve e siga.
2. **Pergunte de uma vez só** os dados que as pendências marcam como "precisa de" (números, resultados, datas). Não invente: o que a pessoa não souber fica sem número, descrito pelo desafio técnico.
3. **Corrija na ordem das pendências.** Mostre cada trecho alterado lado a lado (antes → depois), para a pessoa aprender o padrão.
4. **Gere a nova versão** no mesmo formato do arquivo original (o editável e o PDF, se houver ferramenta para isso; se não, entregue o texto pronto e peça para a pessoa exportar). Dê o nome da versão seguinte (ex.: `-v7` vira `-v8`) e **mova** os arquivos da versão em uso de `curriculos/atual/` para `curriculos/versoes-anteriores/`, para que `atual/` tenha só a versão nova. Mover não é apagar: a versão anterior continua guardada. Nunca sobrescreva nem apague os arquivos da pessoa. Se houver uma versão em outro idioma, ofereça aplicar as mesmas correções nela.
5. **Atualize a avaliação:** marque as pendências resolvidas com a data, aponte o arquivo novo e dê a nova nota. Atualize o painel e o campo "Currículo base" do plano.
6. Termine com a nota antes e depois e o que ainda ficou pendente (e por quê, como um dado que a pessoa ainda vai trazer).

## Currículo adaptado para cada vaga

Um mesmo currículo enviado para todas as vagas perde pontos na triagem. Quando a pessoa decidir se candidatar a uma vaga (normalmente depois de uma análise de vaga com `/mentor:vagas`), ofereça gerar uma versão adaptada. É o que o `/mentor:curriculo-adaptar` faz:

1. **Parta do currículo base** da pessoa (peça o arquivo ou o texto se ainda não tiver).
2. **Extraia da vaga as palavras-chave** importantes: tecnologias, conceitos ("APIs REST", "testes unitários", "metodologias ágeis") e responsabilidades. Faça a contagem de palavras-chave da seção "Leitura por ATS" antes e depois do ajuste, e mostre as duas.
3. **Ajuste o currículo:**
   - Use **os mesmos termos da vaga** quando a pessoa realmente tiver aquela habilidade (se a vaga diz "PostgreSQL" e o currículo diz "banco de dados", troque).
   - **Reordene os projetos** para que o mais relevante para a vaga venha primeiro.
   - **Ajuste o resumo** para mencionar a área e as tecnologias da vaga.
   - Destaque, em cada projeto, as partes que conversam com a vaga.
4. **Nunca acrescente habilidades que a pessoa não tem.** Se a vaga pede algo que falta, isso vai para o plano como lacuna (e para a análise da vaga), não para o currículo. Além de antiético, isso vira uma pergunta sem resposta na entrevista.
5. **Mostre o que mudou** em uma lista curta, para a pessoa revisar antes de enviar.
6. **Salve, se for possível**, em `curriculos/adaptados/<empresa>-<vaga>`, na pasta da mentoria (ex.: `bemobi-desenvolvimento-ia.docx`), sem sobrescrever o currículo base de `curriculos/atual/`. Gere em PDF se houver ferramenta para isso; se não, peça para a pessoa exportar.

Para vagas muito parecidas entre si, não é preciso uma versão para cada uma: uma versão por "tipo de vaga" (ex.: "backend Java" e "backend Node") costuma bastar.

## Nota da vitrine

Uma nota de 0 a 10 para cada parte da vitrine ajuda a pessoa a ver a evolução e a saber o que fazer para melhorar. Avalie quando a pessoa pedir uma revisão (`/mentor:vitrine`, `/mentor:curriculo-avaliar`) ou na fase 3. Só dê nota para o que você realmente conseguiu ver; se não conseguir abrir um link, peça para a pessoa colar o conteúdo.

Para cada parte, cada critério vale de 0 a 2 pontos (0 = ausente, 1 = parcial, 2 = bom). Some os 5 critérios para chegar à nota.

**GitHub**
1. Projetos fixados (2 a 4) relevantes para a área
2. README completo nos projetos fixados (o que é, como rodar, tecnologias, decisões) com destaques no padrão XYZ
3. Qualidade do código e organização dos projetos principais
4. Histórico de commits (pequenos, descritivos, ao longo do tempo)
5. README de perfil claro e pelo menos um projeto no ar (deploy)

**LinkedIn**
1. Título com área, stack e objetivo
2. "Sobre" claro e específico, com pelo menos uma conquista concreta
3. Experiência e projetos com tópicos no padrão XYZ e links
4. Formação com previsão de conclusão; localização e "Open to Work" corretos
5. Foto e perfil completos (habilidades, idiomas)

**Currículo**
1. Uma página, organizado para leitura rápida; contato completo (e-mail, telefone, cidade, LinkedIn, GitHub) e sem dados desnecessários
2. Leitura por ATS: passa no teste de extração e segue a estrutura da seção "Leitura por ATS"
3. Projetos e experiências escritos no padrão XYZ, com Y real (métrica ou evidência verificável)
4. Habilidades honestas e focadas
5. Escrita sem erros, com verbos de ação e coerente entre versões (ex.: português e inglês)

Ao revisar um currículo, diga explicitamente o resultado do teste de extração ("o texto saiu completo e na ordem certa" ou o que saiu errado).

**Como apresentar:** mostre a nota de cada parte, os critérios que perderam pontos e, para cada um, a ação concreta que sobe a nota. Termine com a ação de maior impacto. Grave as notas no painel do plano para acompanhar a evolução — subir de 4 para 8 é uma ótima motivação.

A nota mede a vitrine, não a pessoa. Deixe isso claro, principalmente no modo gentil.

## Portfólio pessoal (site próprio)

**Para frontend e mobile**, o portfólio é praticamente obrigatório: o próprio site é a prova de habilidade.

**Para backend**, um site bonito não é prioridade — o avaliador quer ver API, banco e código, e um layout caprichado mostra outra habilidade. Por isso, não recomende que a pessoa gaste semanas aprendendo CSS para ter um portfólio. Em vez disso, sugira **transformar o portfólio num projeto de backend**:

- **O frontend é simples ou gerado por IA** (ou um template pronto e gratuito). Ele existe só para dar uma "cara" ao projeto.
- **O backend é feito pela pessoa** e é a estrela: uma API própria que alimenta o site (veja o enunciado "API do portfólio" em `backend-projetos.md`).
- **Resultado:** um site sempre no ar com link no currículo e no LinkedIn, que ao mesmo tempo é um projeto de backend demonstrável — inclusive com deploy, que já é um diferencial.

**Quando sugerir:** a partir do fim da fase 2 ou na fase 3, depois que a pessoa já tem pelo menos um projeto de backend sólido. Antes disso, o tempo rende mais nos projetos principais. Para backend, o portfólio é um bônus: um bom GitHub continua sendo mais importante.

**Cuidados ao usar frontend gerado por IA**
- **Seja transparente:** diga no README que o frontend foi gerado com IA (ou veio de um template) e que o foco do projeto é o backend. Isso é bem visto; apresentar como trabalho próprio não é — e costuma ser descoberto numa pergunta simples na entrevista.
- **Entenda o mínimo:** a pessoa deve saber explicar como o frontend chama a API (fetch/requisições, CORS, onde fica a URL da API). Isso sempre pode virar pergunta.
- **Não deixe o frontend crescer:** se a pessoa começar a passar mais tempo ajustando o visual do que na API, traga o foco de volta.

**O que colocar no site**
- Apresentação curta: quem é, o que estuda, o que busca.
- Projetos, com descrição, tecnologias e links (GitHub e deploy).
- Links de contato: e-mail, LinkedIn, GitHub e currículo em PDF.
- Opcional: um blog curto sobre o que está aprendendo — ótimo material para conversa em entrevista.
