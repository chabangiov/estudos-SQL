DROP TABLE IF EXISTS PACIENTE CASCADE;
DROP TABLE IF EXISTS CONSULTA CASCADE;
DROP TABLE IF EXISTS MEDICO CASCADE;

CREATE TABLE PACIENTE (
	CPF VARCHAR(50),
	NOME VARCHAR(50),
	DATANASCIMENTO DATE,
	ENDERECO VARCHAR(50),
	PRIMARY KEY (CPF)
);

CREATE TABLE MEDICO (
	CRM INTEGER,
	UF VARCHAR(50),
	NOME VARCHAR(50),
	CPF VARCHAR(50),
	ENDERECO VARCHAR(50),
	TELEFONE VARCHAR(50),
	PRIMARY KEY (CRM, UF)
);

CREATE TABLE CONSULTA (
	CPF VARCHAR(50),
	CODIGOCONVENIO INTEGER,
	CRM INTEGER,
	UF VARCHAR(50),
	DATA DATE,
	HORARIO VARCHAR(10),
	VALOR DECIMAL (6,2),
	PRIMARY KEY (CPF, CODIGOCONVENIO, CRM, UF, DATA),
	FOREIGN KEY (CPF) REFERENCES PACIENTE(CPF),
	FOREIGN KEY (CRM, UF) REFERENCES MEDICO(CRM, UF)
);

-- Inserções populando o banco de dados (A ordem importa devido às chaves estrangeiras)
INSERT INTO PACIENTE (CPF, NOME, DATANASCIMENTO, ENDERECO) VALUES
('111', 'Ana Silva', '1990-05-10', 'Rua A'),
('222', 'Carlos Souza', '1985-08-22', 'Rua B');

INSERT INTO MEDICO (CRM, UF, NOME, CPF, ENDERECO, TELEFONE) VALUES
(1234, 'MG', 'João', '333', 'Rua C', '9999-1111'),
(5678, 'MG', 'Maria', '444', 'Rua D', '8888-2222'),
(3456, 'go', 'Amanda', NULL, 'Rua F', '9191-8686');

INSERT INTO CONSULTA (CPF, CODIGOCONVENIO, CRM, UF, DATA, HORARIO, VALOR) VALUES
('111', 1, 1234, 'MG', '2015-01-20', '10:00', 150.00),
('222', 2, 5678, 'MG', '2015-01-20', '09:00', 200.00),
('111', 1, 5678, 'MG', '2015-01-20', '11:00', NULL), -- Nulo (será ignorado na contagem da query 2)
('222', 2, 1234, 'MG', '2015-01-21', '14:00', 100.00),
('111', 1, 1234, 'MG', '2015-01-21', '15:00', 150.00);

SELECT * FROM PACIENTE;
SELECT * FROM MEDICO;
SELECT * FROM CONSULTA;

-- ========================== PARTE 1 =====================================
-- 1) Buscar o nome e o CPF dos pacientes que nasceram na década de 90.
SELECT NOME, CPF FROM PACIENTE
 WHERE DATANASCIMENTO >= '1990-01-01' AND DATANASCIMENTO < '1991-01-01';
 
-- 2) Buscar os médicos com nomes que iniciam com “J”
SELECT NOME FROM MEDICO
 WHERE NOME LIKE 'J%' OR NOME LIKE 'J%';

-- 3) Buscar os médicos com nomes que iniciam com as letras de “A” a “F”
--    ordenado por nome
SELECT * FROM MEDICO
 WHERE NOME >= 'A%' AND NOME < 'G%'
 ORDER BY NOME ASC;
 
-- 4) Buscar os médicos com campo CPF com valor nulo
SELECT * FROM MEDICO
WHERE CPF IS NULL;

-- 5) Buscar as consultas que custaram entre 200 e 300.
SELECT * FROM CONSULTA
 WHERE VALOR >= 200 AND VALOR <= 300;

-- ========================== PARTE 2 =====================================
-- 1) Buscar os nomes dos médicos e dos pacientes das consultas agendadas
--    para 20/01/15 ordenados pelo nome do médico e pelo horário da
--    consulta
SELECT M.NOME AS NOME_MEDICO, P.NOME AS NOME_PACIENTE, C.HORARIO 
  FROM CONSULTA C
 INNER JOIN MEDICO M ON (C.CRM = M.CRM AND C.UF = M.UF)
 INNER JOIN PACIENTE P ON (C.CPF = P.CPF)
 WHERE DATA = '2015-01-20'
 ORDER BY M.NOME ASC, C.HORARIO ASC;

-- 2) Buscar o número de consultas que cada médico realizou em cada data,
--    bem como o valor total recebido em cada data. Considere que
--    consultas realizadas são aquelas que tem valor diferente de nulo.
--    Ordenar por médico e data.
SELECT 
    M.NOME AS NOME_MEDICO, 
    C.DATA,
    COUNT(C.HORARIO) AS TOTAL_CONSULTAS_REALIZADAS,
    SUM(C.VALOR) AS FATURAMENTO_TOTAL
FROM MEDICO M
INNER JOIN CONSULTA C ON (M.CRM = C.CRM AND M.UF = C.UF)
WHERE C.VALOR IS NOT NULL
GROUP BY M.CRM, M.UF, M.NOME, C.DATA
ORDER BY M.NOME ASC, C.DATA ASC;




