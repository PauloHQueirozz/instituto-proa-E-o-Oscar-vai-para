# 🏆 Oscar SQL Data Analysis

Bem-vindo ao repositório de análise de dados históricos do Oscar! Este projeto explora quase 100 anos de premiações do cinema (1928 - 2026) utilizando queries avançadas em SQL para extrair insights, tendências e marcos históricos da indústria cinematográfica.

## 🎯 Sobre o Projeto

O objetivo deste projeto é demonstrar proficiência em manipulação de banco de dados relacionais e análise de dados. Os desafios foram divididos em 14 níveis de complexidade, englobando desde queries básicas até agregações complexas e higienização de dados.

## 🛠️ Tecnologias e Técnicas Utilizadas

- **SGBD:** MySQL / PostgreSQL
- **Data Definition Language (DDL):** Criação e alteração de estrutura de tabelas e tipos de dados.
- **Data Manipulation Language (DML):** `INSERT`, `UPDATE` (higienização) e `DELETE`.
- **Data Query Language (DQL):**
  - Joins e Self-Joins.
  - Funções de Agregação (`COUNT`, `SUM`, `AVG`).
  - Subqueries e Common Table Expressions (CTEs).
  - Conversões de tipos e lógicas condicionais (`CASE WHEN`).

## 📂 Estrutura do Repositório

- `setup.sql`: Script de criação do banco de dados e da estrutura das tabelas.
- `resolucao.sql`: Arquivo contendo todas as queries desenvolvidas para resolver os 14 níveis do desafio, incluindo inserts atualizados das cerimônias de 2025 e 2026.

## 📊 Destaque: Dashboard Executivo (Nível 14)

Como desafio final, foi criada uma única query de agregação capaz de gerar um dashboard executivo completo sobre toda a base histórica do Oscar:

```sql
SELECT 
    (SELECT COUNT(*) FROM indicados_ao_oscar) AS total_indicacoes,
    (SELECT COUNT(DISTINCT ano_cerimonia) FROM indicados_ao_oscar) AS total_cerimonias,
    (SELECT COUNT(*) FROM indicados_ao_oscar WHERE vencedor = 1) AS total_vencedores,
    (SELECT categoria FROM indicados_ao_oscar GROUP BY categoria ORDER BY COUNT(*) DESC LIMIT 1) AS categoria_com_mais_indicacoes,
    (SELECT nome_filme FROM indicados_ao_oscar WHERE vencedor = 1 GROUP BY nome_filme ORDER BY COUNT(*) DESC LIMIT 1) AS filme_mais_premiado,
    (SELECT nome_indicado FROM indicados_ao_oscar WHERE nome_indicado IS NOT NULL GROUP BY nome_indicado ORDER BY COUNT(*) DESC LIMIT 1) AS artista_mais_indicado,
    (SELECT FLOOR(ano_cerimonia / 10) * 10 FROM indicados_ao_oscar GROUP BY FLOOR(ano_cerimonia / 10) * 10 ORDER BY COUNT(*) DESC LIMIT 1) AS decada_mais_premiacoes,
    (SELECT COUNT(DISTINCT categoria) FROM indicados_ao_oscar) AS total_categorias_unicas;