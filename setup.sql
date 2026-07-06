-- ==============================================================================
-- SETUP DO BANCO DE DADOS - PROJETO OSCAR
-- ==============================================================================

-- Criação do banco de dados
CREATE DATABASE IF NOT EXISTS oscar_database;
USE oscar_database;

-- Criação da tabela principal
CREATE TABLE IF NOT EXISTS indicados_ao_oscar (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ano_filmagem INT,
    ano_cerimonia INT,
    edicao_cerimonia INT,
    categoria VARCHAR(255),
    nome_indicado VARCHAR(255),
    nome_filme VARCHAR(255),
    -- Nasce como VARCHAR para permitir o exercício 7.1 (conversão de tipo)
    vencedor VARCHAR(10) 
);

-- ==============================================================================
-- ATENÇÃO: Se você tiver um arquivo .csv original fornecido no seu curso/trabalho 
-- com os dados de 1928 a 2024, importe ele aqui!
-- Exemplo de comando de importação (descomente e adapte se precisar):
-- 
-- LOAD DATA INFILE '/caminho/para/seu/arquivo/oscar.csv'
-- INTO TABLE indicados_ao_oscar
-- FIELDS TERMINATED BY ',' 
-- ENCLOSED BY '"'
-- LINES TERMINATED BY '\n'
-- IGNORE 1 ROWS
-- (ano_filmagem, ano_cerimonia, edicao_cerimonia, categoria, nome_indicado, nome_filme, vencedor);
-- ==============================================================================