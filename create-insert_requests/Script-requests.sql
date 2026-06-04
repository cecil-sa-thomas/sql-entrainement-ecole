select * from etudiants;

select * from professeurs;

select etudiants.prenom, etudiants.nom, cours.nom as cours
from etudiants
join inscriptions on etudiants.id = inscriptions.id_etudiant 
join cours on inscriptions.id_cours = cours.id;

select etudiants.prenom, etudiants.nom, ROUND(AVG(notes.valeur),2) as moyenne
from etudiants
join notes on etudiants.id = notes.id_etudiant
group by etudiants.id, etudiants.nom, etudiants.prenom
order by moyenne desc;

select etudiants.id, etudiants.nom, etudiants.prenom,  ROUND(AVG(notes.valeur),2) as moyenne
from etudiants
join notes on etudiants.id = notes.id_etudiant 
group by etudiants.id 
having ROUND(AVG(notes.valeur),2) > 13
order by moyenne desc;

select ROUND(AVG(notes.valeur),2) as moyenne
from notes;

select etudiants.id, etudiants.nom, etudiants.prenom, notes.valeur, (select ROUND(AVG(notes.valeur),2) from notes) as moyenne
from etudiants
join notes on etudiants.id = notes.id_etudiant 
where notes.valeur > (select ROUND(AVG(notes.valeur),2) from notes)
ORDER BY etudiants.nom ASC, notes.valeur desc;

select etudiants.id, etudiants.nom, etudiants.prenom, notes.valeur, (select ROUND(AVG(notes.valeur),2) from notes) as moyenne
from etudiants
join notes on etudiants.id = notes.id_etudiant
where notes.valeur > (select ROUND(AVG(notes.valeur),2) from notes)
ORDER BY etudiants.nom asc;

SELECT etudiants.id, etudiants.nom, etudiants.prenom, MAX(notes.valeur) as note_max
FROM etudiants
JOIN notes ON etudiants.id = notes.id_etudiant
GROUP BY etudiants.id;

SELECT etudiants.id, etudiants.nom, etudiants.prenom, MAX(notes.valeur) as note_max
FROM etudiants
JOIN notes ON etudiants.id = notes.id_etudiant
GROUP BY etudiants.id, etudiants.nom, etudiants.prenom
HAVING MAX(notes.valeur) > (SELECT AVG(notes.valeur) FROM notes)
ORDER BY note_max DESC;

select etudiants.nom, etudiants.prenom, cours.nom
from inscriptions
join etudiants on etudiants.id = inscriptions.id_etudiant
join cours on cours.id = inscriptions.id_cours
where cours.nom  = 'SQL avancé'
order by cours.nom, etudiants.nom, etudiants.prenom ;

select cours.nom, count(etudiants.id) as nb_etudiants
from inscriptions
join etudiants on etudiants.id = inscriptions.id_etudiant 
join cours on cours.id  = inscriptions.id_cours 
group by cours.nom 
order by nb_etudiants desc;

select professeurs.nom, professeurs.prenom, cours.nom, ROUND(AVG(notes.valeur),2) as moyenne
from cours
join professeurs on professeurs.id = cours.id_professeur 
join notes on notes.id_cours = cours.id
group by professeurs.nom, professeurs.prenom, cours.nom
order by moyenne desc limit 1;

SELECT COUNT(*) FROM etudiants;

SELECT COUNT(DISTINCT id_etudiant) FROM inscriptions;

SELECT etudiants.id, etudiants.nom, etudiants.prenom, inscriptions.id_etudiant
from etudiants
left join inscriptions on etudiants.id = inscriptions.id_etudiant
WHERE inscriptions.id_etudiant IS null;