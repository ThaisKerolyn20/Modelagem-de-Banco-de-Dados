--Código criado em sqllite

-- Tabela cliente
CREATE TABLE IF NOT EXISTS cliente (
    id_cliente INTEGER PRIMARY KEY AUTOINCREMENT,
    nome TEXT NOT NULL,
    telefone TEXT NOT NULL
);

-- Tabela pet
CREATE TABLE IF NOT EXISTS pet (
    id_pet INTEGER PRIMARY KEY AUTOINCREMENT,
    nome TEXT NOT NULL,
    especie TEXT NOT NULL,
    idade INTEGER NOT NULL,
    id_cliente INTEGER NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente) ON DELETE CASCADE
);

-- Tabela veterinario
CREATE TABLE IF NOT EXISTS veterinario (
    id_veterinario INTEGER PRIMARY KEY AUTOINCREMENT,
    nome TEXT NOT NULL,
    crmv TEXT NOT NULL UNIQUE
);

-- Tabela consulta
CREATE TABLE IF NOT EXISTS consulta (
    id_consulta INTEGER PRIMARY KEY AUTOINCREMENT,
    data TEXT NOT NULL, -- SQLite usa TEXT para datas no formato YYYY-MM-DD
    servico TEXT NOT NULL,
    id_pet INTEGER NOT NULL,
    id_veterinario INTEGER NOT NULL,
    FOREIGN KEY (id_pet) REFERENCES pet(id_pet) ON DELETE RESTRICT,
    FOREIGN KEY (id_veterinario) REFERENCES veterinario(id_veterinario) ON DELETE RESTRICT
);

-- Tabela medicamento
CREATE TABLE IF NOT EXISTS medicamento (
    id_medicamento INTEGER PRIMARY KEY AUTOINCREMENT,
    nome TEXT NOT NULL,
    validade TEXT NOT NULL, -- TEXT para data
    quantidade INTEGER NOT NULL
);

-- Tabela medicamento_aplicado
CREATE TABLE IF NOT EXISTS medicamento_aplicado (
    id_aplicacao INTEGER PRIMARY KEY AUTOINCREMENT,
    id_consulta INTEGER NOT NULL,
    id_medicamento INTEGER NOT NULL,
    dose TEXT NOT NULL,
    FOREIGN KEY (id_consulta) REFERENCES consulta(id_consulta) ON DELETE CASCADE,
    FOREIGN KEY (id_medicamento) REFERENCES medicamento(id_medicamento) ON DELETE RESTRICT
);