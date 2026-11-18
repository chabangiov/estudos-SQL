DROP TABLE IF EXISTS curso CASCADE;
DROP TABLE IF EXISTS professor CASCADE;
DROP TABLE IF EXISTS aluno CASCADE;
DROP TABLE IF EXISTS disciplina CASCADE;
DROP TABLE IF EXISTS aula CASCADE;



CREATE TABLE curso (
    NumCurso INTEGER PRIMARY KEY,
    Nome VARCHAR(50),
    TotalCreditos INTEGER
);

CREATE TABLE professor (
    NumFunc integer primary key,
    Nome varchar(50),
    Admissao date,
    AreaPesquisa varchar(50)
);

CREATE TABLE aluno (
    NumAluno INTEGER PRIMARY KEY,
    Nome VARCHAR(50),
    Endereco VARCHAR(100),
    Cidade VARCHAR(100),
    Telefone VARCHAR(15),
    NumCurso INTEGER, 
    FOREIGN KEY (NumCurso) REFERENCES curso(NumCurso)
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
    Nota numeric(4,2),
    primary key (NumAluno, NumCurso, NumDisp, NumFunc, Semestre),
    foreign key (NumAluno) references aluno(NumAluno),
    foreign key (NumCurso, NumDisp) references disciplina(NumCurso, NumDisp),
    foreign key (NumFunc) references professor(NumFunc)
);

SELECT * FROM curso;
SELECT * FROM professor;
SELECT * FROM aluno;
SELECT * FROM aula;

-- para renomear um atributo
--ALTER TABLE curso RENAME COLUMN TotalCréditos TO TotalCreditos


-- 1. Inserir nas tabelas base (Sem Chaves Estrangeiras)
INSERT INTO curso (NumCurso, Nome, TotalCreditos) 
VALUES (1, 'Ciência da Computação', 240);

INSERT INTO curso (NumCurso, Nome, TotalCreditos) 
VALUES (2, 'Engenharia Elétrica', 260);

INSERT INTO professor (NumFunc, Nome, Admissao, AreaPesquisa) 
VALUES (101, 'Carlos Silva', '1992-05-15', 'Banco de Dados');

INSERT INTO professor (NumFunc, Nome, Admissao, AreaPesquisa) 
VALUES (102, 'Ana Julia', '1995-08-20', 'Matemática Aplicada');


-- 2. Inserir nas tabelas com Dependência Simples
INSERT INTO aluno (NumAluno, Nome, Endereco, Cidade, Telefone, NumCurso) 
VALUES (1001, 'Marcos Casanova', 'Rua A, 123', 'Araguari', '3210-0001', 1);

INSERT INTO aluno (NumAluno, Nome, Endereco, Cidade, Telefone, NumCurso) 
VALUES (1002, 'Ailton Castro', 'Rua B, 456', 'Uberlândia', '3210-0002', 1);

INSERT INTO aluno (NumAluno, Nome, Endereco, Cidade, Telefone, NumCurso) 
VALUES (1003, 'João Naves', 'Av. Central, 789', 'Araguari', '3210-0003', 2);

INSERT INTO disciplina (NumCurso, NumDisp, Nome, QuantCreditos) 
VALUES (1, 10, 'Cálculo I', 60);

INSERT INTO disciplina (NumCurso, NumDisp, Nome, QuantCreditos) 
VALUES (1, 20, 'Cálculo Numérico', 60);


-- 3. Inserir na tabela com Dependência Múltipla (AULA)
-- Nota: O aluno Ailton Castro (1002) receberá uma nota menor que 60 para podermos testar a consulta de reprovação depois
INSERT INTO aula (NumAluno, NumCurso, NumDisp, NumFunc, Semestre, Nota) 
VALUES (1001, 1, 10, 102, '1998/1', 85.50);

INSERT INTO aula (NumAluno, NumCurso, NumDisp, NumFunc, Semestre, Nota) 
VALUES (1001, 1, 20, 101, '1998/1', 75.00);

INSERT INTO aula (NumAluno, NumCurso, NumDisp, NumFunc, Semestre, Nota) 
VALUES (1002, 1, 20, 101, '1998/1', 45.00);

--Inspirado na questão de álgebra relacional sobre listar em quais disciplinas os alunos estão matriculados, monte o equivalente em SQL para listar o nome do aluno e o nome do curso ao qual ele pertence. No modelo relacional fornecido, a tabela Aluno possui a coluna NumCurso que referencia a tabela Curso.
SELECT aluno.Nome AS NOME_ALUNO, curso.Nome AS NOME_CURSO
FROM aluno
JOIN curso ON aluno.NumCurso = curso.NumCurso;
