# Modelos Prontos da Vitrine

Modelos para preencher com os dados reais da pessoa. Use como ponto de partida, não como fôrma: adapte as seções ao projeto e ao perfil, e corte o que não se aplica.

Regras ao preencher:
- **Use só informações verdadeiras** que a pessoa forneceu ou que estão no código/plano. Se faltar um dado, pergunte ou deixe um marcador claro (`[preencher: ...]`) — nunca invente números, tecnologias ou experiências.
- **Escreva no tom da pessoa**, em primeira pessoa quando fizer sentido. Um texto genérico demais soa como gerado automaticamente.
- **Entregue pronto para colar**: em bloco de código Markdown, ou salvo como arquivo se a pessoa preferir (ex.: `README.md` no projeto dela).
- **Conquistas no padrão XYZ** (veja `vitrine.md`): "realizei [X], conforme medido por [Y], ao fazer [Z]", com Y real.

## Índice
1. README de projeto (backend)
2. README de perfil do GitHub
3. Currículo de estágio/júnior
4. LinkedIn

---

## 1. README de projeto (backend)

~~~markdown
# <Nome do projeto>

<Uma ou duas frases: o que o projeto faz e para quem. Ex.: "API para agendamento de horários em barbearias, com controle de disponibilidade e cancelamento.">

🔗 **No ar:** <link do deploy, se houver> · 📄 **Documentação da API:** <link do Swagger, se houver>

## Destaques
<2 a 4 conquistas no padrão XYZ, com números ou evidências reais. Ex.:>
- <Garanti a estabilidade da API com 182 testes automatizados rodando a cada push, usando JUnit 5, Mockito e GitHub Actions>
- <Evitei agendamentos duplicados mesmo com requisições simultâneas, validando a sobreposição numa transação com restrição no banco>

## Funcionalidades
- <Funcionalidade 1 — ex.: cadastro e login com JWT>
- <Funcionalidade 2 — ex.: bloqueio de horários sobrepostos>
- <Funcionalidade 3>

## Tecnologias
<Linguagem e versão> · <Framework> · <Banco> · <ORM> · <Testes> · <Docker> · <CI>

## Como rodar localmente

**Pré-requisitos:** <ex.: Docker e Docker Compose>

```bash
git clone <url-do-repositorio>
cd <pasta>
cp .env.example .env
docker compose up
```

A API fica disponível em `http://localhost:<porta>`.

**Rodar os testes:** `<comando>`

## Principais endpoints
| Método | Rota | Descrição | Autenticação |
|---|---|---|---|
| POST | /auth/login | Faz login e devolve o token | Não |
| GET | /<recurso> | Lista <recurso> | Sim |

## Decisões técnicas
- **<Decisão>:** <por quê. Ex.: "Usei PostgreSQL porque os dados são relacionais e preciso de transações para evitar agendamentos duplicados.">
- **<Decisão>:** <por quê>

## O que aprendi e próximos passos
- <Uma dificuldade e como foi resolvida>
- <O que faria diferente ou o que ainda quer implementar>

<Se aplicável: "O frontend deste projeto foi gerado com IA / veio de um template; o foco do projeto é o backend.">
~~~

## 2. README de perfil do GitHub

Fica num repositório com o mesmo nome do usuário. Curto: a pessoa vai rolar até os projetos fixados logo abaixo.

```markdown
# Olá, eu sou <nome> 👋

Estudante de <curso> na <instituição> (<semestre>º semestre) e desenvolvedor(a) **<área — ex.: backend>**. Gosto de <o que gosta de construir — ex.: APIs e sistemas com regras de negócio de verdade>.

🔭 Atualmente: <o que está construindo ou estudando agora>
🎯 Buscando: <ex.: estágio em desenvolvimento backend — remoto ou em <cidade>>

**Tecnologias:** <as que realmente usa — ex.: Java · Spring Boot · PostgreSQL · Docker · Git>

📫 <LinkedIn> · <e-mail> · <portfólio, se houver>
```

Evite: dezenas de badges, estatísticas automáticas que ocupam a tela toda, listas de tecnologias que a pessoa só viu uma vez.

## 3. Currículo de estágio/júnior

Uma página, formato simples (texto em uma coluna, sem tabelas, ícones ou barras de habilidade), exportado em PDF. Os títulos de seção devem ser os convencionais, porque sistemas de triagem (ATS) procuram por eles.

```markdown
# <NOME COMPLETO>
<Cidade/UF> · <telefone> · <e-mail> · linkedin.com/in/<perfil> · github.com/<usuario>

## Resumo
<Duas linhas: o que estuda, área, principais tecnologias e o que busca. Ex.: "Estudante de Análise e Desenvolvimento de Sistemas (4º semestre) com foco em backend. Desenvolvo APIs REST em Java e Spring Boot com PostgreSQL, testes e Docker. Busco estágio em desenvolvimento backend.">

## Formação
**<Curso>** — <Instituição> · <início> – <previsão de conclusão: mês/ano>

## Projetos
**<Nome do projeto>** — <tecnologias principais> · <link>
- <Conquista no padrão XYZ: realizei [X], conforme medido por [Y], ao fazer [Z] — ex.: "Desenvolvi uma API de agendamento com 15 endpoints, sem horários sobrepostos, usando Spring Boot e transações no PostgreSQL">
- <Outra conquista XYZ, se for relevante — ex.: testes, deploy, CI>

**<Nome do projeto>** — <tecnologias> · <link>
- <...>

## Habilidades técnicas
**Linguagens:** <...> · **Frameworks:** <...> · **Banco de dados:** <...> · **Ferramentas:** <Git, Docker, ...>

## Experiência
**<Cargo>** — <Empresa ou organização> · <período>
- <Conquista no padrão XYZ, mesmo que fora de TI — ex.: "Mantive o caixa sem divergências em cerca de 50 atendimentos por dia, sendo o responsável pelo fechamento diário.">

## Idiomas
<Ex.: Inglês — leitura técnica avançada, conversação intermediária>
```

Ordem alternativa: se a pessoa tem experiência relevante em TI (estágio anterior, freelas, monitoria em programação), "Experiência" pode vir antes de "Projetos".

## 4. LinkedIn

O LinkedIn é editado campo a campo; entregue cada parte separada, pronta para colar.

**Título (headline)** — até uma linha:
```
<Estudante de [curso]> | <Desenvolvedor(a) [área] ([stack principal])> | <Em busca de estágio>
```

**Sobre** — 3 a 5 frases, em primeira pessoa:
```
Sou estudante de <curso> na <instituição> (<período>) e desenvolvo <área> com <stack>.
<Uma ou duas conquistas no padrão XYZ — ex.: "Construí um sistema de monitorias acadêmicas com 20 endpoints e 182 testes automatizados, no ar em servidor próprio com Docker e CI/CD.">
<O que gosta de construir ou o que está aprendendo agora.>
Estou buscando <estágio em [área]>, <modalidade e cidade>. <Convite: "Fique à vontade para me chamar aqui ou por <e-mail>.">
```

**Experiência** — para cada uma, 2 a 3 tópicos:
```
<Cargo> — <Empresa> (<vínculo: estágio, voluntário, freelancer...>)
• <Conquista XYZ>
• <Conquista XYZ>
```

**Projetos** (seção "Projetos" ou "Em destaque"):
```
<Nome do projeto> — <tecnologias principais>
<Uma frase sobre o que faz> + <1 ou 2 conquistas XYZ>
Link: <projeto no ar> · <repositório>
```

**Formação:** curso, instituição e **mês/ano de previsão de conclusão**.

**Habilidades:** as 5 a 10 que a pessoa realmente domina, com as principais (as da stack) fixadas no topo.
