DROP TABLE IF EXISTS região CASCADE;
DROP TABLE IF EXISTS vinícola CASCADE;
DROP TABLE IF EXISTS vinho CASCADE;

CREATE TABLE região (
    região_id        smallint     NOT NULL PRIMARY KEY,
    nome_região      varchar(100) NOT NULL,
    mapa_região      bytea       ,
    descrição_região text
);

CREATE TABLE vinícola (
    vinícola_id smallint NOT NULL ,
    nome_vinícola varchar(100) NOT NULL ,
    descrição_vinícola text ,
    fone_vinícola varchar(15) ,
    fax_vinícola varchar(15) ,
    região_id smallint NOT NULL,
    PRIMARY KEY (vinícola_id),
    FOREIGN KEY (região_id) REFERENCES região(região_id)
); 

CREATE TABLE vinho (
    vinho_id smallint NOT NULL ,
    nome_vinho varchar(50) NOT NULL ,
    tipo_vinho varchar(10) DEFAULT 'seco' NOT NULL,
    ano_vinho integer CHECK (ano_vinho > 1970),
    descrição_vinho text ,
    preço DECIMAL(7,2),
    vinícola_id smallint NOT NULL,
    PRIMARY KEY (vinho_id),
    UNIQUE (nome_vinho),
    FOREIGN KEY (vinícola_id) REFERENCES vinícola(vinícola_id)
);

INSERT INTO região (região_id, nome_região)
     VALUES (34, 'Uberaba/MG'),
            (54, 'Formosa/GO');
     
INSERT INTO vinícola (vinícola_id, nome_vinícola, descrição_vinícola, fone_vinícola, região_id)
     VALUES (1, 'Primeira Vinícula', 'Vinícola mais antiga', '8888-2222',  34),
            (2, 'Segunda Vinícola', 'Vinícola mais moderna', '4444-5555', 54);

INSERT INTO vinho (vinho_id, nome_vinho, tipo_vinho, preço, vinícola_id)
	VALUES (10, 'Amanda', 'tinto', 100.00, 1);
















