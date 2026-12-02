# Perguntas Técnicas Comuns em Entrevistas de Backend

Perguntas que aparecem com frequência em entrevistas de estágio e júnior. Use para:
- **Simular entrevistas técnicas** (`/mentor:entrevista`): faça uma pergunta por vez, deixe a pessoa responder com as próprias palavras e só depois comente.
- **Identificar lacunas**: se ela não souber responder, isso vira um item de estudo no plano.

O que o entrevistador quer ver não é uma definição decorada, e sim **entendimento**: a pessoa explica com as próprias palavras e, de preferência, dá um exemplo dos projetos dela. Ao dar feedback, valorize isso mais do que a precisão do vocabulário. "Não sei, mas imagino que seja..." com um raciocínio razoável é uma resposta boa.

As respostas abaixo são guias curtos para você avaliar; não são para a pessoa decorar.

## Índice
1. HTTP e APIs
2. Banco de dados
3. Autenticação e segurança
4. Orientação a objetos e boas práticas
5. Git e trabalho em equipe
6. Arquitetura (nível júnior)
7. Perguntas sobre os projetos da pessoa

---

## 1. HTTP e APIs
- **O que é uma API REST?** Interface que expõe recursos por URLs, usando os métodos HTTP para as operações, sem estado entre requisições.
- **Diferença entre PUT e PATCH?** PUT substitui o recurso inteiro; PATCH altera só os campos enviados.
- **O que significa um método ser idempotente? Quais são?** Repetir a requisição tem o mesmo efeito que fazer uma vez. GET, PUT e DELETE são; POST normalmente não.
- **Diferença entre 401 e 403?** 401: não autenticado (sem login ou token inválido). 403: autenticado, mas sem permissão.
- **Quando usar 400, 404, 409 e 500?** Dados inválidos; recurso não encontrado; conflito com o estado atual (ex.: e-mail já cadastrado); erro inesperado no servidor.
- **O que acontece quando você digita uma URL no navegador?** (Versão simples) DNS resolve o domínio em IP, conexão TCP (e TLS no HTTPS), requisição HTTP, o servidor processa e responde, o navegador renderiza.
- **O que é CORS?** Mecanismo do navegador que bloqueia requisições de outra origem, a menos que o servidor autorize com headers.

## 2. Banco de dados
- **Diferença entre INNER JOIN e LEFT JOIN?** INNER traz só o que tem correspondência nas duas tabelas; LEFT traz tudo da tabela da esquerda, com nulos onde não há correspondência.
- **O que é um índice? Qual a desvantagem?** Estrutura que acelera buscas numa coluna; custa espaço e deixa escritas (INSERT/UPDATE) um pouco mais lentas.
- **O que é uma transação? O que significa ACID?** Conjunto de operações que acontece por inteiro ou não acontece. Atomicidade, Consistência, Isolamento, Durabilidade. Exemplo clássico: transferência bancária.
- **O que é normalização?** Organizar tabelas para evitar dados duplicados e inconsistências (ex.: não repetir o endereço do cliente em cada pedido).
- **Chave primária vs. chave estrangeira?** A primária identifica a linha; a estrangeira referencia a primária de outra tabela.
- **SQL vs. NoSQL: quando usar cada um?** Relacional para dados estruturados com relacionamentos e necessidade de consistência; NoSQL para dados flexíveis, volume muito alto ou padrões de acesso específicos.
- **O que é o problema N+1?** Fazer uma consulta para a lista e mais uma para cada item. Resolve-se com JOIN ou carregamento antecipado (eager loading) no ORM.
- **O que é SQL injection e como evitar?** Injetar SQL malicioso através de entradas do usuário. Evita-se com consultas parametrizadas (o ORM faz isso).

## 3. Autenticação e segurança
- **Autenticação vs. autorização?** Autenticação: quem você é. Autorização: o que você pode fazer.
- **O que é JWT? O que tem dentro?** Token assinado com cabeçalho, payload (dados como id e perfil) e assinatura. O payload é legível (não é criptografado), então não se coloca segredo nele.
- **Como guardar senhas?** Com hash lento e com salt (bcrypt, argon2), nunca em texto puro nem com criptografia reversível.
- **Hash vs. criptografia?** Hash é de mão única; criptografia pode ser revertida com a chave.
- **Onde guardar segredos (chaves, senhas do banco)?** Em variáveis de ambiente ou num gerenciador de segredos, nunca no código ou no repositório.

## 4. Orientação a objetos e boas práticas
- **Quais os pilares da orientação a objetos?** Encapsulamento, herança, polimorfismo e abstração — com um exemplo de cada.
- **Classe abstrata vs. interface?** Interface define um contrato; classe abstrata pode ter implementação parcial e estado.
- **O que é injeção de dependência e por que usar?** A classe recebe suas dependências em vez de criá-las; facilita testes (dá para passar um mock) e troca de implementação.
- **O que é SOLID?** Conhecer pelo menos o "S" (responsabilidade única) e o "D" (inversão de dependência) com exemplos já é bom para estágio.
- **Teste unitário vs. teste de integração?** Unitário testa uma parte isolada (com dependências simuladas); integração testa partes funcionando juntas (ex.: rota + banco).
- **O que é um mock?** Um objeto falso que simula uma dependência no teste.

## 5. Git e trabalho em equipe
- **Diferença entre merge e rebase?** Merge junta as histórias criando um commit de merge; rebase reescreve os commits por cima da outra branch, deixando a história linear.
- **Como resolver um conflito?** Abrir os arquivos, decidir qual código fica, testar, marcar como resolvido e commitar.
- **O que é um pull request e o que você olha num code review?** Pedido para integrar mudanças; no review: se funciona, se é legível, se tem testes, se não quebra nada.
- **O que é CI/CD?** Integração contínua (rodar build e testes a cada mudança) e entrega/implantação contínua (publicar automaticamente).

## 6. Arquitetura (nível júnior)
- **Como você organiza as camadas de uma API?** Ex.: controller (recebe a requisição) → service (regras de negócio) → repository (acesso a dados). O importante é explicar por que separar.
- **Monolito vs. microsserviços?** Monolito é mais simples de desenvolver e implantar; microsserviços permitem escalar e implantar partes separadamente, com bem mais complexidade. Para a maioria dos projetos iniciais, monolito é a escolha certa.
- **O que é cache e quando usar?** Guardar resultados caros para reaproveitar; útil para dados lidos com frequência e que mudam pouco. O desafio é invalidar o cache na hora certa.
- **Para que serve uma fila de mensagens?** Processar tarefas de forma assíncrona e desacoplar serviços (ex.: enviar e-mail sem travar a resposta da API).

## 7. Perguntas sobre os projetos da pessoa

Estas são as mais importantes, porque quase sempre aparecem e a pessoa pode se preparar 100%:
- Me explique a arquitetura do seu projeto.
- Por que você escolheu essa linguagem/framework/banco?
- Qual foi a parte mais difícil e como você resolveu?
- Se o projeto tivesse 1 milhão de usuários, o que quebraria primeiro? O que você mudaria?
- Como você testou o projeto?
- O que você faria diferente se começasse de novo?

Na simulação, use os projetos reais da pessoa (do plano ou do GitHub) para fazer essas perguntas.
