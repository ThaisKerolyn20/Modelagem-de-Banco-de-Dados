--Código criado em sqllite

-- Habilitar chaves estrangeiras
PRAGMA foreign_keys = ON;

-- Inserção de clientes
INSERT INTO cliente (nome, telefone) VALUES
('Ana Silva', '(11) 99999-1111'),
('Carlos Santos', '(11) 98888-2222'),
('Mariana Oliveira', '(11) 97777-3333'),
('João Pereira', '(11) 96666-4444'),
('Fernanda Lima', '(11) 95555-5555');

-- Inserção de pets
INSERT INTO pet (nome, especie, idade, id_cliente) VALUES
('Thor', 'Cachorro', 5, 1),
('Luna', 'Gato', 3, 1),
('Mel', 'Cachorro', 7, 2),
('Frederico', 'Gato', 2, 3),
('Rex', 'Cachorro', 4, 4),
('Bela', 'Gato', 1, 5),
('Tobias', 'Cachorro', 6, 3),
('Nina', 'Cachorro', 2, 2);

-- Inserção de veterinários
INSERT INTO veterinario (nome, crmv) VALUES
('Dr. Paulo Mendes', 'CRMV-SP 12345'),
('Dra. Julia Costa', 'CRMV-SP 67890'),
('Dr. Roberto Alves', 'CRMV-SP 54321');

-- Inserção de consultas
INSERT INTO consulta (data, servico, id_pet, id_veterinario) VALUES
('2024-03-10', 'Consulta de rotina', 1, 1),
('2024-03-12', 'Vacinação anual', 2, 2),
('2024-03-15', 'Exame de sangue', 3, 1),
('2024-03-18', 'Tratamento dermatológico', 4, 3),
('2024-03-20', 'Castração', 5, 2),
('2024-03-22', 'Consulta pós-operatória', 5, 2),
('2024-03-25', 'Exame de urina', 6, 1),
('2024-03-28', 'Aplicação de medicamento', 7, 3);

-- Inserção de medicamentos
INSERT INTO medicamento (nome, validade, quantidade) VALUES
('Antibiótico Vet 250mg', '2025-06-30', 50),
('Anti-inflamatório Canino', '2024-12-15', 30),
('Vermífugo Felino', '2025-03-20', 40),
('Analgésico Vet', '2024-11-10', 25),
('Pomada Dermatológica', '2025-01-15', 20);

-- Inserção de medicamentos aplicados
INSERT INTO medicamento_aplicado (id_consulta, id_medicamento, dose) VALUES
(1, 1, '1 comprimido'),
(3, 2, '2 ml'),
(4, 5, 'Aplicação tópica'),
(8, 3, '1 dose'),
(8, 4, '0.5 ml');