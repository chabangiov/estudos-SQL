DROP TABLE IF EXISTS FUNCIONARIO CASCADE;
DROP TABLE IF EXISTS DEPARTAMENTO CASCADE;
DROP TABLE IF EXISTS LOCALIZACAO_DEP CASCADE;
DROP TABLE IF EXISTS PROJETO CASCADE;
DROP TABLE IF EXISTS TRABALHA_EM CASCADE;
DROP TABLE IF EXISTS DEPENDENTE CASCADE;

CREATE TABLE FUNCIONARIO (
  Pnome VARCHAR(50), -- Corrigido de INTEGER para VARCHAR
  Minicial VARCHAR(1),
  Unome VARCHAR(50),
  Cpf INTEGER PRIMARY KEY, -- Adicionada a Chave Primária
  Datanasc DATE,
  Endereco VARCHAR(50),
  Sexo VARCHAR(10),
  Salario INTEGER
);

CREATE TABLE DEPARTAMENTO (
  Dnome VARCHAR(50),
  Dnumero INTEGER PRIMARY KEY, -- Adicionada a Chave Primária
  Cpf_gerente INTEGER REFERENCES FUNCIONARIO(Cpf), -- Adicionada FK do gerente
  Data_inicio_gerente DATE
);

CREATE TABLE LOCALIZACAO_DEP (
  Dnumero INTEGER REFERENCES DEPARTAMENTO(Dnumero), -- Adicionada FK
  Dlocal VARCHAR(50),
  PRIMARY KEY (Dnumero, Dlocal) -- Chave Primária Composta
);

CREATE TABLE PROJETO (
  Projnome VARCHAR(50),
  Projnumero INTEGER PRIMARY KEY, -- Adicionada a Chave Primária
  Projlocal VARCHAR(50),
  Dnum INTEGER REFERENCES DEPARTAMENTO(Dnumero)
);

CREATE TABLE TRABALHA_EM (
  Horas VARCHAR(10),
  Fcpf INTEGER REFERENCES FUNCIONARIO(Cpf),
  Pnr INTEGER REFERENCES PROJETO(Projnumero),
  PRIMARY KEY (Fcpf, Pnr) -- Chave Primária Composta
);

CREATE TABLE DEPENDENTE (
  Fcpf INTEGER REFERENCES FUNCIONARIO(Cpf), -- Adicionada FK
  Nome_dependente VARCHAR(50),
  Sexo VARCHAR(10),
  Datanasc DATE,
  Parentesco VARCHAR(50),
  PRIMARY KEY (Fcpf, Nome_dependente) -- Chave Primária Composta
);

-- 1. Inserir Funcionários primeiro (tabela base sem dependências ativas no seu esquema atual)
INSERT INTO FUNCIONARIO (Pnome, Minicial, Unome, Cpf, Datanasc, Endereco, Sexo, Salario) VALUES
('John', 'B', 'Smith', 123456789, '1965-01-09', '731 Fondren, Houston, TX', 'M', 30000),
('Franklin', 'T', 'Wong', 333445555, '1955-12-08', '638 Voss, Houston, TX', 'M', 40000),
('Alicia', 'J', 'Zelaya', 999887777, '1968-01-19', '3321 Castle, Spring, TX', 'F', 25000),
('Jennifer', 'S', 'Wallace', 987654321, '1941-06-20', '291 Berry, Bellaire, TX', 'F', 43000),
('Ramesh', 'K', 'Narayan', 666884444, '1962-09-15', '975 Fire Oak, Humble, TX', 'M', 38000),
('James', 'E', 'Borg', 888665555, '1937-11-10', '450 Stone, Houston, TX', 'M', 55000);

-- 2. Inserir Departamentos (agora os CPFs dos gerentes já existem no banco)
INSERT INTO DEPARTAMENTO (Dnome, Dnumero, Cpf_gerente, Data_inicio_gerente) VALUES
('Pesquisa', 5, 333445555, '1988-05-22'),
('Administração', 4, 987654321, '1995-01-01'),
('Sede administrativa', 1, 888665555, '1981-06-19');


-- 1) Listar o nome de cada departamento ao lado do primeiro nome do funcionário que o gerencia
--SELECT D.Cpf_gerente AS Nome_Gerente, F.Pnome AS Nome_Funcionario
  --FROM DEPARTAMENTO
  --JOIN FUNCIONARIO ON DEPARTAMENTO.;
  
--Escreva uma consulta que liste o primeiro nome de cada funcionário (Pnome) ao lado do nome do seu respectivo dependente (Nome_dependente). Você precisará usar a chave estrangeira Fcpf da tabela DEPENDENTE para conectá-la à chave primária Cpf do FUNCIONARIO.
SELECT F.Pnome AS PNOME_FUNCIONARIO, D.Nome_dependente AS NOME_DEPENDENTE
FROM FUNCIONARIO F
JOIN DEPENDENTE D ON F.Cpf = D.Fcpf;

--Exiba o primeiro nome do funcionário, o nome do projeto (Projnome) e a quantidade de horas (Horas) que ele dedica a esse projeto. Isso exigirá unir a tabela FUNCIONARIO à tabela de relacionamento TRABALHA_EM, e em seguida, unir o resultado à tabela PROJETO.
SELECT F.Pnome AS PNOME_FUNCIONARIO, P.Projnome AS NOME_PROJETO, T.Horas AS HORAS_DEDICADAS
FROM FUNCIONARIO F
JOIN TRABALHA_EM T ON F.Cpf = T.Fcpf
JOIN PROJETO P ON T.Pnr = P.Projnumero;

--fazer novamente!!

--Exiba o primeiro nome do funcionário, o nome do projeto (Projnome) e a quantidade de horas (Horas) que ele dedica a esse projeto. Isso exigirá unir a tabela FUNCIONARIO à tabela de relacionamento TRABALHA_EM, e em seguida, unir o resultado à tabela PROJETO.
SELECT Pnome, P.Projnome, T.Horas
FROM FUNCIONARIO F
JOIN TRABALHA_EM T ON F.Cpf = T.Fcpf
JOIN PROJETO P ON T.Pnr = P.projnumero;


--Escreva uma consulta que liste o primeiro nome (Pnome) e o endereço (Endereco) de todos os funcionários que trabalham no departamento de 'Pesquisa'.
--Dica: Você precisará cruzar a tabela FUNCIONARIO com a tabela DEPARTAMENTO usando o número do departamento (Dnr = Dnumero) e filtrar pelo nome do departamento.
SELECT F.Pnome, F.Endereco
FROM FUNCIONARIO F
JOIN DEPARTAMENTO D ON F.Dnr = D.Dnumero
WHERE D.Dnome = 'Pesquisa';












