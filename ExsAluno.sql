DROP TABLE IF EXISTS Aula CASCADE;
DROP TABLE IF EXISTS DisciplinaCurso CASCADE;
DROP TABLE IF EXISTS Aluno CASCADE;
DROP TABLE IF EXISTS Disciplina CASCADE;
DROP TABLE IF EXISTS Professor CASCADE;
DROP TABLE IF EXISTS Curso CASCADE;

CREATE TABLE Curso (
    NumCurso INTEGER PRIMARY KEY,
    Nome VARCHAR(50),
    TotalCréditos INTEGER
);

CREATE TABLE Professor (
    NumFunc INTEGER PRIMARY KEY,
    Nome VARCHAR(50),
    Admissao DATE,
    AreaPesquisa VARCHAR(50)
);

CREATE TABLE Disciplina (
    NumDisp INTEGER PRIMARY KEY,
    Nome VARCHAR(50),
    QuantCreditos INTEGER
);

CREATE TABLE Aluno (
    NumAluno INTEGER PRIMARY KEY,
    Nome VARCHAR(50),
    Endereco VARCHAR(100),
    Cidade VARCHAR(50),
    Telefone VARCHAR(15),
    NumCurso INTEGER,
    FOREIGN KEY (NumCurso) REFERENCES Curso(NumCurso)
);

CREATE TABLE DisciplinaCurso (
    NumDisp INTEGER,
    NumCurso INTEGER,
    PRIMARY KEY (NumDisp, NumCurso),
    FOREIGN KEY (NumDisp) REFERENCES Disciplina(NumDisp),
    FOREIGN KEY (NumCurso) REFERENCES Curso(NumCurso)
);

CREATE TABLE Aula (
    NumAluno INTEGER,
    NumDisp INTEGER,
    NumFunc INTEGER,
    Semestre VARCHAR(10),
    Nota NUMERIC(4,2),
    PRIMARY KEY (NumAluno, NumDisp, NumFunc, Semestre),
    FOREIGN KEY (NumAluno) REFERENCES Aluno(NumAluno),
    FOREIGN KEY (NumDisp) REFERENCES Disciplina(NumDisp),
    FOREIGN KEY (NumFunc) REFERENCES Professor(NumFunc)
);

-- 1. Inserir nas Tabelas Independentes
INSERT INTO Curso (NumCurso, Nome, TotalCréditos) VALUES 
(1, 'Ciência da Computação', 240),
(2, 'Engenharia Elétrica', 260);

INSERT INTO Professor (NumFunc, Nome, Admissao, AreaPesquisa) VALUES 
(101, 'Carlos Silva', '1992-05-15', 'Banco de Dados'),
(102, 'Ana Julia', '1995-08-20', 'Matemática Aplicada');

INSERT INTO Disciplina (NumDisp, Nome, QuantCreditos) VALUES 
(10, 'Cálculo I', 60),
(20, 'Cálculo Numérico', 60),
(30, 'Banco de Dados', 60);

-- 2. Inserir Alunos (Depende de Curso)
INSERT INTO Aluno (NumAluno, Nome, Endereco, Cidade, Telefone, NumCurso) VALUES 
(1001, 'Marcos Casanova', 'Rua A, 123', 'Araguari', '3210-0001', 1),
(1002, 'Ailton Castro', 'Rua B, 456', 'Uberlândia', '3210-0002', 1),
(1003, 'João Naves', 'Av. Central', 'Araguari', '3210-0003', 2);

-- 3. Inserir DisciplinaCurso (Depende de Curso e Disciplina)
INSERT INTO DisciplinaCurso (NumDisp, NumCurso) VALUES 
(10, 1), -- Cálculo I em Computação
(20, 1), -- Cálculo Numérico em Computação
(10, 2); -- Cálculo I em Elétrica

-- 4. Inserir Aulas (Depende de Aluno, Disciplina e Professor)
INSERT INTO Aula (NumAluno, NumDisp, NumFunc, Semestre, Nota) VALUES 
(1001, 10, 102, '1998/1', 85.50), -- Marcos passou em Cálculo I
(1001, 20, 101, '1998/1', 75.00), -- Marcos passou em Cálculo Numérico
(1002, 10, 102, '1998/1', 45.00), -- Ailton reprovou em Cálculo I
(1002, 20, 101, '1998/1', 55.00); -- Ailton reprovou em Cálculo Numérico

--a) Todos os cursos da universidade. Resposta: SELECT * FROM CURSO;
SELECT * FROM CURSO;

--b) Quais os nomes e telefones de alunos da cidade de Araguari em ordem decrescente de nome.
SELECT Nome, Telefone
FROM ALUNO 
WHERE Cidade = 'Araguari' ORDER BY Nome DESC;

--c) Quais os nomes de professores que foram contratados antes de 01/jan/1993.
SELECT Nome
FROM PROFESSOR
WHERE Admissao < '1993-01-01';

--d) Quais os nomes de alunos que iniciam com a letra 'J'.
SELECT Nome
FROM ALUNO
WHERE Nome LIKE 'J%';

--e) Quais os nomes das disciplinas do curso de Ciência da Computação.
SELECT D.NOME
  FROM DISCIPLINA D 
  JOIN DISCIPLINACURSO DC ON D.NUMDISP = DC.NUMDISP
  JOIN CURSO C ON DC.NUMCURSO = C.NUMCURSO
 WHERE C.NOME = 'CIENCIA COMPUTACAO';

--f) Quais os nomes dos cursos que possuem no curriculum a disciplina Cálculo I.
SELECT C.Nome
FROM CURSO C
JOIN DisciplinaCurso DC ON C.NumCurso = DC.NumCurso
JOIN Disciplina D ON DC.NumDisp = D.NumDisp
WHERE D.Nome = 'Cálculo I';

--g) Quais os nomes das disciplinas que o aluno Marcos Casanova cursou no 1º semestre de 1998.
SELECT D.Nome
FROM DISCIPLINA D
JOIN AULA AU ON D.NumDisp = AU.NumDisp
JOIN ALUNO AL ON AU.NumAluno = AL.NumAluno
WHERE AL.Nome = 'Marcos Casanova' AND AU.Semestre = '1998/1';

--h) Quais os nomes das disciplinas que o aluno Ailton Castro reprovou (Nota < 60).
SELECT D.Nome
FROM Disciplina D
JOIN AULA AU ON D.NumDisp = AU.NumDisp
JOIN ALUNO AL ON AU.NumAluno = AL.NumAluno
WHERE AL.Nome = 'Ailton Castro' AND AU.Nota < 60;

--i) Quais os nomes de alunos reprovados na disciplina de Cálculo Numérico no 1º semestre de 1998.
SELECT Al.Nome
FROM ALUNO Al
JOIN AULA Au ON Al.NumAluno = Au.NumAluno
JOIN DISCIPLINA D ON Au.NumDisp = D.NumDisp
WHERE D.Nome = 'Cálculo I' AND Au.Semestre = '1990/1';

--m) Qual o nome do aluno que obteve maior nota na disciplina de Engenharia de Software no 1º semestre de 1998. Deve retornar o nome e a nota do aluno.
SELECT Al.Nome, Au.Nota
FROM ALUNO Al
JOIN AULA Au ON Al.NumAluno = Au.NumAluno
JOIN DISCIPLINA D ON Au.NumDisp = D.NumDisp
WHERE D.Nome = 'Engenharia de Software' 
  AND Au.Semestre = '1998/1'
  AND Au.Nota = (
  		 SELECT MAX(Nota) 
  		 FROM Aula A2
  		 JOIN Disciplina D2 ON A2.NumDisp = D2.NumDisp
  		 WHERE D2.Nome = 'Engenharia de Software' AND A2.Semestre = '1998/1'
  		 );
  		 


--x) Quais os nomes de alunos que já completaram 70 créditos (considerar somente os aprovados na disciplina). Deve retornar os nomes dos alunos e a quantidade de créditos.
SELECT Al.Nome AS NOME_ALUNO, C.TotalCreditos AS CRÉDITOS
FROM ALUNO Al
JOIN CURSO C ON Al.NumCurso = C.NumCurso
WHERE C.TotalCréditos >= 70;

