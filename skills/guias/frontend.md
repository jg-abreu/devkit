# Guia de frontend para estágio

Revisado em: 2026-12-05
Fontes: [roadmap.sh](https://roadmap.sh/frontend) (roadmap de frontend e os [projetos para iniciantes](https://roadmap.sh/frontend/projects)) e [techguide.sh](https://techguide.sh/) (Alura, nível 1 dos guias de Front-end e React), adaptados a estágio no Brasil.

Para estágio, a empresa procura potencial: base sólida em HTML, CSS e JavaScript, um framework usado em projeto de verdade e a vontade de aprender. Ninguém espera que o estagiário monte a arquitetura de um app grande. O que encanta é a pessoa explicar as próprias decisões ("separei o formulário num componente porque ele aparece em duas telas") e entregar uma tela que funciona no celular.

## 1. O essencial para estágio

As duas listas seguem as fases do briefing, mas o que manda é o que falta: quem já está na Vitrine (tem um projeto, mesmo que só em HTML e CSS) e ainda não fez os itens da Base termina a Base antes de passar para a lista da Vitrine. A fase continua saindo dos critérios do briefing (projetos e currículo); o checklist do fim da seção só mostra o que falta.

### Fase Base: o que vem antes do primeiro app em React

Em ordem, aprendendo com um projeto pequeno já começado (uma página em HTML e CSS serve), sem esperar saber tudo:

1. **HTML semântico e CSS:** as tags certas para cada coisa (`header`, `nav`, `main`, `button`, `label`), formulários, box model, Flexbox e Grid, e layout responsivo (mobile first, media queries). Treinar reproduzindo páginas simples até montar o layout sem travar.
2. **Terminal e Git:** navegar entre pastas, rodar o projeto e ler a mensagem de erro; commit, branch, push e pull request no dia a dia, mesmo sozinha: abrir PR da própria branch para a `main` deixa o GitHub com cara de quem já trabalha do jeito profissional.
3. **JavaScript:** variáveis, condicionais, laços, funções, arrays e objetos (com `map`, `filter` e `reduce`), módulos e a sintaxe moderna (arrow function, desestruturação, template string). Depois, o DOM: selecionar elementos, ouvir eventos e mudar a página.
4. **JavaScript assíncrono e APIs:** o básico de HTTP (métodos, status, JSON), `fetch` com `async/await` e Promises, e os três estados de toda tela que busca dados: carregando, erro e pronto. Consumir uma API pública (CEP, clima, filmes).
5. **React:** componentes, props, estado (`useState`), efeitos (`useEffect`), listas com `key` e formulários controlados. Criar o projeto com Vite e usar o npm.
6. **Colocar no ar:** publicar o site num serviço gratuito e pôr o link no README. No frontend isso é rápido, e o recrutador testa pelo link.

### Fase Vitrine: o que faz o projeto se destacar

Em ordem de prioridade:

1. **TypeScript no React:** tipar props, estado e as respostas da API.
2. **Rotas e organização:** várias telas com React Router, componentes pequenos e reaproveitáveis, pastas com critério.
3. **Acessibilidade básica:** HTML semântico, `alt` nas imagens, `label` nos campos, contraste suficiente e tudo usável só com o teclado. Conferir com o Lighthouse do navegador.
4. **Reproduzir um layout do Figma:** ler medidas, espaçamentos, cores e fontes, exportar imagens e chegar perto do design em todos os tamanhos de tela. Muitas vagas pedem exatamente isso.
5. **Testes de componente:** Vitest ou Jest com Testing Library, testando o que o usuário vê e faz (o botão aparece, o erro aparece quando a API falha).
6. **API de verdade, bem tratada:** estados de carregando, erro e lista vazia; a URL da API em variável de ambiente. No frontend nada é segredo: chave que não pode vazar fica no backend.

**Diferencial, se sobrar tempo:** Tailwind CSS (só depois de dominar o CSS puro: o avaliador desconfia de quem não sabe CSS), Next.js, CI rodando os testes a cada push, performance (Lighthouse, imagens otimizadas) e SEO básico.

**Pode esperar:** gerenciador de estado global (Redux, Zustand), testes end-to-end (Cypress, Playwright), micro frontends, design system próprio e criar o design do zero (é da área de UX). Iniciante que pula para isso antes de fazer um app simples bem feito perde tempo: para estágio, um app pequeno, responsivo, acessível e no ar vale mais que um projeto ambicioso pela metade.

### Como saber em que focar

Pergunte na prática, não "você sabe X?". Ela "consegue sozinha", "consegue consultando" (normal: todo dev consulta documentação) ou "ainda não":

- Monta uma página com cabeçalho, menu, cards e rodapé que se ajusta ao celular, só com HTML e CSS?
- Explica quando usa Flexbox e quando usa Grid?
- Resolve um exercício simples de lógica em JavaScript (palíndromo, contar palavras) em até uns 20 minutos?
- Transforma uma lista de objetos com `map`, `filter` e `reduce`, sem tutorial?
- Busca dados de uma API com `fetch` e mostra carregando, erro e o resultado?
- Cria uma branch, faz commit, abre um pull request e resolve um conflito simples?
- Cria do zero um app em React com dois componentes que conversam por props e estado?
- Publica o projeto e manda o link para alguém testar no celular?

Cada "ainda não" é um item da Base para trabalhar; "consultando" não precisa de passo próprio. Sem nenhum "ainda não", o foco passa para a lista da Vitrine.

## 2. Stacks

HTML, CSS e JavaScript são a base de todas: quem aprende bem um framework troca depois sem recomeçar do zero. Sem nenhuma pista, o caminho é **React**, que aparece na maior parte das vagas de estágio em frontend. O importante é escolher um e ir fundo, em vez de ficar trocando.

| Stack | Onde costuma aparecer | Ferramentas e testes | O que cai em entrevista |
|---|---|---|---|
| **React** (com Vite; Next.js como diferencial) | startups, produto digital, agências, grandes empresas | React Router; Vitest ou Jest com Testing Library | hooks (`useState`, `useEffect`), props e estado, re-renderização, `key` em listas |
| **Angular** | bancos, seguradoras, grandes empresas, consultorias | já vem com TypeScript, rotas e formulários; Jasmine/Karma ou Jest | componentes e módulos, serviços e injeção de dependência, RxJS e Observables |
| **Vue** (Nuxt como diferencial) | empresas pequenas e médias, agências | Vue Router; Vitest | reatividade, diretivas (`v-if`, `v-for`), Composition API |
| **HTML, CSS e JavaScript puro** (às vezes com WordPress ou jQuery) | agências e sites institucionais, muitas vezes manutenção | — | semântica, CSS, DOM e eventos |

**Como escolher**, nesta ordem:

1. **O que ela já sabe:** trocar de framework custa caro. Se já está avançada num, continua nele.
2. **O que as vagas pedem:** olhar 20 a 30 vagas de estágio em frontend na cidade dela (ou remotas) e contar os frameworks. Vale mais que a tabela acima.
3. **O que a faculdade usa**, se for um da tabela.
4. **Sem nenhuma das três pistas:** React. Angular se ela mira banco, seguradora ou empresa grande.

Prazo curto (estágio obrigatório em poucos meses): não troca de framework, aprofunda o que sabe.

**A ordem dentro da stack** segue a seção 1: HTML e CSS → JavaScript → assíncrono e APIs → framework → publicar → TypeScript → rotas → acessibilidade → layout do Figma → testes. Tailwind e Next.js, se sobrar tempo.

**Comum a todas:**
- **TypeScript** vem depois do JavaScript, não no lugar dele. No Angular, já vem junto desde o começo.
- **CSS:** primeiro o puro; depois Tailwind (o mais pedido) ou Sass. Bootstrap aparece em projeto antigo.
- **Deploy:** serviços com plano gratuito (Vercel, Netlify, GitHub Pages). Os planos mudam: confira se ainda existem e quais os limites.
- **CI (diferencial):** GitHub Actions rodando os testes a cada push, gratuito em repositório público.

## 3. Projetos

Prefira um problema real, de preferência da vida da pessoa (o cardápio da lanchonete do bairro, o site do salão da tia, a tabela do campeonato com os amigos), a um clone genérico: rende mais motivação e uma história melhor na entrevista. Dois ou três projetos bem feitos bastam; dez de tutorial não impressionam ninguém. As listas abaixo são um cardápio: um projeto de cada nível já cobre o caminho.

Ao propor um projeto, combine o **escopo mínimo** (o que precisa estar pronto para contar como entregue) e deixe os extras para depois. Projeto simples entregue vale mais que projeto grande inacabado.

**Todo projeto:** repositório público com README, link do projeto no ar, um print e commits pequenos, com mensagem clara. **Toda tela**, além disso: funciona no celular e no computador. A partir da Vitrine, também acessível pelo teclado e com os estados de carregando e erro.

### Primeiro projeto: uma página em HTML e CSS

Já na primeira semana, sem JavaScript, para praticar enquanto ela estuda o resto da lista da Base:

- **Página de um negócio real** (a lanchonete, o salão): cabeçalho, serviços em cards, horários, mapa e contato, responsiva. *Mostra:* HTML semântico, Flexbox ou Grid, mobile first.
- **Currículo em uma página:** o currículo dela em HTML e CSS, que depois vira o portfólio. *Mostra:* semântica, tipografia, layout.

### Primeiro JavaScript (antes do React)

- **Lista de tarefas com JavaScript puro:** adicionar, marcar e apagar, guardando no `localStorage`. *Mostra:* DOM, eventos, arrays.
- **Busca de CEP ou clima:** um campo, um botão e o resultado de uma API pública, com mensagem de erro para CEP inválido e "carregando" enquanto espera. *Mostra:* `fetch`, `async/await`, os três estados.

### Primeiro app em React (fecha a lista da Base)

- **Catálogo de filmes ou livros:** busca numa API pública, lista com cards, página de detalhes e lista de favoritos guardada no `localStorage`. Regras: busca vazia não chama a API; sem resultado mostra "nada encontrado". *Mostra:* componentes, props, estado, efeitos, consumo de API. Variação com o mesmo esqueleto: cardápio da lanchonete com carrinho.

### App completo (lista da Vitrine)

Em TypeScript, com rotas, testes dos componentes principais, acessível pelo teclado e no ar:

- **Painel de finanças pessoais:** receitas e despesas por categoria, filtro por mês, gráfico do mês e formulário com validação. Regras: valor negativo ou vazio não entra; dinheiro somado em centavos, nunca com `float` solto. *Mostra:* formulários, estado mais complexo, gráficos, testes de regra.
- **Layout do Figma em app de verdade:** escolher um layout pronto da comunidade do Figma (com crédito) e reproduzir, responsivo, ligado a uma API. *Mostra:* exatamente o que muitas vagas pedem: transformar design em tela.
- **Front de uma API de verdade:** se ela (ou um colega de backend) tem uma API, fazer o front com login, rotas protegidas e tratamento de erro 401. *Mostra:* integração real com backend, token, CORS.

### Evoluir em vez de começar outro

Um projeto profundo impressiona mais que vários rasos. Depois do primeiro projeto da Vitrine, evolua o melhor, nesta ordem:

1. O que falta da lista da Vitrine (seção 1), como TypeScript, acessibilidade, testes, estados de carregando e erro.
2. Uma seção "Decisões técnicas" no README, explicando por que escolheu cada tecnologia e o que faria diferente. É o roteiro dela na entrevista.
3. Nota boa no Lighthouse (performance e acessibilidade), com o print no README.
4. Os diferenciais: Tailwind, Next.js e CI.

### O que o avaliador olha

- **No ar:** dá para abrir pelo link do README, sem instalar nada?
- **No celular:** a tela se ajusta, nada estoura nem fica cortado?
- **README:** em um minuto dá para entender o que é, com o que foi feito e como rodar? Tem print?
- **Estados:** o que aparece enquanto carrega, quando a API falha e quando a lista está vazia?
- **Acessibilidade:** dá para usar só com o teclado? As imagens têm `alt`, os campos têm `label`?
- **Organização:** componentes pequenos, nomes claros, nenhum `console.log` esquecido nem código comentado.
- **Testes:** existem e cobrem o que o usuário faz?
- **Commits:** pequenos e com mensagem clara mostram que ela usa Git de verdade.

## 4. Palavras-chave

As vagas brasileiras misturam português e inglês: no currículo, use o termo que aparece nas vagas (ex.: "design responsivo", "consumo de APIs REST"). Só entra o que a pessoa realmente usou, e framework que ela não usou não entra só para pontuar.

**Alto valor**
- **Fundamentos:** HTML5, CSS3, JavaScript, Git, GitHub, Design responsivo, Consumo de APIs REST, JSON, Lógica de programação.
- **Framework e linguagem da stack dela:** React; Angular; Vue.js; TypeScript.

**Médio valor**
- **CSS e layout:** Flexbox, CSS Grid, Tailwind CSS, Sass, Bootstrap, Figma.
- **Ferramentas da stack dela:** React Router, Hooks, Next.js, RxJS, Vite, npm; testes (Jest, Vitest, Testing Library, Jasmine).
- **Qualidade:** Acessibilidade (WCAG), testes unitários, SEO, Lighthouse, performance web.
- **Diferenciais:** GitHub Actions, CI/CD, deploy (Vercel, Netlify).
- **Do "pode esperar" da seção 1, se ela já usou:** Redux, Cypress, Playwright.
- **Trabalho em equipe:** Scrum, metodologias ágeis.

## 5. Entrevista

O entrevistador quer ver **entendimento**, não definição decorada: a pessoa explica com as próprias palavras e, de preferência, com um exemplo dos projetos dela. "Não sei, mas imagino que seja..." com um raciocínio razoável é uma boa resposta.

Cada item abaixo é um tema: faça a pergunta com as suas palavras ("quando você usa Grid em vez de Flexbox?"). As respostas servem para você avaliar, não para ela decorar. Os grupos seguem a ordem da seção 1 (primeiro o que é da Base, depois o da Vitrine e, por último, o que vai além), e em cada grupo os temas vão do mais básico ao mais avançado.

As perguntas próprias de cada framework (RxJS no Angular, diretivas no Vue...) estão na coluna "O que cai em entrevista" da seção 2.

### Perguntas sobre os projetos dela (as mais importantes)

Quase sempre aparecem, e ela pode se preparar 100%. Use os projetos reais dela. A preparação é a seção "Decisões técnicas" do README (seção 3); se ela ainda não tem, escrever essa seção é o primeiro passo:

- Me mostra o projeto e explica como ele está organizado.
- Por que esse framework e essas bibliotecas?
- Qual foi a parte mais difícil e como você resolveu?
- Como fica no celular? E se a API cair?
- Como você testou?
- O que você faria diferente se começasse de novo?

### HTML e CSS

- **HTML semântico:** usar a tag que diz o que a coisa é (`button` para botão, `nav` para menu); ajuda acessibilidade, SEO e quem lê o código.
- **Box model:** conteúdo, padding, borda e margem; `box-sizing: border-box` faz a largura incluir padding e borda.
- **Flexbox e Grid:** Flexbox organiza numa direção (uma linha de botões); Grid organiza em linhas e colunas ao mesmo tempo (o layout da página).
- **Responsivo e mobile first:** começar pelo celular e ir acrescentando com media queries para telas maiores.
- **Unidades:** `px` é fixo; `rem` acompanha a fonte da página (bom para acessibilidade); `%` e `vw`/`vh` acompanham o espaço disponível.
- **Position:** `relative`, `absolute`, `fixed` e `sticky`, com um exemplo de cada (o menu que gruda no topo é `sticky`).
- **Especificidade:** quando duas regras brigam, ganha a mais específica (id > classe > tag); `!important` é último recurso.

### JavaScript

- **`let`, `const` e `var`:** `const` não deixa reatribuir, `let` deixa; os dois valem só no bloco. `var` é antigo e vaza do bloco.
- **`==` e `===`:** `===` compara valor e tipo; `==` converte antes e surpreende (`"0" == 0` é `true`).
- **`map`, `filter` e `reduce`:** transformar cada item, ficar com alguns, juntar tudo num valor.
- **Eventos e delegação:** ouvir o clique no elemento pai para tratar vários filhos (útil em listas que mudam).
- **Assíncrono:** o código não para enquanto espera a rede; Promise é a promessa de um valor futuro, e `async/await` deixa isso com cara de código em sequência.
- **Event loop:** o JavaScript faz uma coisa por vez; o que é assíncrono espera numa fila e roda quando a pilha esvazia.
- **Closure:** a função lembra as variáveis de onde foi criada, mesmo depois que aquele código terminou.

### Navegador e HTTP

- **O que acontece ao digitar uma URL:** DNS resolve o IP, conexão (e TLS no HTTPS), requisição HTTP, o servidor responde, o navegador monta o HTML, o CSS e roda o JavaScript.
- **Status HTTP:** 200, 201, 400, 401, 403, 404 e 500, e o que a tela mostra em cada caso.
- **CORS:** o navegador bloqueia chamada para outra origem, a menos que o servidor autorize. Quem resolve é o backend.
- **`localStorage`, `sessionStorage` e cookie:** o primeiro fica até apagar; o segundo some ao fechar a aba; o cookie vai junto em toda requisição para o servidor. Nada sensível no `localStorage`.

### React

- **Componente, props e estado:** componente é uma função que devolve a tela; props vêm de fora (do pai) e não mudam ali dentro; estado é do componente e, quando muda, a tela atualiza.
- **Por que `key` em listas:** para o React saber qual item é qual quando a lista muda. Índice como `key` dá problema em lista que reordena.
- **`useEffect`:** para efeitos fora da renderização (buscar dados, ouvir eventos); o array de dependências diz quando roda de novo; a função de limpeza desfaz o efeito.
- **Formulário controlado:** o valor do campo mora no estado, e cada digitação atualiza o estado.
- **Levantar o estado e Context:** dois componentes que precisam do mesmo dado guardam o estado no pai comum; Context evita passar a prop por muitos níveis.
- **Por que o componente renderizou de novo:** mudou o estado, as props ou o pai renderizou. Saber explicar ajuda a achar lentidão.
- **Virtual DOM:** o React compara a tela nova com a anterior e muda no navegador só o que mudou.

### TypeScript

- **Por que usar:** pega erro de tipo antes de rodar, e o editor ajuda a completar o código.
- **`interface` e `type`:** os dois descrevem o formato de um objeto; para começar, tanto faz, desde que seja consistente.
- **`any`:** desliga a checagem; usar pouco, e `unknown` quando não se sabe o tipo.

### Acessibilidade e performance

- **Acessibilidade básica:** `alt` que descreve a imagem, `label` ligado ao campo, contraste, foco visível e tudo usável pelo teclado. ARIA só quando o HTML não resolve.
- **Como testar:** navegar só com o Tab, usar o Lighthouse e, se der, um leitor de tela.
- **Performance:** imagens no tamanho certo, carregamento sob demanda (lazy loading), menos JavaScript enviado. O Lighthouse mostra o que pesa.

### Testes e Git

- **Testing Library:** testa como o usuário usa (procura o botão pelo texto e clica), não os detalhes internos do componente.
- **Teste unitário e end-to-end:** unitário testa um componente ou função isolada; end-to-end abre o navegador e faz o caminho inteiro, como um usuário.
- **Conflito, pull request e code review:** abrir o arquivo, decidir o que fica, testar e fazer commit; no review, olhar se funciona, se dá para ler, se tem teste.

### Teste técnico

Muitos processos de estágio em frontend têm um desafio para fazer em casa: reproduzir um layout ou montar uma tela que consome uma API, em alguns dias. O que conta é o que o avaliador olha num projeto (seção 3): no ar, responsivo, README, estados de carregando e erro, organização. Entregar o escopo pedido bem feito vale mais que extras pela metade. Alguns processos têm também teste online de lógica em JavaScript: o treino é resolver exercícios fáceis com tempo marcado, até uns 20 minutos cada.
