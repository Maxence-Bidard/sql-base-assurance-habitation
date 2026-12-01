CREATE TABLE Region (
    Code_dep_code_commune VARCHAR(6) NOT NULL,
    reg_code VARCHAR(2) NOT NULL,
    reg_nom VARCHAR(26) NOT NULL,
    aca_nom VARCHAR(24) NOT NULL,
    dep_nom VARCHAR(43) NOT NULL,
    com_nom_maj_court VARCHAR(32) NOT NULL,
    dep_code VARCHAR(3) NOT NULL,
    dep_nom_num VARCHAR(49) NOT NULL,
    PRIMARY KEY (Code_dep_code_commune)
);

CREATE TABLE Contrat (
    Contrat_ID INTEGER NOT NULL,
    No_voie INTEGER NOT NULL,
    B_T_Q VARCHAR(1) NOT NULL,
    Type_de_voie VARCHAR(4) NOT NULL,
    Voie VARCHAR(26) NOT NULL,
    Code_dep_code_commune VARCHAR(6) NOT NULL,
    Code_postal VARCHAR(5) NOT NULL,
    Surface INTEGER NOT NULL,
    Type_local VARCHAR(11) NOT NULL,
    Occupation VARCHAR(12) NOT NULL,
    Type_contrat VARCHAR(20) NOT NULL,
    Formule VARCHAR(9) NOT NULL,
    Valeur_declaree_biens VARCHAR(12) NOT NULL,
    Prix_cotisation_mensuel INTEGER NOT NULL,
    PRIMARY KEY (Contrat_ID),
    FOREIGN KEY (Code_dep_code_commune) REFERENCES Region(Code_dep_code_commune)
);
