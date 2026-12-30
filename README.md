# Análise de e-commerce brasileiro — Pandas, SQL, Power BI e Excel

> **[Ver apresentação online](https://paulohenriquesg77.github.io/analise-ecommerce-olist/)**

Projeto completo de análise da base pública da Olist (Kaggle), com cerca de 100 mil pedidos de 2016 a 2018, para responder: onde a operação perde — no atraso, na categoria ou na região? Os mesmos números foram conferidos em quatro ferramentas: **Python/Pandas, SQL, Power BI e Excel**, sempre batendo entre si (96.470 pedidos entregues, 6.534 atrasados, taxa de atraso de 6,77%, nota 4,29 no prazo contra 2,27 atrasado, ticket médio de R$ 140,93).

## Perguntas
- Qual é a taxa geral de atraso das entregas?
- Quais estados atrasam mais?
- Quais categorias geram mais receita?
- O atraso afeta a nota do cliente?

## Método
- Limpeza: análise de atraso só com pedidos entregues com data de entrega (96.470 de 99.441).
- Cruzamentos com clientes (estado), produtos (categoria) e avaliações (nota).
- Uma avaliação por pedido; itens sem categoria fora do ranking de receita.
- Atraso: entrega depois do dia previsto. Entregar no próprio dia prometido conta como no prazo, porque a data estimada vem com hora zerada.

## Conferência em SQL
Os mesmos números foram refeitos em SQL (SQLite), na pasta `SQL/`, para conferir o Pandas com outra ferramenta:
- Taxa de atraso: 6,77% (6.534 de 96.470) — `01_taxa_atraso.sql`
- Atraso por estado: AL 21,41%, BA 12,16%, SP 4,49% — `02_atraso_por_estado.sql`
- Nota por atraso: 4,29 no prazo (89.443 pedidos) contra 2,27 atrasado (6.381) — `04_nota_por_atraso.sql`
- Receita por categoria: beleza e saúde R$ 1.258.681,34, 9.670 itens, ticket R$ 130,16 — `05_receita_categoria.sql`

Foi nessa conferência que apareceu um erro da primeira versão: comparar data e hora contava entrega no próprio dia como atraso e inflava a taxa para 8,11%. Corrigido para comparar só o dia, Pandas e SQL fecham nos mesmos 6,77%.

## Dashboard em Power BI
Os mesmos números foram montados em um dashboard no Power BI Desktop, com duas páginas, para conferir Pandas e SQL em uma terceira ferramenta:

- **Operação** — cards de pedidos entregues, pedidos atrasados, taxa de atraso e nota média; gráfico da taxa de atraso por estado e gráfico da nota média de pedidos no prazo contra atrasados.
- **Receita** — cards de receita total e ticket médio; gráfico de receita por categoria (top 10) e rosca com as 5 categorias que mais faturam.

Medidas DAX criadas: `Pedidos entregues`, `Pedidos atrasados`, `Taxa de atraso`, `Receita total`, `Ticket médio` e `Nota média`. A coluna calculada `Atrasado` marca 1 só para pedido entregue depois do dia previsto (entregar no próprio dia conta como no prazo), 0 para entregue no prazo e fica em branco nos demais casos.

Números conferidos no dashboard, batendo com Pandas e SQL: 96.470 pedidos entregues, 6.534 atrasados, taxa de atraso de 6,77%, nota média geral de 4,09 (4,29 no prazo contra 2,27 atrasado) e ticket médio de R$ 140,93.

Nessa etapa apareceu outro erro de leitura: o Power BI interpretou preços como `58.90` no formato brasileiro e leu `5890`, inflando a receita em 100 vezes. Corrigida a leitura da coluna de preços, a receita voltou ao valor conferido. Conferir número em mais de uma ferramenta pega esse tipo de erro antes de virar conclusão.

![Página Operação do dashboard Power BI](powerbi/operacao.svg)

![Página Receita do dashboard Power BI](powerbi/receita.svg)

Também há uma [apresentação visual do dashboard](apresentacao-dashboard-olist.html), em HTML, com os mesmos números, conclusões e método.

O dashboard foi montado com assistência de IA, com as medidas e os números conferidos por mim contra o Pandas e o SQL antes de publicar.

## Excel enxuto
A última etapa foi uma planilha executiva de KPIs (`kpi-olist.xlsx`, mantida no computador; as abas estão publicadas aqui em CSV na pasta `excel/`), com 4 abas:

- **Resumo** — KPIs por fórmula a partir da base conferida: 96.470 entregues, 6.534 atrasados, taxa de 6,77% calculada (atrasados ÷ entregues), nota média 4,09, receita total aproximada de R$ 13,6 milhões e ticket médio de R$ 140,93 por fórmula. Conferências de taxa e ticket mostrando **OK ✓**.
- **Por estado** — 27 estados ordenados da maior taxa (AL 21,41%) à menor (AM 2,76%), com atrasados e taxa recalculados por fórmula e conferência de total dentro do arredondamento.
- **Por categoria** — top 10 de receita, ticket por fórmula onde há itens (beleza e saúde R$ 130,16), total de R$ 8.475.957,56 com conferência **OK ✓**. O top 10 concentra **62,34%** da receita total: poucas categorias puxam o faturamento, e volume não é receita.
- **Como conferir** — método, base Pandas/SQL/Power BI, os dois erros pegos nas conferências (8,11% → 6,77% e preço lido 100× maior) e a limitação dos dados de 2016 a 2018.

Método: nenhum KPI digitado solto — taxa, ticket e totais saem de fórmulas ligadas à base conferida, com células de conferência comparando o calculado com o valor validado nas outras ferramentas.

## Conclusões
1. Taxa geral de atraso: 6,77% dos pedidos entregues.
2. Atraso concentrado no Nordeste: Alagoas 21,41%, Maranhão 17,43%, Sergipe 15,22%, Bahia 12,16%. São Paulo, maior volume (40.495 pedidos), atrasa só 4,49%.
3. Beleza e saúde lidera a receita (R$ 1,26 milhão); relógios e presentes fatura quase igual com ticket médio maior.
4. Atraso derruba a nota: 4,29 no prazo contra 2,27 atrasado.

## Limitações
Dados de 2016 a 2018, de uma fase antiga da Olist. O diagnóstico não representa o e-commerce atual.

## Como reproduzir
Baixe a base pública em https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce, coloque os CSVs na pasta `dados/` e rode `analise_olist.ipynb` do começo ao fim.

Para a parte SQL: rode os scripts `SQL/importar_*.py` para montar o banco `SQL/olist.db` e depois `python SQL/rodar_consulta.py SQL/05_receita_categoria.sql` (troque pelo arquivo da consulta que quiser).

## Parâmetros de segurança e código limpo

Regra permanente dos meus projetos (definida em 30/12/2026): revisar antes de publicar — nenhum segredo no frontend, entradas validadas, consultas parametrizadas, saída escapada contra XSS, permissão conferida em acesso por id (IDOR/BOLA), servidor sem chamar endereço arbitrário (SSRF), senha só com hash forte e salt, limite contra abuso de requisições, rotas administrativas sem exposição/enumeração e erro genérico para o usuário. Código limpo: nomes claros, funções pequenas com uma responsabilidade, erro explícito, testes das regras e refatoração sem mudar comportamento. Abaixo, o que se aplica **neste** projeto — sem afirmar proteção que ele não tem.

- **Aplica:** nenhum segredo/chave no repositório; base pública da Olist (Kaggle), sem dado pessoal meu. Entradas são arquivos CSV locais conferidos na limpeza (pedidos entregues com data, uma avaliação por pedido). Consultas SQL são arquivos fixos do projeto, executados localmente — não há entrada de usuário virando SQL. Números conferidos em Pandas, SQL, Power BI e Excel antes de concluir.
- **Não se aplica:** login/senha, pagamento, upload, servidor web, XSS, IDOR/BOLA, SSRF, rate limit e rota administrativa — é análise local de dados públicos, sem aplicação exposta. O script `rodar_consulta.py` executa o arquivo SQL que **eu** passo na linha de comando; não deve receber arquivo de terceiro sem leitura prévia.
- **Código limpo:** método e limitações documentados, erro de regra de atraso (8,11% → 6,77%) e de leitura de preço registrados, KPI por fórmula/conferência em vez de número digitado solto.
