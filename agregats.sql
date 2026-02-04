/*36. Compter le nombre total de voyageurs.*/
SELECT COUNT(*) FROM Voyageur;

/*37. Compter le nombre de logements par « type ».*/
SELECT type, COUNT(*) FROM Logement GROUP BY type;

/*38. Compter le nombre de séjours effectués par chaque voyageur.*/
SELECT v.nom, COUNT(s.idSejour)
FROM Voyageur v
LEFT JOIN Sejour s ON v.idVoyageur = s.idVoyageur
GROUP BY v.idVoyageur, v.nom;

/*39. Afficher le nombre d’activités proposées par chaque logement.*/
SELECT l.nom, COUNT(a.codeActivite)
FROM Logement l
LEFT JOIN Activite a ON l.code = a.codeLogement
GROUP BY l.code, l.nom;

/*40. Afficher la capacité moyenne des logements.*/
SELECT AVG(capacite) FROM Logement;

/*41. Trouver le logement ayant la capacité maximale.*/
SELECT * FROM Logement WHERE capacite = (SELECT MAX(capacite) FROM Logement);

/*42. Afficher les voyageurs ayant fait au moins 2 séjours.*/
SELECT idVoyageur, COUNT(*) 
FROM Sejour 
GROUP BY idVoyageur 
HAVING COUNT(*) >= 2;

/*43. Compter combien de séjours ont eu lieu en « Corse ».*/
SELECT COUNT(*)
FROM Sejour s
JOIN Logement l ON s.codeLogement = l.code
WHERE l.lieu = 'Corse';