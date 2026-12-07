# Guia de dados para estágio

Revisado em: 2026-12-05
Fontes: [roadmap.sh](https://roadmap.sh/data-analyst) (roadmap de analista de dados, os [projetos para iniciantes](https://roadmap.sh/data-analyst/projects) e o começo do de ciência de dados) e [techguide.sh](https://techguide.sh/) (Alura, nível 1 dos guias de Business Intelligence, Analytics Engineering, Data Science e Data Engineering), adaptados a estágio no Brasil.

A área tem três caminhos: **análise de dados e BI** (transformar dados em respostas para o negócio), **engenharia de dados** (levar os dados de um lugar para outro, limpos e confiáveis) e **ciência de dados** (estatística e modelos para prever). A maior parte das vagas de estágio em dados no Brasil é de análise e BI, e a base é a mesma nos três: por isso este guia tem a análise no centro, e a Vitrine traz um desvio curto para quem quer engenharia ou ciência.

Para estágio, a empresa procura potencial: SQL firme, uma ferramenta de BI, o básico de Python e estatística, e principalmente a capacidade de sair de uma pergunta e chegar a uma resposta clara. O que encanta é a pessoa explicar o que os números querem dizer ("as vendas caíram porque o frete subiu no Nordeste") e não só mostrar um gráfico.

## 1. O essencial para estágio

As duas listas seguem as fases do briefing, mas o que manda é o que falta: quem já está na Vitrine (tem uma análise publicada, mesmo que numa planilha) e ainda não fez os itens da Base termina a Base antes de passar para a lista da Vitrine. A fase continua saindo dos critérios do briefing (projetos e currículo); o checklist do fim da seção só mostra o que falta.

### Fase Base: o que vem antes da primeira análise completa

Em ordem, aprendendo com uma análise pequena já começada (uma planilha com dados de verdade serve), sem esperar saber tudo:

1. **Planilhas:** Excel (o mais pedido) ou Google Sheets. Fórmulas do dia a dia (`SOMASES`, `CONT.SES`, `PROCX` ou `PROCV`, `SE`), tabela dinâmica, gráficos e limpeza básica (tirar duplicados, separar colunas, padronizar datas).
2. **SQL:** `SELECT`, `WHERE`, `ORDER BY`, `GROUP BY` com `HAVING`, funções de agregação e `JOIN`. Treinar num banco de exemplo (PostgreSQL ou SQLite) respondendo perguntas de negócio ("quais os 10 produtos que mais venderam no mês?").
3. **Estatística descritiva:** média, mediana e moda, desvio-padrão, percentis, distribuição, outliers, e correlação não é causa. Saber quando a média engana (salários com um diretor no meio).
4. **Power BI:** importar e limpar no Power Query, relacionar tabelas, medidas simples em DAX (`SUM`, `COUNTROWS`, `CALCULATE` no básico) e um dashboard com filtros que responde uma pergunta.
5. **Git e GitHub:** guardar as consultas, os notebooks e o arquivo do dashboard num repositório com README. Commit e push no dia a dia: é onde o recrutador vê o trabalho.
6. **Python com pandas:** no Jupyter ou no Google Colab, ler um CSV, limpar, filtrar, agrupar, juntar tabelas e fazer gráficos com Matplotlib ou Seaborn. Fecha a Base.

### Fase Vitrine: o que faz o portfólio se destacar

Em ordem de prioridade:

1. **Pergunta de negócio e história dos dados:** começar pela pergunta, terminar com uma recomendação ("abrir o centro de distribuição no Nordeste reduziria o prazo"). Saber escolher o gráfico certo e escrever as conclusões em três ou quatro frases que qualquer pessoa entende.
2. **Limpeza de dados de verdade:** dados bagunçados (nulos, duplicados, tipos errados, nomes escritos de jeitos diferentes), com as decisões anotadas ("tirei os pedidos sem data de entrega, 2% do total").
3. **SQL intermediário:** subconsulta, CTE (`WITH`), `CASE` e funções de janela (`ROW_NUMBER`, `LAG`, soma acumulada).
4. **Modelagem e DAX:** tabela fato e tabelas dimensão, relacionamentos certos, e medidas com `CALCULATE` e comparação com o mês ou o ano anterior.
5. **Dados reais e brasileiros:** dados abertos (IBGE, INEP, DataSUS, ANP, Base dos Dados, dados.gov.br) ou uma API pública, em vez do dataset que todo mundo usa.
6. **Publicar:** o notebook e as consultas no GitHub, o dashboard publicado ou com prints e um vídeo curto, e um README com os achados no começo.

**O desvio, se ela quer outro caminho** (depois do essencial da Vitrine, não no lugar dele):
- **Engenharia de dados:** Python mais forte (funções, módulos, tratar erro), Linux e terminal, modelagem de banco, e um pipeline simples que extrai de uma API, transforma e carrega num banco todo dia. Depois, o básico de cloud e de dbt.
- **Ciência de dados:** estatística inferencial (amostra, intervalo de confiança, teste de hipótese), um modelo simples com scikit-learn (regressão ou classificação), separar treino e teste e avaliar com a métrica certa.

**Diferencial, se sobrar tempo:** teste A/B e teste de hipótese, Tableau ou Looker Studio além do Power BI, dbt, automação de um relatório com Python.

**Pode esperar:** machine learning (para quem vai para análise), big data (Spark, Hadoop), streaming, deep learning e IA generativa. Iniciante que pula para isso antes de saber SQL e contar uma história com os dados perde tempo: para estágio, uma análise simples, limpa e com conclusão clara vale mais que um modelo complicado que ela não sabe explicar.

### Como saber em que focar

Pergunte na prática, não "você sabe X?". Ela "consegue sozinha", "consegue consultando" (normal: todo mundo consulta documentação) ou "ainda não":

- Monta uma tabela dinâmica com total de vendas por mês e categoria, e um gráfico dela?
- Escreve uma consulta com `JOIN` entre 3 tabelas, filtro, `GROUP BY` e ordenação?
- Explica quando a mediana é melhor que a média, com um exemplo?
- Monta um dashboard no Power BI com duas tabelas relacionadas e um filtro de período?
- Lê um CSV no pandas, trata os nulos, agrupa e faz um gráfico, sem tutorial?
- Guarda o projeto num repositório do GitHub com README?
- Responde "as vendas caíram 20% no mês passado: por onde você começa a investigar?" com um plano em passos?
- Escreve as conclusões de uma análise em três frases para alguém que não é da área?

Cada "ainda não" é um item da Base para trabalhar (as duas últimas, da Vitrine); "consultando" não precisa de passo próprio. Sem nenhum "ainda não", o foco passa para a lista da Vitrine.

## 2. Stacks

SQL e uma planilha são a base de todos os caminhos. Sem nenhuma pista, o caminho é **análise de dados com Power BI**, o mais pedido nas vagas de estágio no Brasil. Quem aprende bem uma ferramenta de BI troca depois sem recomeçar: os conceitos (modelo, medida, filtro, visual) são os mesmos.

| Caminho | Onde costuma aparecer | Ferramentas | O que cai em entrevista |
|---|---|---|---|
| **Análise e BI com Power BI** | quase toda empresa média e grande: varejo, bancos, indústria, consultorias | Excel, SQL, Power BI (Power Query e DAX) | SQL, tabela dinâmica, medida e coluna calculada, `CALCULATE`, escolher o gráfico |
| **Análise com Tableau ou Looker Studio** | multinacionais (Tableau); startups e marketing digital (Looker Studio, com Google Analytics e BigQuery) | SQL, Tableau ou Looker Studio, Google Sheets | SQL, métricas de negócio, visualização |
| **Engenharia de dados** | bancos, fintechs, empresas com muito dado; poucas vagas de estágio, mais em empresa grande | SQL, Python, Airflow, dbt, Spark, cloud (AWS, GCP, Azure) | ETL e ELT, modelagem, data lake e data warehouse, SQL avançado |
| **Ciência de dados** | fintechs, varejo grande, consultorias; poucas vagas de estágio | Python (pandas, scikit-learn), estatística, às vezes R | estatística, overfitting, treino e teste, métricas do modelo |

**Como escolher**, nesta ordem:

1. **O que ela já sabe:** se já usa uma ferramenta de BI ou R, continua nela.
2. **O que as vagas pedem:** olhar 20 a 30 vagas de estágio em dados na cidade dela (ou remotas) e contar as ferramentas. Vale mais que a tabela acima.
3. **O que o curso usa:** estatística, economia e saúde costumam usar R; engenharia e computação, Python.
4. **Sem nenhuma das três pistas:** análise com Power BI e Python. Engenharia ou ciência só depois da Base, pelo desvio da seção 1.

Prazo curto (estágio obrigatório em poucos meses): fica na análise, que tem mais vagas, e aprofunda SQL e Power BI.

**A ordem dentro do caminho** segue a seção 1: planilha → SQL → estatística descritiva → Power BI → Git → Python com pandas → história dos dados → limpeza → SQL intermediário → modelagem e DAX → dados reais → publicar. O desvio vem depois.

**Comum a todos:**
- **Python ou R:** Python, salvo se o curso ou a área dela usa R. Os dois servem para análise; Python abre mais portas em engenharia.
- **Banco para treinar:** PostgreSQL ou SQLite no computador; o BigQuery tem uma camada gratuita para testar com dados públicos. Os limites mudam: confira.
- **Power BI:** o Desktop é gratuito, mas só roda no Windows. No Mac, a saída é Looker Studio ou Tableau Public. Publicar o dashboard na web pode exigir conta de trabalho ou de estudante: sem isso, prints, um vídeo curto e o arquivo `.pbix` no GitHub resolvem.
- **Notebook:** Jupyter no computador ou Google Colab, que não precisa instalar nada.

## 3. Projetos

Prefira uma pergunta real, de preferência da vida da pessoa (o preço da gasolina na cidade dela, as notas do ENEM da escola onde estudou, os gastos da casa, o campeonato que ela acompanha), a um dataset que todo recrutador já viu mil vezes (Titanic, Iris): rende mais motivação e uma história melhor na entrevista. Dois ou três projetos bem feitos bastam. As listas abaixo são um cardápio: um projeto de cada nível já cobre o caminho.

Ao propor um projeto, combine o **escopo mínimo**: a pergunta, os dados e o que precisa estar pronto para contar como entregue. Deixe os extras para depois. Análise simples com conclusão vale mais que análise enorme sem fim.

**Todo projeto:** repositório público com README que começa pela pergunta e pelos achados, a fonte dos dados com link, e commits pequenos. **Toda análise**, além disso: uma conclusão escrita, não só gráficos. A partir da Vitrine, também as decisões de limpeza anotadas e uma recomendação.

### Primeiro projeto: uma análise em planilha

Já na primeira semana, para praticar enquanto ela estuda o resto da lista da Base:

- **Preço dos combustíveis na cidade dela:** dados abertos da ANP, tabela dinâmica por mês e posto, gráfico da evolução e três frases de conclusão. *Mostra:* planilha, limpeza básica, tabela dinâmica, conclusão.
- **Os gastos da casa ou do campeonato:** os dados dela, organizados e resumidos num painel simples. *Mostra:* fórmulas, gráficos, uma pergunta própria.

### Primeiras consultas em SQL

- **Perguntas de negócio num e-commerce:** um dataset público de vendas (o de e-commerce brasileiro da Olist, no Kaggle, por exemplo) carregado num banco, com 10 perguntas respondidas em SQL ("qual estado tem o maior prazo de entrega?", "qual categoria mais cresceu?"). *Mostra:* `JOIN`, `GROUP BY`, pensar como o negócio.

### Primeira análise completa (fecha a lista da Base)

- **Dashboard e notebook do mesmo dataset:** o dashboard no Power BI com filtros de período e região, e o notebook em pandas com a limpeza e duas ou três perguntas mais fundas, terminando nas conclusões. *Mostra:* BI, Python, estatística descritiva, o caminho do dado bruto até a resposta.

### Análise de ponta a ponta (lista da Vitrine)

Com pergunta de negócio, limpeza documentada, recomendação, e publicada:

- **Dados abertos brasileiros:** "o que mais pesa na nota do ENEM: região, renda ou tipo de escola?" (INEP), ou atendimentos de saúde por município (DataSUS). *Mostra:* dados reais e bagunçados, limpeza, cuidado com correlação e causa.
- **Retenção de clientes de um e-commerce:** quantos clientes voltam a comprar, em quanto tempo, e o que os diferencia. *Mostra:* SQL com janela, coortes, uma recomendação para o negócio.
- **Desvio de engenharia:** um pipeline que coleta todo dia de uma API pública (clima, cotação, transporte), trata e guarda num banco, com um dashboard em cima. *Mostra:* ETL, automação, Python.
- **Desvio de ciência:** um modelo simples para prever algo do projeto (atraso de entrega, por exemplo), com treino e teste separados e a métrica explicada. *Mostra:* scikit-learn, avaliação honesta, sem prometer o que o modelo não faz.

### Evoluir em vez de começar outro

Uma análise funda impressiona mais que várias rasas. Depois do primeiro projeto da Vitrine, evolua o melhor, nesta ordem:

1. O que falta da lista da Vitrine (seção 1), como limpeza documentada, SQL intermediário, recomendação escrita.
2. Uma seção "Decisões" no README: por que esses dados, o que ela tirou e por quê, o que os dados não respondem.
3. Um resumo de uma página ou um vídeo de 2 minutos apresentando os achados, como faria para um gestor.
4. O diferencial: atualização automática dos dados, ou um teste de hipótese que confirma um achado.

### O que o avaliador olha

- **Pergunta e conclusão:** dá para saber, em um minuto de README, o que ela queria descobrir e o que descobriu?
- **De onde vieram os dados:** fonte com link e data.
- **Limpeza:** as decisões estão anotadas, ou os nulos sumiram sem explicação?
- **Gráficos:** o gráfico certo para cada coisa, com título e eixos; nada de pizza com doze fatias.
- **Roda de novo:** o notebook roda de cima a baixo sem erro, e as consultas estão no repositório.
- **SQL legível:** nomes claros, indentação, CTE em vez de subconsulta dentro de subconsulta.
- **Cuidado com a conclusão:** não confunde correlação com causa e diz o que os dados não mostram.
- **Commits:** pequenos e com mensagem clara mostram que ela usa Git de verdade.

## 4. Palavras-chave

As vagas brasileiras misturam português e inglês: no currículo, use o termo que aparece nas vagas (ex.: "análise de dados", "dashboards"). Só entra o que a pessoa realmente usou, e ferramenta que ela não usou não entra só para pontuar.

**Alto valor**
- **Fundamentos:** SQL, Excel, Análise de dados, Visualização de dados, Dashboards, Estatística, Git, GitHub.
- **Ferramentas do caminho dela:** Power BI; Tableau; Looker Studio; Python e Pandas; R.

**Médio valor**
- **BI e planilhas:** DAX, Power Query, tabela dinâmica, Google Sheets, KPIs, modelagem de dados.
- **Bancos e consultas:** PostgreSQL, MySQL, SQL Server, BigQuery.
- **Python para dados:** Jupyter, Google Colab, NumPy, Matplotlib, Seaborn.
- **Conceitos:** limpeza e tratamento de dados, ETL, storytelling com dados, análise exploratória.
- **Do desvio, se ela já usou:** Airflow, dbt, Spark, AWS, GCP, Azure; Machine Learning, scikit-learn.
- **Trabalho em equipe:** Scrum, metodologias ágeis, inglês técnico.

## 5. Entrevista

O entrevistador quer ver **raciocínio**, não definição decorada: a pessoa explica com as próprias palavras e, de preferência, com um exemplo das análises dela. Em dados, pesa muito saber traduzir número em decisão para quem não é da área. "Não sei, mas eu começaria olhando..." com um plano razoável é uma boa resposta.

Cada item abaixo é um tema: faça a pergunta com as suas palavras ("qual a diferença entre WHERE e HAVING?"). As respostas servem para você avaliar, não para ela decorar. Os grupos seguem a ordem da seção 1 (primeiro o que é da Base, depois o da Vitrine e, por último, o desvio), e em cada grupo os temas vão do mais básico ao mais avançado.

As perguntas próprias de cada caminho estão na coluna "O que cai em entrevista" da seção 2.

### Perguntas sobre as análises dela (as mais importantes)

Quase sempre aparecem, e ela pode se preparar 100%. Use os projetos reais dela. A preparação é a seção "Decisões" do README (seção 3); se ela ainda não tem, escrever essa seção é o primeiro passo:

- Qual era a pergunta, e o que você descobriu?
- De onde vieram os dados, e que problemas eles tinham?
- O que você tirou ou corrigiu na limpeza, e por quê?
- Por que esse gráfico?
- Se você fosse o gestor, o que faria com esse resultado?
- O que os seus dados não conseguem responder?

### Planilhas e BI

- **`PROCV` e `PROCX`:** buscar um valor numa tabela pela chave; o `PROCX` busca para qualquer lado e é mais seguro.
- **Tabela dinâmica:** resumir milhares de linhas por categoria e período, sem fórmula.
- **Relacionamento entre tabelas:** ligar a tabela de vendas à de produtos pela chave; o filtro de uma passa para a outra.
- **Medida e coluna calculada:** a coluna calcula linha a linha e ocupa espaço; a medida calcula na hora, conforme o filtro do visual.
- **`CALCULATE`:** muda o filtro de uma medida (as vendas só da região Sul, ou do ano passado).
- **Escolher o gráfico:** linha para evolução no tempo, barra para comparar categorias, dispersão para relação entre duas variáveis; pizza só com poucas fatias.

### SQL

- **`WHERE` e `HAVING`:** `WHERE` filtra as linhas antes de agrupar; `HAVING` filtra os grupos depois do `GROUP BY`.
- **`INNER`, `LEFT` e `FULL JOIN`:** só o que casa nas duas; tudo da esquerda, com nulo onde não casa; tudo das duas.
- **`NULL`:** não é zero nem vazio; `= NULL` não funciona (é `IS NULL`), e `COUNT(coluna)` não conta os nulos.
- **Duplicados:** como achar (`GROUP BY` com `HAVING COUNT(*) > 1`) e como decidir qual linha fica.
- **CTE:** uma consulta com nome (`WITH`) que deixa a consulta grande legível, em partes.
- **Função de janela:** calcula olhando para outras linhas sem agrupar (ranking por categoria com `ROW_NUMBER`, o mês anterior com `LAG`, soma acumulada).
- **Ordem de execução:** `FROM` e `JOIN`, `WHERE`, `GROUP BY`, `HAVING`, `SELECT`, `ORDER BY`. Explica por que o apelido do `SELECT` não funciona no `WHERE`.

### Estatística

- **Média e mediana:** a média puxa para os extremos; com outliers (salários, preços de imóvel), a mediana representa melhor.
- **Desvio-padrão:** o quanto os valores se espalham em torno da média.
- **Outlier:** como achar (gráfico de caixa, percentis) e o que fazer (investigar antes de tirar; às vezes é erro, às vezes é o achado).
- **Correlação e causa:** duas coisas subirem juntas não quer dizer que uma causa a outra; pode haver um terceiro fator.
- **Amostra e viés:** uma pesquisa só com quem respondeu no Instagram não representa todo mundo.

### Python e pandas

- **DataFrame:** uma tabela em memória, com linhas e colunas com nome.
- **`groupby` e `merge`:** agrupar e resumir; juntar duas tabelas pela chave, como um `JOIN`.
- **Nulos:** achar (`isna`), decidir entre tirar, preencher ou manter, e dizer por quê.
- **Operação vetorizada:** aplicar na coluna inteira de uma vez é muito mais rápido que um laço linha a linha.

### Negócio e comunicação

- **KPI:** o número que diz se o negócio vai bem naquele ponto (ticket médio, taxa de conversão, retenção). Saber dizer um KPI de um negócio que ela conhece.
- **Caso aberto:** "as vendas caíram 20% no mês passado: como você investiga?" Esperado: confirmar se o dado está certo, quebrar por região, produto, canal e período, comparar com o ano anterior e levantar hipóteses.
- **Explicar para quem não é da área:** contar um achado em três frases, sem jargão, terminando no que fazer.

### O desvio

- **Engenharia:** ETL e ELT (transformar antes ou depois de carregar); data lake (dado bruto, de todo tipo) e data warehouse (dado organizado para consulta); processamento em lote e em tempo real.
- **Ciência:** overfitting (o modelo decora o treino e erra em dado novo); por que separar treino e teste; precisão e recall, com um exemplo de quando cada erro custa mais.

### Teste técnico

Muitos processos de estágio em dados têm um teste online de SQL (algumas consultas com tempo marcado), às vezes um de Excel, e um case para fazer em casa: um dataset, algumas perguntas e uma apresentação curta dos achados. Para o SQL, o treino é resolver exercícios com `JOIN`, `GROUP BY` e janela com tempo marcado. No case, o que conta é o que o avaliador olha num projeto (seção 3): pergunta respondida, limpeza explicada, gráficos certos e uma recomendação clara. Responder bem as perguntas pedidas vale mais que um dashboard enorme.
