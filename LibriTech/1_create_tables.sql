-- Criação do Banco de Dados para o cenário LibriTech

-- Tabela EDITORA
CREATE TABLE EDITORA (
    ID_Editora INT PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Cidade VARCHAR(50)
);

-- Tabela CATEGORIA
CREATE TABLE CATEGORIA (
    ID_Categoria INT PRIMARY KEY,
    Descricao VARCHAR(50) NOT NULL
);

-- Tabela AUTOR
CREATE TABLE AUTOR (
    ID_Autor INT PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Nacionalidade VARCHAR(50)
);

-- Tabela LIVRO
CREATE TABLE LIVRO (
    ISBN VARCHAR(13) PRIMARY KEY,
    Titulo VARCHAR(150) NOT NULL,
    Ano INT,
    ID_Editora INT,
    ID_Categoria INT,
    FOREIGN KEY (ID_Editora) REFERENCES EDITORA(ID_Editora),
    FOREIGN KEY (ID_Categoria) REFERENCES CATEGORIA(ID_Categoria)
);

-- Tabela Associativa LIVRO_AUTOR (N:M)
CREATE TABLE LIVRO_AUTOR (
    ISBN VARCHAR(13),
    ID_Autor INT,
    PRIMARY KEY (ISBN, ID_Autor),
    FOREIGN KEY (ISBN) REFERENCES LIVRO(ISBN),
    FOREIGN KEY (ID_Autor) REFERENCES AUTOR(ID_Autor)
);

-- Tabela EXEMPLAR
CREATE TABLE EXEMPLAR (
    ID_Exemplar INT PRIMARY KEY,
    ISBN VARCHAR(13),
    Status VARCHAR(20) DEFAULT 'Disponivel', -- Ex: Disponivel, Emprestado, Danificado
    Codigo_Barras VARCHAR(20) UNIQUE,
    FOREIGN KEY (ISBN) REFERENCES LIVRO(ISBN)
);

-- Tabela USUARIO
CREATE TABLE USUARIO (
    ID_Usuario INT PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    CPF CHAR(11) UNIQUE,
    Tipo_Vinculo VARCHAR(20) -- Ex: Aluno, Professor
);

-- Tabela EMPRESTIMO
CREATE TABLE EMPRESTIMO (
    ID_Emprestimo INT PRIMARY KEY,
    Data_Retirada DATE NOT NULL,
    Data_Devolucao DATE,
    ID_Usuario INT,
    ID_Exemplar INT,
    Valor_Multa DECIMAL(10, 2) DEFAULT 0.00,
    FOREIGN KEY (ID_Usuario) REFERENCES USUARIO(ID_Usuario),
    FOREIGN KEY (ID_Exemplar) REFERENCES EXEMPLAR(ID_Exemplar)
);