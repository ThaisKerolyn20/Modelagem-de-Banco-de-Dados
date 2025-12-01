# Sistema de Gestão para Clínica Veterinária - SQL

Implementação do banco de dados relacional para a Clínica Veterinária "Patinhas & Lambeijos", com scripts SQL completos para criação, povoamento e manipulação de dados.

## 📋 Sobre o Projeto

Este projeto implementa o modelo lógico normalizado (1FN, 2FN, 3FN) do sistema de gestão veterinária, com foco na manipulação de dados através da linguagem SQL (DML).

## 🗃️ Estrutura do Banco

<img width="886" height="746" alt="image" src="https://github.com/user-attachments/assets/79ed3277-0cae-4517-b6b2-8488373a7322" />


**Tabelas:**
- `cliente` - Tutores dos pets
- `pet` - pets cadastrados
- `veterinario` - Profissionais da clínica
- `consulta` - Registros de atendimentos
- `medicamento` - Medicamentos em estoque
- `medicamento_aplicado` - Relacionamento N:N entre consulta e medicamento

