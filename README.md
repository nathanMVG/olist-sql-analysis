# Análise de e-commerce com SQL (Olist)

## Objetivo

Analisar os pedidos da Olist com SQL para entender as vendas, o desempenho das entregas e como os atrasos afetam a avaliação dos clientes.

## Dados

[Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

## Ferramentas

SQLite e DB Browser for SQLite

## Exploração dos dados

- **Período:** setembro de 2016 a outubro de 2018
- **Categorias:** 73 (610 produtos sem categoria)
- **Avaliações:** 99.224, sendo 77,1% boas (4-5), 8,2% neutras (3) e 14,7% ruins (1-2)
- **Status:** pedidos entregues têm nota média maior que os demais

### Qualidade dos dados

- 8 pedidos marcados como entregues não têm data de entrega
- 547 pedidos têm mais de uma avaliação

## Status

Em andamento: exploração concluída. Próxima fase: qualidade dos dados.