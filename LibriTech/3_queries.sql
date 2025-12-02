-- Consultas de Análise de Dados (SELECT)

-- 1. Listar todos os livros com seus respectivos autores e editoras (Uso de JOIN)
SELECT L.Titulo, A.Nome AS Autor, E.Nome AS Editora
FROM LIVRO L
JOIN LIVRO_AUTOR LA ON L.ISBN = LA.ISBN
JOIN AUTOR A ON LA.ID_Autor = A.ID_Autor
JOIN EDITORA E ON L.ID_Editora = E.ID_Editora;

-- 2. Listar apenas os exemplares que estão disponíveis para empréstimo (Uso de WHERE)
SELECT L.Titulo, EX.Codigo_Barras, EX.Status
FROM EXEMPLAR EX
JOIN LIVRO L ON EX.ISBN = L.ISBN
WHERE EX.Status = 'Disponivel';

-- 3. Mostrar o histórico de empréstimos de um usuário específico ordenado por data (Uso de WHERE e ORDER BY)
SELECT U.Nome, L.Titulo, EMP.Data_Retirada, EMP.Data_Devolucao
FROM EMPRESTIMO EMP
JOIN USUARIO U ON EMP.ID_Usuario = U.ID_Usuario
JOIN EXEMPLAR EX ON EMP.ID_Exemplar = EX.ID_Exemplar
JOIN LIVRO L ON EX.ISBN = L.ISBN
WHERE U.Nome = 'João da Silva'
ORDER BY EMP.Data_Retirada DESC;

-- 4. Contar quantos livros existem por categoria (Função de Agregação e GROUP BY)
SELECT C.Descricao AS Categoria, COUNT(L.ISBN) AS Total_Livros
FROM CATEGORIA C
JOIN LIVRO L ON C.ID_Categoria = L.ID_Categoria
GROUP BY C.Descricao;