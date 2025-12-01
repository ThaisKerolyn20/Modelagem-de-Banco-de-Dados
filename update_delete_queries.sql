-- Habilitar chaves estrangeiras
PRAGMA foreign_keys = ON;

-- ATUALIZAÇÕES (UPDATE)

-- 1. Atualizar telefone de uma cliente 
UPDATE cliente 
SET telefone = '(11) 98888-9999'
WHERE nome = 'Ana Silva';

-- 2. Atualizar idade de um pet após aniversário
UPDATE pet
SET idade = idade + 1
WHERE nome = 'Thor';

-- 3. Atualizar quantidade de medicamento após uso
UPDATE medicamento
SET quantidade = quantidade - 5
WHERE nome = 'Antibiótico Vet 250mg';

-- EXCLUSÕES (DELETE)

-- 1. Excluir um medicamento vencido (antes da validade)
DELETE FROM medicamento 
WHERE validade < '2024-01-01';

-- 2. Excluir uma aplicação de medicamento específica
DELETE FROM medicamento_aplicado 
WHERE id_aplicacao = 3;

-- 3. Para SQLite, precisamos ser cuidadosos com a ordem devido às constraints
-- Primeiro excluir medicamentos aplicados relacionados às consultas do pet
DELETE FROM medicamento_aplicado 
WHERE id_consulta IN (SELECT id_consulta FROM consulta WHERE id_pet = 8);

-- Depois excluir as consultas
DELETE FROM consulta WHERE id_pet = 8;

-- Finalmente excluir o pet
DELETE FROM pet WHERE id_pet = 8;