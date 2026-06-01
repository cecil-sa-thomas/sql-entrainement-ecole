CREATE TABLE professeurs (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL,
    specialite VARCHAR(100)
);

CREATE TABLE etudiants (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL,
    date_naissance DATE,
    email VARCHAR(100) UNIQUE
);

CREATE TABLE cours (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    description TEXT,
    id_professeur INT REFERENCES professeurs(id)
);

CREATE TABLE inscriptions (
    id_etudiant INT REFERENCES etudiants(id),
    id_cours INT REFERENCES cours(id),
    date_inscription DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (id_etudiant, id_cours)
);

CREATE TABLE notes (
    id SERIAL PRIMARY KEY,
    id_etudiant INT REFERENCES etudiants(id),
    id_cours INT REFERENCES cours(id),
    valeur NUMERIC(4,2),
    date_note DATE DEFAULT CURRENT_DATE
);
