---
name: referencias
description: Referências do devkit (plugin devkit) — regras de escrita sem cara de IA e palavras-chave de currículo por área. Use quando outro comando do devkit pedir uma destas referências.
user-invocable: false
---

# Referências do devkit

Arquivos que os comandos do devkit leem quando precisam. Leia só o que o comando pedir.

| Arquivo | O que tem | Quem usa |
|---|---|---|
| `escrita.md` | as regras para escrever sem cara de IA e sem inventar | todo comando que escreve texto para a pessoa |
| `palavras-chave/<área>.md` | termos de alto e médio valor para o ATS, por área (`backend`, `frontend`, `dados`) | currículo, LinkedIn, candidatura |

Os comandos leem pelo caminho `${CLAUDE_PLUGIN_ROOT}/skills/referencias/<arquivo>`; se esse caminho não funcionar, `../referencias/<arquivo>`, na pasta vizinha à do comando.

**Área sem arquivo de palavras-chave** (mobile, segurança, infraestrutura...): use o que você sabe das vagas dessa área no Brasil, no mesmo formato, e diga em uma linha que essa área ainda não tem lista revisada. Se a pessoa trouxer vagas reais, as palavras das vagas valem mais que a lista.
