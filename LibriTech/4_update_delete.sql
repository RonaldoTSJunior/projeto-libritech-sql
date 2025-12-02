-- Manipulação de Dados: Atualizações e Exclusões

-- === ATUALIZAÇÕES (UPDATE) ===

-- 1. Alterar o status de um exemplar para 'Manutencao'
UPDATE EXEMPLAR
SET Status = 'Manutencao'
WHERE Codigo_Barras = 'BARRA004';

-- 2. Atualizar o valor da multa de um empréstimo específico
UPDATE EMPRESTIMO
SET Valor_Multa = 7.00
WHERE ID_Emprestimo = 3;

-- 3. Corrigir o nome de um autor que foi cadastrado errado
UPDATE AUTOR
SET Nome = 'Robert Cecil Martin'
WHERE Nome = 'Robert C. Martin';


-- === EXCLUSÕES (DELETE) ===

-- 1. Excluir um empréstimo antigo (limpeza de histórico)
-- Cuidado: Só exclua se não ferir regras de auditoria.
DELETE FROM EMPRESTIMO
WHERE ID_Emprestimo = 2;

-- 2. Excluir um exemplar que foi perdido (não está mais na biblioteca)
-- Nota: O exemplar não pode ter empréstimos ativos vinculados a ele (Integridade Referencial)
DELETE FROM EXEMPLAR
WHERE ID_Exemplar = 101;

-- 3. Excluir uma categoria que não está sendo usada
-- (Supondo que criamos uma categoria errada antes)
INSERT INTO CATEGORIA (ID_Categoria, Descricao) VALUES (99, 'Teste Errado'); -- Criando para apagar
DELETE FROM CATEGORIA
WHERE ID_Categoria = 99;