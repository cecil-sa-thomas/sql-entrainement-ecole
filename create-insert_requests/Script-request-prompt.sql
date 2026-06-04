-- 1. Tous les étudiants
SELECT * FROM etudiants;

-- 2. Tous les professeurs
select * from professeurs;

-- 3. Liste des étudiants avec les cours auxquels ils sont inscrits
select etudiants.nom, etudiants.prenom, cours.nom
from etudiants
join inscriptions on etudiants.id = inscriptions.id_etudiant join cours on cours.id = inscriptions.id_cours ;

-- 4. Moyenne des notes par étudiant, triée par moyenne décroissante
select etudiants.id, etudiants.nom, etudiants.prenom, round(avg(notes.valeur),2) as moyennes
from etudiants
join notes on etudiants.id = notes.id_etudiant
group by etudiants.id
order by moyennes desc;

-- 5. Étudiants dont la moyenne est supérieure à 13, triés par moyenne décroissante
select etudiants.id, etudiants.nom, etudiants.prenom, round(avg(notes.valeur),2) as moyennes
from etudiants
join notes on etudiants.id = notes.id_etudiant
group by etudiants.id
having round(avg(notes.valeur),2) > 13
order by moyennes desc;

-- 6. Moyenne générale de toutes les notes
select round(avg(notes.valeur),2) as moyennes
from notes;

-- 7. Notes supérieures à la moyenne générale avec le nom de l'étudiant, triées par nom puis note décroissante
select etudiants.id, etudiants.nom, notes.valeur, (select round(avg(notes.valeur),2) from notes) as moyennes
from etudiants
join notes on etudiants.id = notes.id_etudiant 
where notes.valeur > (select round(avg(notes.valeur),2) from notes)
order by etudiants.nom, notes.valeur desc;

-- 8. Même requête sans afficher la moyenne générale
select etudiants.id, etudiants.nom, notes.valeur
from etudiants
join notes on etudiants.id = notes.id_etudiant 
where notes.valeur > (select round(avg(notes.valeur),2) from notes)
order by etudiants.nom, notes.valeur desc;

-- 9. Note maximale par étudiant
select etudiants.id, etudiants.nom, max(notes.valeur)
from etudiants
join notes on etudiants.id = notes.id_etudiant
group by etudiants.id;

-- 10. Étudiants dont la note maximale est supérieure à la moyenne générale, triés par note max décroissante
select etudiants.id, etudiants.nom, etudiants.prenom, max(notes.valeur) as note_max, (select  round(avg(notes.valeur), 2) from notes) as moyenne
from etudiants
join notes on etudiants.id = notes.id_etudiant
group by etudiants.id, etudiants.nom, etudiants.prenom
having max(notes.valeur) >  (select  round(avg(notes.valeur), 2) from notes)
order by note_max desc;

-- 11. Liste des étudiants inscrits au cours "SQL avancé", triés par nom
select etudiants.id, etudiants.nom, etudiants.prenom, cours.nom
from etudiants
join inscriptions on etudiants.id = inscriptions.id_etudiant
join cours on cours.id = inscriptions.id_cours 
where cours.nom LIKE 'SQL avancé';

-- 12. Nombre d'étudiants par cours, trié par nombre décroissant
select count(etudiants.id) as nb_etudiants, cours.nom
from cours
join inscriptions on inscriptions.id_cours = cours.id 
join etudiants on inscriptions.id_etudiant  = etudiants.id
group by cours.nom
order by nb_etudiants desc;

-- 13. Le professeur avec la meilleure moyenne, avec le nom du cours
select professeurs.nom, cours.nom, round(avg(notes.valeur),2) as moyenne
from cours
join notes on cours.id = notes.id_cours
join professeurs on cours.id_professeur = professeurs.id
group by professeurs.nom, cours.nom
order by moyenne desc limit 1;


-- 14. Nombre total d'étudiants
select count(etudiants.id) as nb_student
from etudiants;

-- 15. Nombre d'étudiants distincts ayant au moins une inscription
select count(distinct etudiants.id) as nb_student_with_regist
from etudiants
join inscriptions on inscriptions.id_etudiant = etudiants.id ;

-- 16. Étudiants sans aucune inscription
select etudiants.id, etudiants.nom , etudiants.prenom
from etudiants
left join inscriptions on inscriptions.id_etudiant = etudiants.id
WHERE inscriptions.id_etudiant IS null;