# Modelo do Arquivo de Plano

Use esta estrutura para o `plano-de-carreira.md`. O arquivo é da pessoa, não um log técnico: escreva de forma que ela mesma consiga ler e editar. Atualize as seções no lugar (não duplique) e acrescente uma linha ao histórico a cada conversa — sempre, mesmo quando nenhuma outra seção mudou.

Seções que ainda não fazem sentido para a fase da pessoa (ex.: candidaturas na fase 1) podem ficar com "—" até serem usadas.

```markdown
# Plano de Carreira — <nome ou apelido, se a pessoa quiser>

_Última atualização: AAAA-MM-DD · Último relatório mensal: AAAA-MM-DD_

## Painel
| Indicador | Total | Este mês |
|---|---|---|
| Horas estudadas | <n> | <n> |
| Projetos prontos (no GitHub, com README) | <n> | <n> |
| Candidaturas enviadas | <n> | <n> |
| Testes técnicos feitos | <n> | <n> |
| Entrevistas feitas | <n> | <n> |

**Nota da vitrine** (0–10): GitHub <n> · LinkedIn <n> · Currículo <n> — _avaliada em AAAA-MM-DD_ (anterior: <n> · <n> · <n>)

## Objetivo
- **Vaga buscada:** estágio | júnior — <área, ex.: backend>
- **Tipo de empresa:** <ex.: banco/grande empresa, fintech, startup, agência, consultoria — ou "ainda não sei">
- **Modalidade e local:** <remoto / híbrido / presencial — cidade/UF>
- **Prazo desejado:** <ex.: começar até julho/2027, ou "sem prazo definido">

## Perfil
- **Formação:** <curso, instituição, semestre atual, previsão de formatura — ou "sem matrícula ativa">
- **Tempo disponível:** <horas por semana; outras obrigações relevantes>
- **Stack principal:** <linguagem e framework>
- **Conhecimentos:** <o que já domina> | **Lacunas:** <o que falta>
- **Links:** GitHub <url> · LinkedIn <url>
- **Currículo base:** <arquivo em uso em `~/.mentor-carreira/curriculos/atual/` — um por idioma, se houver; usado para anexar e adaptar>
- **Contato para formulários:** <e-mail, telefone e cidade, se a pessoa quiser deixar salvo aqui para o preenchimento de candidaturas; nunca CPF, RG ou dados bancários>
- **Estilo de mentoria:** gentil | equilibrado | linha dura

## Fase atual
**Fase <N> — <nome>.** <1 ou 2 frases explicando por que a pessoa está nessa fase.>

## Próximos passos (máx. 3)
- [ ] <passo concreto> — _por quê:_ <motivo em uma frase> — _até:_ <data>
- [ ] ...

## Repositórios
| Repositório | Nota | Revisado em | Principal pendência |
|---|---|---|---|
| <nome> | <0–10> | AAAA-MM-DD | <ex.: falta .env.example> |

## Rotina semanal (<N> horas/semana)
| Dia | Horário | Atividade |
|---|---|---|
| <ex.: terça> | <19h–21h> | <projeto> |
| <ex.: sexta> | — | folga |

## Concluído
- [x] <passo> (AAAA-MM-DD)

## Candidaturas
_Etapa onde mais trava: <ex.: teste online>_

| Data | Empresa | Vaga | Origem | Status | Observações |
|---|---|---|---|---|---|
| AAAA-MM-DD | <empresa> | <vaga> | <LinkedIn / Gupy / indicação...> | enviada | <ex.: atende 4 de 6 requisitos> |

Status possíveis: enviada · teste · entrevista · proposta · recusada · sem resposta (após 30 dias) · desisti.

## Empresas-alvo
| Empresa | Por que interessa | Tipo de vaga | Quando abre | Situação |
|---|---|---|---|---|
| <empresa> | <produto, stack, cultura> | <programa de estágio / vagas avulsas> | <ex.: costuma abrir em ago–set; ou "contínuo"> | <acompanhando / inscrito / encerrado> |

## Banco de histórias (para entrevistas)
### <Título curto da história — ex.: "Bug no projeto da faculdade">
- **Situação:** <contexto>
- **Tarefa:** <o que precisava ser feito>
- **Ação:** <o que *você* fez>
- **Resultado:** <o que aconteceu; números, se houver>
- **Serve para perguntas sobre:** <ex.: resolução de problemas, trabalho em equipe, pressão>

## Simulações de entrevista
| Data | Tipo | Clareza | Conteúdo | Exemplos | STAR | Comunicação | Foco de melhoria |
|---|---|---|---|---|---|---|---|
| AAAA-MM-DD | <técnica / comportamental / mista — empresa, se houver> | <1–5> | <1–5> | <1–5> | <1–5 ou —> | <1–5> | <o que treinar> |

## Relatórios mensais
### <Mês/AAAA>
- **Números do mês:** <horas, projetos, candidaturas, testes, entrevistas> (<comparação com o mês anterior>)
- **Principais avanços:** <...>
- **O que travou:** <...>
- **Foco do próximo mês:** <...>

## Histórico de conversas
- AAAA-MM-DD — <diagnóstico | revisão | check-in | relatório> — <1 linha: o que foi discutido e decidido; no check-in, horas estudadas e candidaturas enviadas na semana>
```

## Regras de manutenção

- **Painel:** atualize os números ao fim de cada conversa em que algo mudou. "Este mês" zera no primeiro relatório de cada mês (o valor anterior fica registrado no relatório).
- **Candidaturas:** quando a tabela passar de umas 30 linhas, mova as linhas encerradas (recusada, sem resposta, desisti) com mais de 2 meses para o arquivo `candidaturas-arquivadas.md` na pasta da mentoria (veja a estrutura no `SKILL.md`), para o plano continuar legível. Os totais do painel continuam contando tudo.
- **Empresas-alvo:** as datas de abertura de programas mudam de ano para ano. Registre como "costuma abrir em..." e, perto da data, sugira à pessoa confirmar no site da empresa.
- **Banco de histórias:** 3 a 5 histórias bem preparadas bastam. Prefira melhorar as existentes a acumular muitas.
- **Relatórios mensais:** mantenha os 6 mais recentes no plano; os mais antigos podem ser resumidos em uma linha cada.
- Ao mover um passo para "Concluído", registre a data. Se um passo foi abandonado ou trocado, apenas remova e mencione isso na linha do histórico.
