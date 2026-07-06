-- ==============================================================================
-- SETUP DO BANCO E INSERTS (OSCAR 2025 E 2026)
-- ==============================================================================
USE oscar_database;

-- OSCAR 2025 - 97ª CERIMÔNIA
INSERT INTO indicados_ao_oscar(ano_filmagem,ano_cerimonia,edicao_cerimonia,categoria,nome_indicado,nome_filme,vencedor) VALUES (2024,2025,97,'BEST PICTURE','Sean Baker, Alex Coco, Samantha Quan','Anora',true);
INSERT INTO indicados_ao_oscar(ano_filmagem,ano_cerimonia,edicao_cerimonia,categoria,nome_indicado,nome_filme,vencedor) VALUES (2024,2025,97,'BEST PICTURE','Nick Gordon, Brian Young, Brady Corbet','The Brutalist',false);
INSERT INTO indicados_ao_oscar(ano_filmagem,ano_cerimonia,edicao_cerimonia,categoria,nome_indicado,nome_filme,vencedor) VALUES (2024,2025,97,'BEST PICTURE','Fred Berger, James Mangold, Alex Heineman','A Complete Unknown',false);
INSERT INTO indicados_ao_oscar(ano_filmagem,ano_cerimonia,edicao_cerimonia,categoria,nome_indicado,nome_filme,vencedor) VALUES (2024,2025,97,'BEST PICTURE','Tessa Ross, Juliette Howell, Michael A. Jackman','Conclave',false);
INSERT INTO indicados_ao_oscar(ano_filmagem,ano_cerimonia,edicao_cerimonia,categoria,nome_indicado,nome_filme,vencedor) VALUES (2024,2025,97,'BEST PICTURE','Mary Parent, Cale Boyter, Denis Villeneuve','Dune: Part Two',false);
INSERT INTO indicados_ao_oscar(ano_filmagem,ano_cerimonia,edicao_cerimonia,categoria,nome_indicado,nome_filme,vencedor) VALUES (2024,2025,97,'BEST PICTURE','Pascal Caucheteux, Jacques Audiard','Emilia Pérez',false);
INSERT INTO indicados_ao_oscar(ano_filmagem,ano_cerimonia,edicao_cerimonia,categoria,nome_indicado,nome_filme,vencedor) VALUES (2024,2025,97,'BEST PICTURE','Maria Carlota Bruno, Rodrigo Teixeira','I\'m Still Here',false);
INSERT INTO indicados_ao_oscar(ano_filmagem,ano_cerimonia,edicao_cerimonia,categoria,nome_indicado,nome_filme,vencedor) VALUES (2024,2025,97,'BEST PICTURE','Dede Gardner, Jeremy Kleiner, Joslyn Barnes','Nickel Boys',false);
INSERT INTO indicados_ao_oscar(ano_filmagem,ano_cerimonia,edicao_cerimonia,categoria,nome_indicado,nome_filme,vencedor) VALUES (2024,2025,97,'BEST PICTURE','Coralie Fargeat, Tim Bevan, Eric Fellner','The Substance',false);
INSERT INTO indicados_ao_oscar(ano_filmagem,ano_cerimonia,edicao_cerimonia,categoria,nome_indicado,nome_filme,vencedor) VALUES (2024,2025,97,'BEST PICTURE','Marc Platt','Wicked',false);

-- OSCAR 2026 - 98ª CERIMÔNIA
INSERT INTO indicados_ao_oscar(ano_filmagem,ano_cerimonia,edicao_cerimonia,categoria,nome_indicado,nome_filme,vencedor) VALUES (2025,2026,98,'BEST PICTURE','Adam Somner, Sara Murphy, Paul Thomas Anderson','One Battle After Another',true);
INSERT INTO indicados_ao_oscar(ano_filmagem,ano_cerimonia,edicao_cerimonia,categoria,nome_indicado,nome_filme,vencedor) VALUES (2025,2026,98,'BEST PICTURE','Ed Guiney, Yorgos Lanthimos, Emma Stone','Bugonia',false);
INSERT INTO indicados_ao_oscar(ano_filmagem,ano_cerimonia,edicao_cerimonia,categoria,nome_indicado,nome_filme,vencedor) VALUES (2025,2026,98,'BEST PICTURE','Chad Oman, Brad Pitt, Joseph Kosinski','F1',false);
INSERT INTO indicados_ao_oscar(ano_filmagem,ano_cerimonia,edicao_cerimonia,categoria,nome_indicado,nome_filme,vencedor) VALUES (2025,2026,98,'BEST PICTURE','Guillermo del Toro, J. Miles Dale, Scott Stuber','Frankenstein',false);
INSERT INTO indicados_ao_oscar(ano_filmagem,ano_cerimonia,edicao_cerimonia,categoria,nome_indicado,nome_filme,vencedor) VALUES (2025,2026,98,'BEST PICTURE','Steven Spielberg, Sam Mendes','Hamnet',false);
INSERT INTO indicados_ao_oscar(ano_filmagem,ano_cerimonia,edicao_cerimonia,categoria,nome_indicado,nome_filme,vencedor) VALUES (2025,2026,98,'BEST PICTURE','Eli Bush, Timothée Chalamet','Marty Supreme',false);
INSERT INTO indicados_ao_oscar(ano_filmagem,ano_cerimonia,edicao_cerimonia,categoria,nome_indicado,nome_filme,vencedor) VALUES (2025,2026,98,'BEST PICTURE','Emilie Lesclaux','The Secret Agent',false);


-- ==============================================================================
-- NÍVEL 1: Primeiros Passos
-- ==============================================================================
-- 1.1)
SELECT COUNT(*) FROM indicados_ao_oscar;

-- 1.2.1)
SELECT DISTINCT categoria FROM indicados_ao_oscar ORDER BY categoria;

-- 1.2.2)
SELECT COUNT(DISTINCT categoria) FROM indicados_ao_oscar;

-- 1.3)
SELECT MIN(ano_cerimonia) FROM indicados_ao_oscar;

-- 1.4)
SELECT MAX(ano_cerimonia) FROM indicados_ao_oscar;

-- 1.5)
SELECT COUNT(DISTINCT ano_cerimonia) FROM indicados_ao_oscar;

-- ==============================================================================
-- NÍVEL 2: Explorando Categorias
-- ==============================================================================
-- 2.1)
SELECT categoria, COUNT(*) AS total FROM indicados_ao_oscar GROUP BY categoria ORDER BY total DESC;

-- 2.2)
SELECT categoria, COUNT(*) AS total FROM indicados_ao_oscar GROUP BY categoria ORDER BY total DESC LIMIT 1;

-- 2.3)
SELECT categoria, COUNT(*) AS total FROM indicados_ao_oscar GROUP BY categoria ORDER BY total ASC LIMIT 1;

-- 2.4)
SELECT MAX(ano_cerimonia) FROM indicados_ao_oscar WHERE categoria = 'ACTRESS';

-- 2.5)
SELECT DISTINCT categoria FROM indicados_ao_oscar 
WHERE ano_cerimonia = 1928 
AND categoria NOT IN (SELECT DISTINCT categoria FROM indicados_ao_oscar WHERE ano_cerimonia = (SELECT MAX(ano_cerimonia) FROM indicados_ao_oscar));

-- 2.6)
SELECT DISTINCT categoria FROM indicados_ao_oscar WHERE categoria LIKE '%DIRECTING%';

-- ==============================================================================
-- NÍVEL 3: Atores e Atrizes Famosos
-- ==============================================================================
-- 3.1)
SELECT COUNT(*) FROM indicados_ao_oscar WHERE nome_indicado LIKE '%Natalie Portman%';

-- 3.2)
SELECT COUNT(*) FROM indicados_ao_oscar WHERE nome_indicado LIKE '%Natalie Portman%' AND vencedor IN ('true', '1', 1, true);

-- 3.3)
SELECT ano_cerimonia, nome_filme FROM indicados_ao_oscar WHERE nome_indicado LIKE '%Natalie Portman%' ORDER BY ano_cerimonia;

-- 3.4)
SELECT ano_cerimonia, categoria, nome_filme, vencedor FROM indicados_ao_oscar WHERE nome_indicado LIKE '%Natalie Portman%' ORDER BY ano_cerimonia;

-- 3.5)
SELECT COUNT(*) FROM indicados_ao_oscar WHERE nome_indicado LIKE '%Viola Davis%';

-- 3.6)
SELECT COUNT(*) FROM indicados_ao_oscar WHERE nome_indicado LIKE '%Viola Davis%' AND vencedor IN ('true', '1', 1, true);

-- 3.7) (Corrigido typo de ano_cerimonica)
SELECT ano_cerimonia, nome_filme, categoria, vencedor FROM indicados_ao_oscar WHERE nome_indicado LIKE '%Viola Davis%' ORDER BY ano_cerimonia;

-- 3.8)
SELECT COUNT(*) FROM indicados_ao_oscar WHERE nome_indicado LIKE '%Amy Adams%' AND vencedor IN ('true', '1', 1, true);

-- 3.9)
SELECT COUNT(*) FROM indicados_ao_oscar WHERE nome_indicado LIKE '%Amy Adams%' AND vencedor IN ('false', '0', 0, false);

-- 3.10)
SELECT COUNT(*) FROM indicados_ao_oscar WHERE nome_indicado LIKE '%Denzel Washington%' AND vencedor IN ('true', '1', 1, true);

-- 3.11)
SELECT COUNT(*) FROM indicados_ao_oscar WHERE nome_indicado LIKE '%Denzel Washington%';

-- 3.12)
SELECT ano_cerimonia, categoria, nome_filme FROM indicados_ao_oscar WHERE nome_indicado LIKE '%Denzel Washington%' AND vencedor IN ('true', '1', 1, true) ORDER BY ano_cerimonia;

-- ==============================================================================
-- NÍVEL 4: Vencedores Históricos
-- ==============================================================================
-- 4.1)
SELECT nome_indicado, ano_cerimonia, nome_filme FROM indicados_ao_oscar WHERE categoria = 'ACTRESS' AND vencedor IN ('true', '1', 1, true) ORDER BY ano_cerimonia ASC LIMIT 1;

-- 4.2)
SELECT nome_indicado, ano_cerimonia, nome_filme FROM indicados_ao_oscar WHERE categoria = 'ACTOR' AND vencedor IN ('true', '1', 1, true) ORDER BY ano_cerimonia ASC LIMIT 1;

-- 4.3)
SELECT COUNT(*) FROM indicados_ao_oscar WHERE vencedor IN ('true', '1', 1, true);

-- 4.4)
SELECT ano_cerimonia, nome_filme FROM indicados_ao_oscar WHERE categoria IN ('OUTSTANDING PICTURE', 'BEST PICTURE') AND vencedor IN ('true', '1', 1, true) ORDER BY ano_cerimonia;

-- 4.5)
SELECT COUNT(DISTINCT nome_filme) FROM indicados_ao_oscar WHERE vencedor IN ('true', '1', 1, true);

-- ==============================================================================
-- NÍVEL 5: Análise de Indicações
-- ==============================================================================
-- 5.1)
SELECT nome_indicado, COUNT(*) AS total FROM indicados_ao_oscar GROUP BY nome_indicado HAVING total > 1 ORDER BY total DESC;

-- 5.2)
SELECT nome_indicado, COUNT(*) AS total FROM indicados_ao_oscar GROUP BY nome_indicado ORDER BY total DESC LIMIT 1;

-- 5.3) (Corrigido para aceitar string boolean e evitar erro no SUM)
SELECT nome_indicado, COUNT(*) AS total 
FROM indicados_ao_oscar 
GROUP BY nome_indicado 
HAVING total > 3 AND SUM(CASE WHEN vencedor IN ('true', '1', 1, true) THEN 1 ELSE 0 END) = 0 
ORDER BY total DESC;

-- 5.4)
SELECT nome_indicado, COUNT(DISTINCT categoria) AS categorias FROM indicados_ao_oscar GROUP BY nome_indicado HAVING categorias > 1 ORDER BY categorias DESC;

-- 5.5)
SELECT COUNT(*) FROM (SELECT nome_indicado FROM indicados_ao_oscar GROUP BY nome_indicado HAVING COUNT(*) = 1) AS sub;

-- 5.6)
SELECT ano_cerimonia, COUNT(*) AS total FROM indicados_ao_oscar GROUP BY ano_cerimonia ORDER BY total DESC LIMIT 1;

-- ==============================================================================
-- NÍVEL 6: Análise de Filmes
-- ==============================================================================
-- 6.1)
SELECT ano_cerimonia, nome_filme, categoria FROM indicados_ao_oscar WHERE nome_filme LIKE '%Toy Story%' AND vencedor IN ('true', '1', 1, true) ORDER BY ano_cerimonia;

-- 6.2)
SELECT COUNT(*) FROM indicados_ao_oscar WHERE nome_filme LIKE '%Toy Story%';

-- 6.3)
SELECT DISTINCT categoria FROM indicados_ao_oscar WHERE nome_filme LIKE '%Toy Story%';

-- 6.4) (Alterado para = 'Crash' para evitar o filme de 1996)
SELECT DISTINCT edicao_cerimonia, ano_cerimonia FROM indicados_ao_oscar WHERE nome_filme = 'Crash';

-- 6.5)
SELECT COUNT(*) FROM indicados_ao_oscar WHERE nome_filme = 'Crash';

-- 6.6)
SELECT nome_filme, vencedor FROM indicados_ao_oscar WHERE nome_filme = 'Crash' AND categoria IN ('OUTSTANDING PICTURE', 'BEST PICTURE');

-- 6.7)
SELECT COUNT(*) FROM indicados_ao_oscar WHERE nome_filme IN ('Central do Brasil', 'Central Station');

-- 6.8)
SELECT * FROM indicados_ao_oscar WHERE nome_filme IN ('Central do Brasil', 'Central Station');

-- ==============================================================================
-- NÍVEL 7: Operações de Atualização
-- ==============================================================================
-- 7.1) Desabilitar safe updates temporariamente (MySQL)
SET SQL_SAFE_UPDATES = 0;
UPDATE indicados_ao_oscar SET vencedor = 1 WHERE vencedor = 'true';
UPDATE indicados_ao_oscar SET vencedor = 0 WHERE vencedor = 'false';
ALTER TABLE indicados_ao_oscar MODIFY COLUMN vencedor BOOLEAN;

-- 7.2)
INSERT INTO indicados_ao_oscar (ano_filmagem, ano_cerimonia, edicao_cerimonia, categoria, nome_indicado, nome_filme, vencedor) VALUES 
(2025, 2026, 98, 'BEST PICTURE', 'Diretor Fictício 1', 'O Retorno do Dev', false),
(2025, 2026, 98, 'BEST PICTURE', 'Diretor Fictício 2', 'Git Push Force: A Origem', false),
(2025, 2026, 98, 'BEST PICTURE', 'Diretor Fictício 3', 'Cloud AWS: O Documentário', false);

-- 7.3)
INSERT INTO indicados_ao_oscar (ano_filmagem, ano_cerimonia, edicao_cerimonia, categoria, nome_indicado, nome_filme, vencedor) VALUES 
(2022, 2023, 95, 'BEST INTERNATIONAL FEATURE FILM', 'Edward Berger', 'All Quiet on the Western Front', true),
(2023, 2024, 96, 'BEST INTERNATIONAL FEATURE FILM', 'Jonathan Glazer', 'The Zone of Interest', true);

-- 7.4)
UPDATE indicados_ao_oscar SET nome_filme = TRIM(nome_filme);

-- 7.5)
DELETE FROM indicados_ao_oscar WHERE nome_filme IS NULL;
SET SQL_SAFE_UPDATES = 1;

-- ==============================================================================
-- NÍVEL 8: Análise Temporal
-- ==============================================================================
-- 8.1)
SELECT FLOOR(ano_cerimonia / 10) * 10 AS decada, COUNT(*) AS total_indicacoes 
FROM indicados_ao_oscar GROUP BY decada ORDER BY decada;

-- 8.2)
SELECT FLOOR(ano_cerimonia / 10) * 10 AS decada, COUNT(*) AS total_indicacoes 
FROM indicados_ao_oscar GROUP BY decada ORDER BY total_indicacoes DESC LIMIT 1;

-- 8.3)
SELECT FLOOR(ano_cerimonia / 10) * 10 AS decada, COUNT(DISTINCT categoria) AS categorias_unicas 
FROM indicados_ao_oscar GROUP BY decada ORDER BY decada;

-- 8.4)
SELECT ano_cerimonia, COUNT(*) AS indicacoes 
FROM indicados_ao_oscar GROUP BY ano_cerimonia ORDER BY indicacoes DESC LIMIT 1;

-- 8.5) (Utilizando CTE)
WITH ContagemDecadas AS (
    SELECT FLOOR(ano_cerimonia / 10) * 10 AS decada, COUNT(*) AS total FROM indicados_ao_oscar GROUP BY decada
)
SELECT 
    (SELECT total FROM ContagemDecadas ORDER BY decada DESC LIMIT 1) - 
    (SELECT total FROM ContagemDecadas ORDER BY decada ASC LIMIT 1) AS crescimento_absoluto;

-- ==============================================================================
-- NÍVEL 9: Questões Históricas e Sociais
-- ==============================================================================
-- 9.1 & 9.2)
SELECT ano_cerimonia, nome_filme, vencedor 
FROM indicados_ao_oscar WHERE nome_indicado LIKE '%Sidney Poitier%' ORDER BY ano_cerimonia LIMIT 1;

-- 9.3) Nota: O banco base não possui coluna de etnia, requer cruzamento manual de dados históricos.
-- Exemplo de query buscando conhecidos da época:
SELECT nome_indicado, ano_cerimonia FROM indicados_ao_oscar 
WHERE categoria IN ('ACTOR', 'ACTRESS', 'ACTOR IN A LEADING ROLE', 'ACTRESS IN A LEADING ROLE') 
AND ano_cerimonia < 1970 
AND nome_indicado IN ('Sidney Poitier', 'Dorothy Dandridge', 'Hattie McDaniel'); 

-- 9.4) Nota: O banco base não possui coluna de gênero.
SELECT DISTINCT nome_filme FROM indicados_ao_oscar 
WHERE categoria LIKE '%DIRECTING%' AND vencedor = 1 
AND nome_indicado IN ('Kathryn Bigelow', 'Chloé Zhao', 'Jane Campion');

-- 9.5 & 9.6)
SELECT ano_cerimonia, nome_indicado, vencedor 
FROM indicados_ao_oscar 
WHERE ano_cerimonia IN (
    SELECT ano_cerimonia FROM indicados_ao_oscar 
    WHERE nome_indicado IN ('Denzel Washington', 'Jamie Foxx') 
    GROUP BY ano_cerimonia HAVING COUNT(DISTINCT nome_indicado) = 2
) AND nome_indicado IN ('Denzel Washington', 'Jamie Foxx');

-- 9.7)
SELECT ano_cerimonia, nome_filme, COUNT(*) as categorias_vencidas 
FROM indicados_ao_oscar WHERE vencedor = 1 
GROUP BY ano_cerimonia, nome_filme HAVING categorias_vencidas > 1 ORDER BY categorias_vencidas DESC;

-- ==============================================================================
-- NÍVEL 10: Análise Avançada
-- ==============================================================================
-- 10.1)
SELECT a.ano_cerimonia, a.nome_filme 
FROM indicados_ao_oscar a 
JOIN indicados_ao_oscar b ON a.ano_cerimonia = b.ano_cerimonia AND a.nome_filme = b.nome_filme
WHERE a.categoria IN ('BEST PICTURE', 'OUTSTANDING PICTURE') AND a.vencedor = 1
AND b.categoria LIKE '%DIRECTING%' AND b.vencedor = 1;

-- 10.2)
SELECT ano_cerimonia, nome_filme, COUNT(*) AS indicacoes 
FROM indicados_ao_oscar GROUP BY ano_cerimonia, nome_filme ORDER BY indicacoes DESC LIMIT 1;

-- 10.3)
SELECT nome_filme, COUNT(*) AS indicacoes, SUM(vencedor) as vitorias, (SUM(vencedor) / COUNT(*)) * 100 AS taxa_conversao 
FROM indicados_ao_oscar GROUP BY nome_filme HAVING indicacoes >= 5 ORDER BY taxa_conversao DESC LIMIT 1;

-- 10.4)
SELECT DISTINCT a.nome_indicado, a.ano_cerimonia, b.ano_cerimonia AS ano_anterior 
FROM indicados_ao_oscar a 
JOIN indicados_ao_oscar b ON a.nome_indicado = b.nome_indicado AND a.ano_cerimonia = b.ano_cerimonia + 1
WHERE a.nome_indicado IS NOT NULL;

-- 10.5)
SELECT (COUNT(*) / COUNT(DISTINCT ano_cerimonia)) AS media_indicacoes_por_cerimonia FROM indicados_ao_oscar;

-- 10.6)
SELECT a.ano_cerimonia, a.nome_indicado, a.categoria, a.nome_filme 
FROM indicados_ao_oscar a 
JOIN (SELECT ano_cerimonia, nome_filme, COUNT(*) AS qtd_indicacoes FROM indicados_ao_oscar GROUP BY ano_cerimonia, nome_filme HAVING qtd_indicacoes = 1) b 
ON a.ano_cerimonia = b.ano_cerimonia AND a.nome_filme = b.nome_filme 
WHERE a.categoria IN ('ACTOR', 'ACTRESS', 'BEST PICTURE', 'ACTOR IN A LEADING ROLE', 'ACTRESS IN A LEADING ROLE');

-- ==============================================================================
-- NÍVEL 11: Desafios Complexos
-- ==============================================================================
-- 11.1)
SELECT nome_filme, COUNT(*) AS vitorias FROM indicados_ao_oscar WHERE vencedor = 1 GROUP BY nome_filme ORDER BY vitorias DESC LIMIT 10;

-- 11.2)
SELECT nome_indicado, COUNT(*) AS indicacoes FROM indicados_ao_oscar WHERE nome_indicado IS NOT NULL GROUP BY nome_indicado ORDER BY indicacoes DESC LIMIT 10;

-- 11.3)
SELECT nome_indicado, COUNT(*) AS indicacoes FROM indicados_ao_oscar WHERE nome_indicado IS NOT NULL GROUP BY nome_indicado HAVING indicacoes > 5 AND SUM(vencedor) = 0 ORDER BY indicacoes DESC;

-- 11.4)
SELECT categoria, COUNT(DISTINCT nome_indicado) AS vencedores_unicos FROM indicados_ao_oscar WHERE vencedor = 1 GROUP BY categoria ORDER BY vencedores_unicos ASC LIMIT 1;

-- 11.5)
SELECT categoria, (COUNT(*) / COUNT(DISTINCT ano_cerimonia)) AS competitividade FROM indicados_ao_oscar GROUP BY categoria ORDER BY competitividade DESC;

-- 11.6)
SELECT DISTINCT a.nome_indicado, a.nome_filme, a.categoria AS cat_1, b.categoria AS cat_2 
FROM indicados_ao_oscar a 
JOIN indicados_ao_oscar b ON a.nome_indicado = b.nome_indicado AND a.ano_cerimonia != b.ano_cerimonia 
WHERE a.vencedor = 1 AND b.vencedor = 1 AND a.categoria != b.categoria;

-- ==============================================================================
-- NÍVEL 12: Casos Práticos
-- ==============================================================================
-- 12.1)
SELECT nome_filme, COUNT(*) AS vitorias FROM indicados_ao_oscar WHERE vencedor = 1 GROUP BY nome_filme ORDER BY vitorias DESC LIMIT 20;

-- 12.2) (Exemplo usando CTE - Window Function)
WITH FilmesPremiados AS (
    SELECT nome_filme, FLOOR(ano_cerimonia / 10) * 10 AS decada, ROW_NUMBER() OVER(PARTITION BY FLOOR(ano_cerimonia / 10) * 10 ORDER BY RAND()) AS rn 
    FROM indicados_ao_oscar WHERE vencedor = 1 GROUP BY nome_filme, decada
)
SELECT decada, nome_filme FROM FilmesPremiados WHERE rn <= 5 ORDER BY decada DESC;

-- 12.3)
SELECT nome_filme, ano_cerimonia FROM indicados_ao_oscar WHERE vencedor = 1 AND ano_cerimonia <= (YEAR(CURDATE()) - 50) GROUP BY nome_filme, ano_cerimonia ORDER BY ano_cerimonia DESC;

-- 12.4)
SELECT ano_cerimonia, COUNT(*) AS total_premios FROM indicados_ao_oscar WHERE vencedor = 1 GROUP BY ano_cerimonia ORDER BY total_premios DESC LIMIT 5;

-- 12.5) Exemplo: Primeira mulher a ganhar direção
SELECT ano_cerimonia, nome_indicado, nome_filme FROM indicados_ao_oscar WHERE categoria LIKE '%DIRECTING%' AND vencedor = 1 AND nome_indicado IN ('Kathryn Bigelow') ORDER BY ano_cerimonia LIMIT 1;

-- 12.6)
SELECT nome_filme, COUNT(*) AS indicacoes FROM indicados_ao_oscar GROUP BY nome_filme HAVING SUM(vencedor) = 0 ORDER BY indicacoes DESC LIMIT 5;

-- 12.7)
SELECT (SUM(CASE WHEN categoria IN ('BEST PICTURE', 'OUTSTANDING PICTURE') AND vencedor = 1 THEN 1 ELSE 0 END) / COUNT(DISTINCT nome_filme)) * 100 AS probabilidade 
FROM (SELECT nome_filme FROM indicados_ao_oscar GROUP BY nome_filme HAVING COUNT(DISTINCT categoria) = 10) AS filmes_10_cats;

-- 12.8)
SELECT AVG(tentativas_ate_vitoria) AS media_indicacoes_antes_vitoria 
FROM (
    SELECT a.nome_indicado, COUNT(b.ano_cerimonia) AS tentativas_ate_vitoria 
    FROM indicados_ao_oscar a 
    JOIN indicados_ao_oscar b ON a.nome_indicado = b.nome_indicado AND b.ano_cerimonia < a.ano_cerimonia 
    WHERE a.categoria IN ('ACTOR', 'ACTOR IN A LEADING ROLE') AND a.vencedor = 1 GROUP BY a.nome_indicado
) AS sub;

-- 12.9)
SELECT categoria, COUNT(vencedor) / COUNT(DISTINCT nome_indicado) AS repeticoes_por_vencedor 
FROM indicados_ao_oscar WHERE vencedor = 1 AND nome_indicado IS NOT NULL GROUP BY categoria ORDER BY repeticoes_por_vencedor DESC LIMIT 1;

-- ==============================================================================
-- NÍVEL 13: Queries Criativas
-- ==============================================================================
-- 13.1)
SELECT DISTINCT nome_filme FROM indicados_ao_oscar WHERE nome_filme LIKE 'The %' AND vencedor = 1;

-- 13.2)
SELECT DISTINCT nome_indicado FROM indicados_ao_oscar WHERE nome_indicado LIKE '%-%';

-- 13.3)
SELECT ano_cerimonia, categoria, COUNT(*) AS qtd_vencedores FROM indicados_ao_oscar WHERE vencedor = 1 GROUP BY ano_cerimonia, categoria HAVING qtd_vencedores > 1;

-- 13.4)
SELECT nome_filme FROM indicados_ao_oscar WHERE categoria IN ('BEST PICTURE', 'OUTSTANDING PICTURE') AND vencedor = 1 ORDER BY RAND() LIMIT 5;

-- 13.5)
SELECT LENGTH(nome_filme) - LENGTH(REPLACE(nome_filme, ' ', '')) + 1 AS qtd_palavras, COUNT(*) AS frequencia 
FROM indicados_ao_oscar WHERE vencedor = 1 GROUP BY qtd_palavras ORDER BY frequencia DESC;

-- ==============================================================================
-- NÍVEL 14: Desafio Final (Dashboard Completo)
-- ==============================================================================
SELECT 
    (SELECT COUNT(*) FROM indicados_ao_oscar) AS total_indicacoes,
    (SELECT COUNT(DISTINCT ano_cerimonia) FROM indicados_ao_oscar) AS total_cerimonias,
    (SELECT COUNT(*) FROM indicados_ao_oscar WHERE vencedor = 1) AS total_vencedores,
    (SELECT categoria FROM indicados_ao_oscar GROUP BY categoria ORDER BY COUNT(*) DESC LIMIT 1) AS categoria_com_mais_indicacoes,
    (SELECT nome_filme FROM indicados_ao_oscar WHERE vencedor = 1 GROUP BY nome_filme ORDER BY COUNT(*) DESC LIMIT 1) AS filme_mais_premiado,
    (SELECT nome_indicado FROM indicados_ao_oscar WHERE nome_indicado IS NOT NULL GROUP BY nome_indicado ORDER BY COUNT(*) DESC LIMIT 1) AS artista_mais_indicado,
    (SELECT FLOOR(ano_cerimonia / 10) * 10 FROM indicados_ao_oscar GROUP BY FLOOR(ano_cerimonia / 10) * 10 ORDER BY COUNT(*) DESC LIMIT 1) AS decada_mais_premiacoes,
    (SELECT COUNT(DISTINCT categoria) FROM indicados_ao_oscar) AS total_categorias_unicas;

-- FIM DO SCRIPT