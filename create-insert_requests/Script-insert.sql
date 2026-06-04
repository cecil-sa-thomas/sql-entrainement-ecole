TRUNCATE TABLE notes, inscriptions, etudiants, cours, professeurs RESTART IDENTITY CASCADE;

INSERT INTO professeurs (nom, prenom, specialite) VALUES
('Martin', 'Sophie', 'Bases de données'),
('Dubois', 'Pierre', 'Algorithmique'),
('Bernard', 'Marie', 'Réseaux'),
('Petit', 'Lucas', 'Java');

INSERT INTO etudiants (nom, prenom, date_naissance, email) VALUES
('Dupont', 'Alice', '2001-03-15', 'alice.dupont@mail.com'),
('Leroy', 'Tom', '2000-07-22', 'tom.leroy@mail.com'),
('Moreau', 'Léa', '2002-01-10', 'lea.moreau@mail.com'),
('Simon', 'Hugo', '2001-11-05', 'hugo.simon@mail.com'),
('Laurent', 'Camille', '2000-09-18', 'camille.laurent@mail.com'),
('Bernard', 'Emma', '2001-05-12', 'emma.bernard@mail.com'),
('Petit', 'Nathan', '2000-11-30', 'nathan.petit@mail.com'),
('Robert', 'Jade', '2002-03-22', 'jade.robert@mail.com'),
('Richard', 'Théo', '2001-08-14', 'theo.richard@mail.com'),
('Dumont', 'Inès', '2000-06-05', 'ines.dumont@mail.com'),
('Garnier', 'Lucas', '2002-01-18', 'lucas.garnier@mail.com'),
('Faure', 'Manon', '2001-09-27', 'manon.faure@mail.com'),
('Girard', 'Axel', '2000-04-03', 'axel.girard@mail.com'),
('Chevalier', 'Lucie', '2002-07-11', 'lucie.chevalier@mail.com'),
('Morin', 'Romain', '2001-12-19', 'romain.morin@mail.com'),
('test', 'Etudiant','2001-01-01','test-etudiant@mail.com');

INSERT INTO cours (nom, description, id_professeur) VALUES
('SQL avancé', 'Requêtes complexes et optimisation', 1),
('Algo et structures', 'Tri, recherche, complexité', 2),
('Réseaux TCP/IP', 'Protocoles et architecture réseau', 3),
('Java orienté objet', 'POO, design patterns', 4);

INSERT INTO inscriptions (id_etudiant, id_cours) VALUES
(1, 1), (1, 2), (1, 4),
(2, 1), (2, 3),
(3, 2), (3, 3), (3, 4),
(4, 1), (4, 2), (4, 3), (4, 4),
(5, 3), (5, 4),
(6, 1), (6, 2), (6, 3),
(7, 2), (7, 4),
(8, 1), (8, 3), (8, 4),
(9, 2), (9, 3),
(10, 1), (10, 2), (10, 3), (10, 4),
(11, 3), (11, 4),
(12, 1), (12, 4),
(13, 2), (13, 3), (13, 4),
(14, 1), (14, 2),
(15, 1), (15, 2), (15, 3);

INSERT INTO notes (id_etudiant, id_cours, valeur) VALUES
(1, 1, 14.5), (1, 2, 12.0), (1, 4, 16.0),
(2, 1, 9.5), (2, 3, 11.0),
(3, 2, 15.0), (3, 3, 13.5), (3, 4, 17.0),
(4, 1, 8.0), (4, 2, 10.0), (4, 3, 14.0), (4, 4, 12.5),
(5, 3, 18.0), (5, 4, 15.5),
(6, 1, 11.5), (6, 2, 13.0), (6, 3, 9.5),
(7, 2, 16.5), (7, 4, 14.0),
(8, 1, 7.5), (8, 3, 12.0), (8, 4, 10.5),
(9, 2, 18.5), (9, 3, 17.0),
(10, 1, 13.5), (10, 2, 11.0), (10, 3, 15.0), (10, 4, 9.0),
(11, 3, 14.5), (11, 4, 16.0),
(12, 1, 8.5), (12, 4, 11.5),
(13, 2, 19.0), (13, 3, 12.5), (13, 4, 17.5),
(14, 1, 10.0), (14, 2, 14.5),
(15, 1, 15.5), (15, 2, 13.0), (15, 3, 16.5);