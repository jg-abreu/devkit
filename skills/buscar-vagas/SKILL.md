---
name: buscar-vagas
description: Atalho do Mentor de Carreira para Devs Iniciantes (plugin mentor) — busca vagas abertas, ordena as mais compatíveis com o seu perfil, entrega os links e ajuda a preencher as candidaturas que você aprovar. Use quando o usuário digitar /mentor:buscar-vagas.
disable-model-invocation: true
---

# /mentor:buscar-vagas

Este é um atalho da skill **mentor-carreira-dev**.

1. Leia o arquivo `${CLAUDE_PLUGIN_ROOT}/skills/mentor-carreira-dev/SKILL.md` (se esse caminho não funcionar, use `../mentor-carreira-dev/SKILL.md`, na pasta vizinha a esta, ou procure a skill `mentor-carreira-dev` entre as skills instaladas) e siga as instruções dele, incluindo ler o plano da pessoa e respeitar o nível de cobrança gravado lá. Os arquivos citados nele (`references/`) ficam na pasta dessa skill.
2. Em vez de começar pelo fluxo padrão, vá direto para esta ação: siga o fluxo de `references/busca-e-candidatura.md` — buscar vagas, descartar as incompatíveis, ordenar as restantes por compatibilidade, mostrar até 10 com os links e esperar a pessoa dizer quais aprova. Só depois disso, uma vaga por vez, ajude a preencher a candidatura, mostre o resumo e envie apenas com um "sim" explícito para aquela vaga.
3. Se esta ação precisar do plano e ele ainda não existir, explique isso em uma linha e ofereça fazer o diagnóstico primeiro.

Se a skill `mentor-carreira-dev` não for encontrada, avise a pessoa que o plugin `mentor` parece incompleto e que vale reinstalar.

Texto enviado junto com o atalho (pode estar vazio; pode trazer um recorte, como "só remoto" ou "só Java"): $ARGUMENTS
