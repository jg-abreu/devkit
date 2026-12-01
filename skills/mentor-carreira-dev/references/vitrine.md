# Vitrine: GitHub, LinkedIn e Currículo

A "vitrine" é tudo o que um recrutador vê antes de falar com a pessoa. Para quem não tem experiência profissional, ela é o que decide se a pessoa passa da triagem.

Um recrutador costuma gastar poucos segundos na primeira olhada. Por isso, o mais importante é **clareza**: deixar óbvio o que a pessoa sabe fazer e onde estão as provas disso.

Arquivo complementar: `modelos-vitrine.md` — modelos prontos de README de projeto, README de perfil e currículo, para preencher com os dados da pessoa.

## Índice
1. GitHub
2. LinkedIn
3. Currículo
4. Antes e depois: reescrevendo frases fracas
5. Currículo adaptado para cada vaga
6. Nota da vitrine
7. Portfólio pessoal (site próprio)

## GitHub

**O que fazer**
- **Fixar (pin) os 2 a 4 melhores projetos** no perfil. O resto pode existir, mas não deve competir com os melhores.
- **README de perfil** (repositório com o mesmo nome do usuário): uma apresentação curta — quem é, o que estuda, área de interesse, tecnologias, como contatar. Sem exageros de badges e animações.
- **README em cada projeto fixado**, com: o que o projeto faz e por quê; tecnologias; como rodar localmente; principais endpoints ou funcionalidades (prints ou GIF ajudam); o que a pessoa aprendeu ou faria diferente.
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
- **Sobre**: 3 a 5 frases — o que estuda, o que já construiu, o que busca.
- **Projetos** na seção de projetos (ou em destaque), com link do GitHub.
- **Formação** com previsão de conclusão — recrutadores de estágio filtram por isso.
- **Ativar "Open to Work"** (pode ser visível só para recrutadores).
- **Localização correta**, porque muitas buscas filtram por cidade.

Publicar conteúdo sobre o que está aprendendo e conectar-se com pessoas da área ajuda, mas é opcional. Não deixe isso substituir projetos e candidaturas.

## Currículo

- **Uma página.** Para estágio, não existe motivo para mais.
- **Ordem sugerida**: contato (e-mail, telefone, cidade, LinkedIn, GitHub) → resumo de 2 linhas → formação → projetos → habilidades técnicas → experiências (se houver, inclusive fora de TI) → idiomas.
- **Projetos são a experiência de quem não tem experiência.** Para cada um: nome, tecnologias e 1 a 2 linhas sobre o que faz e qual desafio resolveu.
- **Seja honesto nos níveis de conhecimento.** Listar 15 tecnologias que a pessoa viu uma vez gera perguntas que ela não sabe responder na entrevista.
- **Formato simples** (sem colunas complicadas, ícones ou gráficos de habilidade em "barrinhas"), porque muitos sistemas de triagem (ATS), como os da Gupy, leem mal layouts elaborados. Exporte em PDF.
- **Adapte as palavras-chave para cada vaga**: se a vaga diz "APIs REST" e "PostgreSQL" e a pessoa sabe isso, essas palavras precisam aparecer.
- Dados pessoais como RG, CPF, estado civil e foto **não são necessários**.

Experiências fora de TI (atendimento, monitoria, trabalho voluntário, projetos da faculdade) contam: mostram responsabilidade e habilidades interpessoais.

## Antes e depois: reescrevendo frases fracas

A diferença entre uma vitrine fraca e uma forte costuma estar nas frases. Uma frase forte diz **o quê** (o que foi construído), **com o quê** (tecnologias) e **qual o resultado ou desafio** (o que torna aquilo interessante). Use estes exemplos para mostrar à pessoa o padrão — e depois reescreva as frases *dela*, com os dados reais dela.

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

## Currículo adaptado para cada vaga

Um mesmo currículo enviado para todas as vagas perde pontos na triagem. Quando a pessoa decidir se candidatar a uma vaga (normalmente depois de uma análise de vaga com `/mentor-vaga`), ofereça gerar uma versão adaptada:

1. **Parta do currículo base** da pessoa (peça o arquivo ou o texto se ainda não tiver).
2. **Extraia da vaga as palavras-chave** importantes: tecnologias, conceitos ("APIs REST", "testes unitários", "metodologias ágeis") e responsabilidades.
3. **Ajuste o currículo:**
   - Use **os mesmos termos da vaga** quando a pessoa realmente tiver aquela habilidade (se a vaga diz "PostgreSQL" e o currículo diz "banco de dados", troque).
   - **Reordene os projetos** para que o mais relevante para a vaga venha primeiro.
   - **Ajuste o resumo** para mencionar a área e as tecnologias da vaga.
   - Destaque, em cada projeto, as partes que conversam com a vaga.
4. **Nunca acrescente habilidades que a pessoa não tem.** Se a vaga pede algo que falta, isso vai para o plano como lacuna (e para a análise da vaga), não para o currículo. Além de antiético, isso vira uma pergunta sem resposta na entrevista.
5. **Mostre o que mudou** em uma lista curta, para a pessoa revisar antes de enviar.
6. **Salve, se for possível**, como arquivo separado ao lado do plano (ex.: `curriculos/curriculo-<empresa>.md`), para não sobrescrever o currículo base. A pessoa exporta em PDF depois.

Para vagas muito parecidas entre si, não é preciso uma versão para cada uma: uma versão por "tipo de vaga" (ex.: "backend Java" e "backend Node") costuma bastar.

## Nota da vitrine

Uma nota de 0 a 10 para cada parte da vitrine ajuda a pessoa a ver a evolução e a saber o que fazer para melhorar. Avalie quando a pessoa pedir uma revisão (`/mentor-github`, `/mentor-curriculo`, `/mentor-linkedin`) ou na fase 3. Só dê nota para o que você realmente conseguiu ver; se não conseguir abrir um link, peça para a pessoa colar o conteúdo.

Para cada parte, cada critério vale de 0 a 2 pontos (0 = ausente, 1 = parcial, 2 = bom). Some os 5 critérios para chegar à nota.

**GitHub**
1. Projetos fixados (2 a 4) relevantes para a área
2. README completo nos projetos fixados (o que é, como rodar, tecnologias, decisões)
3. Qualidade do código e organização dos projetos principais
4. Histórico de commits (pequenos, descritivos, ao longo do tempo)
5. README de perfil claro e pelo menos um projeto no ar (deploy)

**LinkedIn**
1. Título com área, stack e objetivo
2. "Sobre" claro e específico
3. Projetos em destaque com links
4. Formação com previsão de conclusão; localização e "Open to Work" corretos
5. Foto e perfil completos (habilidades, idiomas)

**Currículo**
1. Uma página, formato simples e legível por ATS
2. Projetos descritos com o quê, com quê e resultado/desafio
3. Habilidades honestas e focadas
4. Contato completo (e-mail, telefone, cidade, LinkedIn, GitHub) e sem dados desnecessários
5. Escrita sem erros e com verbos de ação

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
