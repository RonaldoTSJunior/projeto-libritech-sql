-- Povoamento inicial do banco de dados LibriTech

-- 1. Inserindo Editoras
INSERT INTO EDITORA (ID_Editora, Nome, Cidade) VALUES 
(1, 'Pearson', 'São Paulo'),
(2, 'O''Reilly', 'Califórnia'),
(3, 'Novatec', 'Rio de Janeiro');

-- 2. Inserindo Categorias
INSERT INTO CATEGORIA (ID_Categoria, Descricao) VALUES 
(1, 'Tecnologia'),
(2, 'Ficção'),
(3, 'Ciências Exatas');

-- 3. Inserindo Autores
INSERT INTO AUTOR (ID_Autor, Nome, Nacionalidade) VALUES 
(1, 'Ramez Elmasri', 'Egípcio'),
(2, 'Shamkant Navathe', 'Americano'),
(3, 'Machado de Assis', 'Brasileiro'),
(4, 'Robert C. Martin', 'Americano');

-- 4. Inserindo Livros
INSERT INTO LIVRO (ISBN, Titulo, Ano, ID_Editora, ID_Categoria) VALUES 
('9788543025', 'Sistemas de Banco de Dados', 2018, 1, 1),
('9788575228', 'Código Limpo', 2009, 3, 1),
('9788520926', 'Dom Casmurro', 1899, 3, 2);

-- 5. Vinculando Autores aos Livros (Tabela Associativa)
INSERT INTO LIVRO_AUTOR (ISBN, ID_Autor) VALUES 
('9788543025', 1), -- Elmasri escreveu Banco de Dados
('9788543025', 2), -- Navathe escreveu Banco de Dados (Coautoria)
('9788575228', 4), -- Robert Martin escreveu Código Limpo
('9788520926', 3); -- Machado escreveu Dom Casmurro

-- 6. Inserindo Exemplares Físicos
INSERT INTO EXEMPLAR (ID_Exemplar, ISBN, Status, Codigo_Barras) VALUES 
(101, '9788543025', 'Disponivel', 'BARRA001'),
(102, '9788543025', 'Emprestado', 'BARRA002'),
(103, '9788575228', 'Disponivel', 'BARRA003'),
(104, '9788520926', 'Danificado', 'BARRA004');

-- 7. Inserindo Usuários
INSERT INTO USUARIO (ID_Usuario, Nome, CPF, Tipo_Vinculo) VALUES 
(1, 'João da Silva', '12345678901', 'Aluno'),
(2, 'Maria Oliveira', '98765432100', 'Professor'),
(3, 'Carlos Souza', '45678912300', 'Aluno');

-- 8. Inserindo Empréstimos
INSERT INTO EMPRESTIMO (ID_Emprestimo, Data_Retirada, Data_Devolucao, ID_Usuario, ID_Exemplar, Valor_Multa) VALUES 
(1, '2024-04-01', '2024-04-15', 1, 102, 0.00), -- Empréstimo Ativo
(2, '2024-03-01', '2024-03-10', 2, 103, 0.00), -- Devolvido no prazo
(3, '2024-02-01', '2024-02-20', 3, 104, 5.50); -- Devolvido com atraso (multa)