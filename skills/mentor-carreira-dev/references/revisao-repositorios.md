# Revisão de Repositórios

Fluxo do `/mentor:vitrine` com o link de um repositório (ou com "repos"): revisar **cada repositório** da pessoa como um avaliador técnico faria antes de uma entrevista — README, código, testes, segurança e apresentação — e devolver uma nota por repositório com as correções em ordem de impacto.

A diferença para a revisão do perfil (`/mentor:vitrine` com o link do perfil): o perfil é avaliado **como um todo** (fixados, README de perfil, visão geral). Esta revisão entra **dentro de cada repositório**.

## Índice
1. Antes de começar
2. Escolher o que revisar
3. Coletar as informações
4. Avaliar (nota por repositório)
5. Apresentar o resultado
6. Corrigir junto com a pessoa
7. Registrar no plano

---

## 1. Antes de começar

1. **Leia o plano** para saber a área, a stack e o tipo de vaga. A revisão é feita com os olhos de quem contrata para *aquela* vaga (ex.: estágio backend Java).
2. **Descubra o usuário do GitHub** (está no plano; se não estiver, pergunte).
3. **Veja que ferramentas existem nesta sessão**, nesta ordem de preferência:
   - **GitHub CLI (`gh`) e `git`**: a forma mais completa — dá para listar repositórios, ler arquivos, ver os resultados do CI e clonar para inspecionar o código.
   - **Navegador** (Claude in Chrome ou o navegador do app): leia as páginas dos repositórios.
   - **Sem nenhum dos dois**: peça para a pessoa colar o README e a estrutura de pastas (ou o link, se você tiver acesso à web).
   Diga em uma linha como vai fazer.
4. **Clone sempre numa pasta temporária**, nunca dentro do projeto em que a pessoa está trabalhando, e só leia o código: não rode scripts, builds ou instaladores dos repositórios — inspecionar não precisa executar nada.

## 2. Escolher o que revisar

Se a pessoa indicou um repositório (`/mentor:vitrine github.com/<usuário>/tutoring-management-system`, ou `/mentor:vitrine repo tutoring-management-system`), revise só ele.

Se não indicou, liste os repositórios públicos e faça uma **triagem** antes de revisar:

| Tipo | O que fazer |
|---|---|
| **Fixados no perfil** e projetos principais da stack da vaga | Revisão completa (seções 3 e 4) |
| Projetos de curso ou tutorial | Revisão leve: só confira se o README dá o crédito ao curso e diz o que a pessoa acrescentou |
| Arquivados, forks sem alteração, repositórios de anotações/estudos | Não revise; só confira se estão claramente identificados (descrição ou aviso de arquivado) |

Mostre a triagem em uma tabela curta e revise primeiro os de revisão completa, **no máximo 4 por vez** — uma revisão profunda de muitos repositórios vira uma lista que ninguém lê.

## 3. Coletar as informações

Para cada repositório em revisão completa, colete:

**Apresentação**
- Descrição, tópicos (topics) e link do site/demo no "About" do repositório.
- README: o que o projeto faz e por quê, como rodar, tecnologias, decisões, destaques no padrão XYZ, link do projeto no ar, imagens ou GIF.
- Licença.

**Código** (leia a estrutura e uma amostra de arquivos — não precisa ler tudo)
- Organização em camadas ou módulos com responsabilidades claras (ex.: controller → service → repository).
- Tratamento de erros: status HTTP corretos e mensagens úteis, sem vazar detalhes internos.
- Validação de entrada.
- Nomes claros; nada de código morto ou comentado em massa.
- Para backend, use os critérios de `backend.md` (seção "O que avaliadores olham num projeto backend").

**Testes e CI**
- Existem testes? Cobrem as regras de negócio principais?
- Há CI (ex.: GitHub Actions)? O último resultado no ramo principal está verde?
- **Confira os números que a pessoa divulga** (currículo, LinkedIn, README) contra o que o repositório mostra — por exemplo, a contagem de testes no log do CI. Número que não bate vira pergunta difícil em entrevista.

**Segurança e configuração**
- Nenhum segredo commitado: procure arquivos `.env`, chaves, tokens, senhas em arquivos de configuração e no histórico recente.
- Existe um `.env.example` (ou equivalente) e o README explica as variáveis?
- Dependências muito desatualizadas ou com alertas de segurança conhecidos (se o GitHub mostrar).

**Histórico**
- Commits pequenos e com mensagens descritivas ao longo do tempo (não um único "first commit").
- Uso de ramos e pull requests é um bônus — mostra fluxo de trabalho real.

Se algo não puder ser verificado (ex.: sem acesso ao CI), diga isso em vez de supor.

## 4. Avaliar (nota por repositório)

Cada critério vale de 0 a 2 pontos (0 = ausente, 1 = parcial, 2 = bom). Some os 5 para a nota de 0 a 10.

1. **README e apresentação:** README completo (o que é, por quê, como rodar, tecnologias, decisões, destaques XYZ) e "About" preenchido (descrição, tópicos, link do projeto no ar).
2. **Código e organização:** estrutura clara, tratamento de erros e validação adequados para o nível da vaga.
3. **Testes e CI:** testes cobrindo as regras principais e CI verde no ramo principal.
4. **Segurança e configuração:** nenhum segredo exposto, configuração por variáveis de ambiente com exemplo documentado, roda seguindo o README.
5. **Histórico e coerência:** commits descritivos ao longo do tempo, e os números e descrições batem com o currículo, o LinkedIn e o README.

Ajuste a régua ao nível da vaga: para estágio, um projeto simples, bem organizado, testado e documentado tira 10. Não exija arquitetura de sistema distribuído.

**Segredo exposto é sempre a prioridade número 1**, acima de qualquer nota: oriente a pessoa a **revogar ou trocar a credencial imediatamente** (apagar do código não basta, porque ela continua no histórico e pode já ter sido copiada) e só depois limpar o histórico.

## 5. Apresentar o resultado

Para cada repositório revisado:

```
### <repositório> — <nota>/10
| Critério | Pontos | O que eu vi |
|---|---|---|
| ... | 2/2 | <evidência concreta: arquivo, número, trecho> |

**O que um avaliador vai elogiar:** <1 ou 2 pontos fortes, específicos>
**O que corrigir, por impacto:**
1. <correção mais importante> — <por quê> — <como, com o texto ou o arquivo pronto quando possível>
2. ...
**Pergunta provável na entrevista sobre este projeto:** <uma pergunta, para a pessoa se preparar>
```

Depois dos repositórios, uma linha de resumo: a nota de cada um e **a correção de maior impacto entre todos**. Evidência sempre concreta ("o log do CI mostra 182 testes"; "`application.yml` linha 12 tem a senha do banco") — nunca uma impressão genérica.

## 6. Corrigir junto com a pessoa

Ofereça fazer as correções que forem só de texto ou configuração (README, descrição, tópicos, `.env.example`). Regras:

- **Cada alteração em repositório público precisa de um "sim" da pessoa**, com a mudança mostrada antes.
- **Nunca envie direto para o ramo principal se o repositório exigir pull request** — e, na dúvida, prefira abrir um pull request: é reversível e a pessoa revisa antes do merge. O merge também precisa de um "sim".
- Correções de código (refatorar, adicionar testes) são aprendizado da pessoa: proponha o que fazer e por quê, mostre um exemplo se ela pedir, mas deixe o trabalho com ela — é isso que ela vai defender na entrevista.
- Mensagens de commit e títulos de pull request no padrão que o repositório já usa.

## 7. Registrar no plano

Atualize a seção "Repositórios" do plano (formato em `modelo-plano.md`) com a nota, a data e a principal pendência de cada repositório revisado, e acrescente a linha do histórico. Se a revisão revelar números diferentes dos que estão no currículo ou no LinkedIn, anote também como pendência da vitrine.
