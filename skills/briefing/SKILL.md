---
name: briefing
description: Briefing do devkit (plugin devkit) — monta o perfil de carreira de um dev a partir do currículo (ou de poucas perguntas) e o salva para as outras ferramentas usarem. Use quando o usuário digitar /devkit:briefing, pedir para montar ou atualizar o perfil, ou quiser começar a usar o devkit.
---

# /devkit:briefing

Este comando monta o `perfil.md`: quem a pessoa é, o que já fez e que vaga busca. As outras ferramentas do devkit leem o perfil para não perguntar tudo de novo. O briefing **não avalia nem melhora nada**: currículo, LinkedIn e GitHub têm os comandos deles.

Fale no idioma da pessoa (normalmente português do Brasil). Use o tom do campo "Tom" do `perfil.md`; se não houver, direto e acolhedor. Se ela pedir outro tom ("pode ser mais seco"), confirme em uma linha, use e grave no campo "Tom".

## 1. A pasta

O perfil fica numa pasta só da pessoa. Ache nesta ordem:

1. A pasta aberta nesta conversa, se tiver `perfil.md` ou `historico.md`.
2. `~/Documents/Carreira` (no Windows em português, `Documentos\Carreira`).

**Nunca grave dentro de um projeto de código** (uma pasta com `.git`, `package.json`, `pom.xml`, `requirements.txt` e afins). Se a pasta aberta for um projeto de código, use `Documentos\Carreira`.

**Se não achar nenhuma**, antes das perguntas, diga em uma linha que o devkit guarda o perfil numa pasta para as ferramentas lembrarem dela, e:

- **Com acesso aos arquivos** (Claude Code, ou um projeto do Claude Desktop ligado a uma pasta): pergunte se pode criar `Documentos\Carreira` e crie só depois do "sim". Na mesma mensagem, já peça o currículo (seção 3).
- **Sem acesso aos arquivos** (uma conversa sem pasta ligada): explique em poucos passos como ligar a pasta no Claude Desktop: criar a pasta `Carreira` dentro de `Documentos`; em Projetos, criar um projeto e, em Context, adicionar essa pasta (ou "+" → "Use an existing folder"); permitir que o Claude altere os arquivos. Depois diga que o briefing pode ser feito numa conversa desse projeto.
- **Se ela não quiser pasta,** faça o briefing mesmo assim, avise em uma linha que as ferramentas não vão lembrar dela na próxima conversa e, no fim, entregue o perfil na conversa.

## 2. Perfil que já existe

- **Perfil do devkit** (tem o bloco "O que busca"): não refaça o briefing. Mostre um resumo curto e pergunte o que mudou (emprego novo, projeto, cidade, o que busca). Atualize só isso. Se ela mandar um currículo novo, siga a seção 3 com ele e mostre só o que mudou. Refaça do zero só se ela pedir.
- **Perfil do Mentor de Carreira** (a versão anterior deste plugin: tem "Matrícula", "Fase" ou "Diagnóstico" e não tem "O que busca"): diga em uma linha que vai aproveitar o perfil antigo. Use o que ele tiver, mostre e pergunte só o que falta no formato novo (o modelo da seção 5, principalmente "O que busca" e as experiências). Regrave no formato novo: "Urgência" vira o "Prazo" de "O que busca"; "Matrícula" entra em "Formação"; "Tempo", "Vitrine", "Fase" e "Diagnóstico" saem (o número de candidaturas fica no `candidaturas.md`, se existir). Não apague nem mude o resto da pasta.

## 3. O currículo primeiro

**Currículo já na pasta** (em `curriculos/`, como o `base.md` do mentor): use esse e pergunte se está atualizado; não peça outro nem faça cópia.

Senão, peça o currículo em PDF, Word ou texto. Se ela não tiver, peça o PDF do LinkedIn (no perfil, "Mais" → "Salvar em PDF").

- **Com o arquivo:** tire dele tudo o que der para os campos do perfil (seção 5). Mostre o que tirou, em poucas linhas, e pergunte **numa mensagem só** o que faltar: quase sempre o bloco "O que busca", às vezes cidade, contato ou idiomas.
- **Sem nenhum dos dois:** pergunte em **2 blocos curtos**, um por mensagem:
  - **Bloco 1:** nome completo; o que faz hoje (estuda, trabalha, em que cargo); formação (curso, instituição, semestre ou ano de conclusão); experiências em tecnologia (empresa, cargo, período e o que fez); projetos próprios.
  - **Bloco 2:** stack (linguagens, frameworks, ferramentas); links (LinkedIn, GitHub, portfólio); cidade, e-mail e telefone; idiomas; o bloco "O que busca".
- **Links que ela mandar:** abra se puder, só para preencher o que faltar. Não revise: isso é do `/devkit:linkedin` e do `/devkit:github`. Se não conseguir abrir, siga com o que ela contou.

**O bloco "O que busca":** nível e cargo (estágio, júnior, pleno, sênior, staff ou principal, ou gestão: tech lead, engineering manager, head; pode ser mais de um, como "EM ou staff"; "desenvolvedor backend"), área técnica (backend, frontend, dados, mobile...), modalidade (presencial, híbrido, remoto) e cidades, regime (estágio, CLT, PJ, tanto faz), prazo (quando quer começar, ou "sem prazo") e se está empregada hoje (muda o tom das candidaturas e das mensagens). Se estiver empregada (ou PJ com contratos), pergunte na mesma linha se a busca é com discrição; a resposta vai para as Observações.

Regras:
- **Não pergunte o que o currículo já diz.** Confirme no resumo.
- **O que não pode ser citado:** junto com o "O que busca", pergunte em uma linha se há algo que ela não pode citar (clientes de consultoria, projetos sob contrato de confidencialidade). A resposta vai para as Observações e vale para todas as ferramentas.
- **Pretensão salarial:** não pergunte. Se ela disser um valor, não grave no perfil: vai para o `dados-candidatura.md`, na seção "Pretensão salarial", com o regime (CLT por mês; PJ por mês ou por hora), no modelo do `/devkit:candidatar` (`${CLAUDE_PLUGIN_ROOT}/skills/candidatar/SKILL.md`, seção 7; se esse caminho não funcionar, `../candidatar/SKILL.md`). Grave com o "ok" do perfil.
- **"Não sei" é resposta.** Registre como "não sabe" e siga.
- **Nunca invente nem melhore** o que veio do currículo: os fatos são os de lá. Melhorar é com o `/devkit:curriculo`. O perfil é em português, mesmo com o currículo em inglês (traduza os fatos, sem mudá-los), e guarda os fatos, não o texto inteiro: em carreira longa, uma ou duas linhas por experiência bastam.
- **Estágio sem matrícula:** se ela busca estágio e não está matriculada, avise em uma linha que estágio exige matrícula (Lei 11.788/2008) e que vale buscar vaga júnior ou de trainee, ou entrar num curso. Não barre.

## 4. Confirmar e gravar

1. Mostre o perfil em poucas linhas (se você já mostrou o que tirou do currículo, mostre só o que entrou depois) e pergunte se está certo. Corrija o que ela apontar.
2. Com o "ok", grave na pasta:
   - o `perfil.md` (modelo abaixo);
   - o currículo que ela mandou nesta conversa, como está, em `curriculos/original.<pdf|docx|md>` (se já existir um `original`, guarde o novo com a data: `original-AAAA-MM-DD.<ext>`);
   - uma linha no fim do `historico.md` (crie se não existir): `AAAA-MM-DD — briefing — perfil criado` (ou `perfil atualizado: <o que mudou>`; ou `perfil migrado do mentor`).
3. Sem pasta: entregue o `perfil.md` completo na conversa.

## 5. Modelo do `perfil.md`

```markdown
# Perfil

Atualizado em: AAAA-MM-DD
Nome: <nome completo>
Tom: direto e acolhedor

## Contato
- E-mail:
- Telefone:
- Cidade:
- LinkedIn:
- GitHub:
- Portfólio:

## O que busca
- Nível e cargo:
- Área:
- Modalidade e cidades:
- Regime:
- Prazo: <quando quer começar | sem prazo>
- Situação hoje: <empregada em X | PJ com contratos em X e Y | estudando | buscando a primeira vaga | ...>

## Formação
- <curso — instituição — período ou previsão>

## Experiências
- <cargo — empresa — período>
  - <os fatos: o que fez, com que tecnologia, o resultado; uma linha cada>

## Projetos
- <nome — link>: <o que é, como está no currículo>

## Stack
<linguagens, frameworks, bancos, ferramentas>

## Idiomas
<idioma — nível>

## Cursos e certificados
<se houver>

## Palestras, publicações e open source
<palestra — evento — ano; artigo — link; projeto open source — link e o papel dela; patente, prêmio; se houver>

## Observações
<o que ela contou e importa para as ferramentas, sem campo acima: "busca com discrição, está empregada">
```

Seção sem conteúdo fica com "—". O resumo do currículo e o que for só de formatação não entram: ficam no arquivo do currículo.

## 6. Para fechar

Termine com uma frase curta dizendo onde salvou (o perfil e, se houver, a cópia do currículo) e a lista das ferramentas, uma linha cada:

- `/devkit:curriculo` — avalia, otimiza ou adapta o currículo para uma vaga.
- `/devkit:linkedin` — revisa e escreve o perfil do LinkedIn.
- `/devkit:github` — revisa o perfil e os repositórios do GitHub.
- `/devkit:post` — escreve um post para o LinkedIn e publica com o seu "sim".
- `/devkit:candidatar` — busca vagas e se candidata com o seu "sim".
- `/devkit:mensagem` — escreve mensagens para recrutadores e contatos.

E uma frase: "É só escolher." Não recomende uma ferramenta e não comece outra: a escolha é dela.
