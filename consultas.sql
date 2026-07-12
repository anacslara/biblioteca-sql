--Visualizar livros em ordem alfabetica
SELECT titulo, autor FROM Livros ORDER BY titulo ASC;

--Ver os livros que não foram devolvidos e quem está com eles
SELECT Livros.titulo, Membros.nome, Emprestimos.data_emprestimo FROM Emprestimos
INNER JOIN Livros ON Emprestimos.id_livro = Livros.id
INNER JOIN Membros ON Emprestimos.id_membro = Membros.id
WHERE Emprestimos.data_devolucao IS NULL;

--Ver os livros que estão disponiveis para pegar
SELECT Livros.titulo FROM Livros
LEFT JOIN Emprestimos ON Livros.id = Emprestimos.id_livro 
WHERE Emprestimos.data_devolucao IS NOT NULL
OR Emprestimos.id_livro IS NULL;

--Mostra os membros que nunca pegaram livros
SELECT Membros.* FROM Membros
LEFT JOIN Emprestimos ON Membros.id = Emprestimos.id_membro
WHERE Emprestimos.id_membro IS NULL;

--Mostra os livros que nunca foram emprestados
SELECT Livros.titulo, Livros.autor, Livros.genero FROM Livros
LEFT JOIN Emprestimos ON Livros.id = Emprestimos.id_livro
WHERE Emprestimos.id_livro IS NULL;

--Devolvendo livro de um membro especifico 
UPDATE Emprestimos SET data_devolucao='2026-06-28' WHERE id_membro=1;  --EX: ID 1(ANA CLARA)

Pesquisando livro por uma palavra do titulo
SELECT * FROM Livros WHERE titulo LIKE '%Holmes%'; -- EX: PALAVRA HOLMES

