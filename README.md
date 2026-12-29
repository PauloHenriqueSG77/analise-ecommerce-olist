# Análise de e-commerce brasileiro com Pandas

Análise da base pública da Olist (Kaggle), com cerca de 100 mil pedidos de 2016 a 2018, para responder: onde a operação perde — no atraso, na categoria ou na região?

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