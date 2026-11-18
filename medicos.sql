CREATE TABLE MEDICO (
    CRM INTEGER PRIMARY KEY,
    CPF INTEGER,
    Telefone_Res VARCHAR(15),
    Telefone_Celular VARCHAR(15),
    Telefone_Consultorio VARCHAR(15),
    Nome VARCHAR(40),
    Salario FLOAT,
    Rua VARCHAR(30),
    Numero INTEGER,
    Cidade VARCHAR(20),
    Estado VARCHAR(2)
);

CREATE TABLE SETOR (
    Sigla VARCHAR(5) PRIMARY KEY,
    Nome  VARCHAR(40),
    CRM INTEGER FOREIGN KEY,
    Data_Inicio DATE
);

CREATE TABLE TRABALHA (
    Sigla VARCHAR(5)= PRIMARY FOREIGN KEY,
    CRM INTEGER PRIMARY FOREIGN KEY,
    Especialidade VARCHAR(20)
);

CREATE TABLE MATERIAL (
    CodMat INTEGER PRIMARY KEY,
    Nacionalidade VARCHAR(20),
    Nome VARCHAR(40)
);

CREATE TABLE PROCEDIMENTO (
    CodProc INTEGER PRIMARY KEY,
    Nome VARCHAR(40),
    Custo FLOAT,
    Sigla VARCHAR(5) FOREIGN KEY
);



--* 1) Listar a quantidade total de médicos
--SELECT COUNT(* FROM medico);

--* 2) Listar o nome dos procedimentos e quantos materiais cada um utiliza
--SELECT P.Nome, COUNT(*) AS qtde
--FROM PROCEDIMENTO P JOIN UTILIZA U ON P.CodProc = U.CodProc
--                    JOIN MATERIAL M ON U.CodMat = M.CodMat
--GROUP BY P.CodProc, P.Nome
-- 2a) Listar o nome dos procedimentos e quantos materiais cada um utiliza para procedimentos com SOMA DOS VALORES DOS MATERIAIS MAIOR QUE 100
--SELECT P.Nome, COUNT(CodProc) AS QTDE
--FROM PROCEDIMENTO P 
--JOIN UTILIZA U ON


--* Listar a média de salário por setor
SELECT S.Nome AS SETOR, AVG(M.Salario) AS MÉDIA_SAlARIAL
FROM SETOR S
JOIN MEDICO ON S.CRM = M.CRM;













/*
SELECT AVG(Salario)
FROM SETOR S, TRABALHA T, MEDICO M
WHERE S.Sigla = T.Sigla
AND T.CRM = 

--* Listar o nome e o custo do procedimento mais barato
SELECT NOME, CUSTO
  FROM PROCEDIMENTO
 WHERE CUSTO = ( SELECT MIN(CUSTO) FROM PROCEDIMENTO);

SELECT MIN(CUSTO) FROM PROCEDIMENTO --NÃO RESPONDE

SELECT NOME, CUSTO FROM PROCEDIMENTO --NÃO RESPONDE

--* Listar os nomes dos setores nos quais existam mais de 10 médicos trabalhando
SELECT S.SIGLA, S.NOME, COUNT (*)
FROM SETOR S JOIN TRABALHA T ON S.SIGLA = T.SIGLA JOIN MEDICO M ON T.CRM = M.CRM
GROUP BY S.SIGLA, S.NOME
HAVING COUNT(*) > 10;
*/
