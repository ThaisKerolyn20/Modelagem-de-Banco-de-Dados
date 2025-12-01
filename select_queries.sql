-- Habilitar chaves estrangeiras
PRAGMA foreign_keys = ON;

-- 1. Listar todos os pets com seus respectivos tutores
SELECT 
    p.nome AS pet_nome,
    p.especie,
    p.idade,
    c.nome AS tutor_nome,
    c.telefone
FROM pet p
INNER JOIN cliente c ON p.id_cliente = c.id_cliente
ORDER BY p.nome;

-- 2. Consultas agendadas para março de 2024 com veterinário responsável
SELECT 
    cons.data,
    cons.servico,
    p.nome AS pet_nome,
    v.nome AS veterinario_nome
FROM consulta cons
INNER JOIN pet p ON cons.id_pet = p.id_pet
INNER JOIN veterinario v ON cons.id_veterinario = v.id_veterinario
WHERE cons.data BETWEEN '2024-03-01' AND '2024-03-31'
ORDER BY cons.data DESC;

-- 3. Medicamentos aplicados em consultas específicas
SELECT 
    c.data,
    p.nome AS pet_nome,
    m.nome AS medicamento,
    ma.dose
FROM medicamento_aplicado ma
INNER JOIN consulta c ON ma.id_consulta = c.id_consulta
INNER JOIN medicamento m ON ma.id_medicamento = m.id_medicamento
INNER JOIN pet p ON c.id_pet = p.id_pet
ORDER BY c.data;

-- 4. Pets que são gatos e têm mais de 3 anos
SELECT 
    nome,
    especie,
    idade,
    (SELECT nome FROM cliente WHERE id_cliente = pet.id_cliente) AS tutor
FROM pet
WHERE especie = 'Gato' AND idade > 3
LIMIT 10;

-- 5. Número de consultas por veterinário
SELECT 
    v.nome,
    COUNT(c.id_consulta) AS total_consultas
FROM veterinario v
LEFT JOIN consulta c ON v.id_veterinario = c.id_veterinario
GROUP BY v.id_veterinario
ORDER BY total_consultas DESC;