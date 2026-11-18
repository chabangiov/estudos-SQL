DROP TABLE IF EXISTS aula CASCADE;
DROP TABLE IF EXISTS aluno CASCADE;
DROP TABLE IF EXISTS disciplina CASCADE;
DROP TABLE IF EXISTS professor CASCADE;
DROP TABLE IF EXISTS curso CASCADE;

CREATE TABLE curso (
    NumCurso integer primary key,
    Nome varchar(50),
    TotalCreditos integer
);

CREATE TABLE professor (
    NumFunc integer primary key,
    Nome varchar(50),
    Admissao date,
    AreaPesquisa varchar(50)
);

CREATE TABLE aluno (
    NumAluno integer primary key,
    Nome varchar(50),
    Endereco varchar(100),
    Cidade varchar(50),
    Telefone varchar(15),
    NumCurso integer,
    foreign key (NumCurso) references curso(NumCurso)
);

CREATE TABLE disciplina (
    NumCurso integer,
    NumDisp integer,
    Nome varchar(50),
    QuantCreditos integer,
    primary key (NumCurso, NumDisp),
    foreign key (NumCurso) references curso(NumCurso)
);

CREATE TABLE aula (
    NumAluno integer,
    NumCurso integer,
    NumDisp integer,
    NumFunc integer,
    Semestre varchar(10),
    Nota DECIMAL(5,2) CHECK (Nota >= 0 AND Nota <= 100),
    primary key (NumAluno, NumCurso, NumDisp, NumFunc, Semestre),
    foreign key (NumAluno) references aluno(NumAluno),
    foreign key (NumCurso, NumDisp) references disciplina(NumCurso, NumDisp),
    foreign key (NumFunc) references professor(NumFunc)
);

INSERT INTO curso (NumCurso, Nome, TotalCreditos)
     VALUES (1, 'Ciência da Computação', 240),
	    (2, 'Sistemas de Informação', 120),
	    (3, 'Inteligêcia Artificial', 280),
            (4, 'Curso Temporário', 10);

INSERT INTO aluno (NumAluno, Nome, Endereco, Cidade, Telefone, NumCurso)
     VALUES (101, 'Giovani', 'Rua Central, 123', 'Uberaba', '9999-8888', 1),
            (102, 'João Paulo', 'Rua 10', 'Araguari', '4444-3333', 2),
            (103, 'Gabriel', 'Avenida Jones, 7', 'Araguari', '7777-2222', 3);

INSERT INTO aluno (NumAluno, Nome, NumCurso)
     VALUES (500, 'Lucas', 1); -- Não poderíamos colocar um (NumCurso)=(99), pois não existe um curso com esse número na tabela

DELETE FROM Curso WHERE NumCurso = 1;

INSERT INTO disciplina (NumCurso, NumDisp, Nome, QuantCreditos)
     VALUES (1, 10, 'Banco de Dados', 60);

INSERT INTO professor (NumFunc, Nome, Admissao, AreaPesquisa)
     VALUES (1, 'Humberto', '2018-11-11', 'Banco de Dados'),
            (2, 'Stephane', '1992-11-11', 'Padrões de Projetos');


-- desafio 1) Todos os cursos da Universidade.
SELECT * FROM curso;

DELETE FROM Curso WHERE NumCurso = 4; -- podemos remover apenas os cursos que não tem nenhum aluno ligado a ele!

SELECT * FROM curso;

-- desafio 2) Quais os nomes e telefones de alunos da cidade de Araguari em ordem decrescente de nome.
SELECT Nome, Cidade FROM aluno WHERE Cidade = 'Araguari' ORDER BY Nome DESC;

-- desafio 3) Quais os nomes de professores que foram contratados antes de 01/jan/1993. ('YYY-MM-DD')
SELECT Nome, Admissao FROM professor WHERE Admissao < '1993-01-01';

-- desafio 4) Quais os nomes de alunos que iniciam com a letra 'J'.
SELECT Nome FROM aluno WHERE Nome LIKE 'J%';

SELECT aluno.Nome AS Nome_Aluno, curso.Nome AS Nome_Curso 
FROM aluno
JOIN curso ON aluno.NumCurso = curso.NumCurso;
