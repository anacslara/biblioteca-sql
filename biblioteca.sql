--CRIANDO TABELAS

--criando tabela livros
CREATE TABLE Livros(
id INTEGER PRIMARY KEY AUTOINCREMENT,
titulo TEXT NOT NULL,
autor VARCHAR(50) NOT NULL,
ano_publicacao INTEGER,
genero VARCHAR(35) NOT NULL
);

--criando tabela membros
CREATE TABLE Membros(
id INTEGER PRIMARY KEY AUTOINCREMENT,
nome VARCHAR(100) NOT NULL,
email VARCHAR(60) UNIQUE NOT NULL,
telefone VARCHAR(15) UNIQUE NOT NULL
);


--criando tabela emprestimos
CREATE TABLE Emprestimos(
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    id_livro INTEGER NOT NULL,
    id_membro INTEGER NOT NULL,
    data_emprestimo DATE NOT NULL,
    data_devolucao DATE,
    FOREIGN KEY(id_livro) REFERENCES Livros(id),
    FOREIGN KEY(id_membro) REFERENCES Membros(id) 
);

--INSERINDO DADOS

--inserindo livros
INSERT INTO Livros(titulo, autor, ano_publicacao, genero) VALUES
('1984', 'George Orwell', 1949, 'Ficção Científica'),
('Diário de um Banana', 'Jeff Kinney', 2007, 'Comédia'),
('Alice no País das Maravilhas', 'Lewis Carroll', 1865, 'Fantasia'),
('Para Todos os Garotos que Já Amei', 'Jenny Han', 2014, 'Romance'),
('O Iluminado', 'Stephen King', 1977, 'Terror'),
('Sherlock Holmes: Um Estudo em Vermelho', 'Arthur Conan Doyle', 1887, 'Mistério'),
('A Menina que Roubava Livros', 'Markus Zusak', 2005, 'Drama'),
('Jogos Vorazes', 'Suzanne Collins', 2008, 'Distopia');

--inserindo Membros
INSERT INTO Membros(nome, email, telefone) VALUES
('Ana Clara', 'ana@email.com', '21988880001'),
('Matheus', 'mat@email.com', '21988880002'),
('Michele', 'michele@email.com', '21988880003'),
('Sthefany', 'sthe@email.com', '21988880004');

--inserindo Emprestimos
INSERT INTO Emprestimos(id_livro, id_membro, data_emprestimo, data_devolucao) VALUES
(4, 1, '2026-06-12', NULL), -- livro:Para todos garotos que já amei, membro:Ana
(8, 4, '2026-04-24', '2026-06-05'), -- livro:Jogos vorazes, membro:Sthefany 
(2, 2, '2026-05-01', '2026-05-30'); -- livro:Diario de um banana, membro:Matheus 
