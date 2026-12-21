# Oscar SQL Data Analysis

Projeto acadêmico de investigação de dados de premiações do cinema por meio de consultas SQL. Os exercícios percorrem 14 níveis, desde seleção e filtragem até agregações e indicadores de análise.

## Tecnologias e conceitos

- MySQL (dialeto utilizado pelos scripts).
- Modelagem relacional e criação de tabelas (DDL).
- Manipulação e limpeza de dados (DML).
- Filtros, joins, subconsultas, agrupamentos e agregações.
- Lógica condicional e conversões de tipos.

## Estrutura do repositório

| Arquivo | Descrição |
| --- | --- |
| `setup.sql` | Criação do banco e da tabela de indicações; instruções para importar a base histórica |
| `resolucao.sql` | Registros de exemplo e resolução dos 14 níveis de exercícios, incluindo indicadores finais |

## Como executar

1. Crie uma instância de MySQL exclusiva para o exercício.
2. Revise e execute `setup.sql`.
3. Importe a base histórica disponibilizada pelo curso, caso tenha acesso a ela.
4. Revise e execute as consultas de `resolucao.sql` por etapas.

O arquivo histórico completo não está incluído neste repositório. A resolução contém registros adicionais referentes às cerimônias de 2025 e 2026, mas não substitui a base histórica. Os resultados dependem dos dados carregados e de sua validação.

> O script também contém operações de alteração e atualização de dados. Utilize somente uma base de estudo descartável e não execute repetidamente os comandos de inserção sem verificar os registros.

## Destaque — indicadores do desafio final

A última consulta reúne indicadores como:

- Total de indicações, cerimônias e vencedores.
- Categorias com mais indicações.
- Filme mais premiado e artista mais indicado na base.
- Distribuição por década e número de categorias distintas.

## Status

Exercício acadêmico de SQL, não uma base oficial de premiações nem um dashboard visual publicado. A execução integral das consultas e a consistência dos dados ainda precisam ser verificadas em um ambiente MySQL de teste. A consulta do nível 12.7 também precisa de revisão de escopo das colunas antes da execução.
