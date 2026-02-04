/*16. Afficher le nom des voyageurs et le nom du logement de chacun de leurs séjours.*/
SELECT v.nom, l.nom FROM Sejour s JOIN Voyageur v ON s.idVoyageur = v.idVoyageur JOIN Logement l ON s.codeLogement = l.code;

/*17.	Afficher les voyageurs ayant séjourné en Corse.*/
SELECT v.*
FROM Voyageur v
JOIN Sejour s ON v.idVoyageur = s.idVoyageur
JOIN Logement l ON s.codeLogement = l.code
WHERE l.lieu = 'Corse';

/*18. Afficher les voyageurs ayant séjourné dans les « Alpes ».*/
SELECT v.*
FROM Voyageur v
JOIN Sejour s ON v.idVoyageur = s.idVoyageur
JOIN Logement l ON s.codeLogement = l.code
WHERE l.lieu = 'Alpes';

/*19. Afficher le type et le lieu des logements visités par « Nicolas Bouvier ».*/
SELECT l.type, l.lieu
FROM Logement l
JOIN Sejour s ON l.code = s.codeLogement
JOIN Voyageur v ON s.idVoyageur = v.idVoyageur
WHERE v.nom = 'Bouvier' AND v.prenom = 'Nicolas';

/*20. Afficher les activités proposées dans les logements où « Phileas Fogg » a séjourné.*/
SELECT a.*
FROM Activite a
JOIN Sejour s ON a.codeLogement = s.codeLogement
JOIN Voyageur v ON s.idVoyageur = v.idVoyageur
WHERE v.nom = 'Fogg' AND v.prenom = 'Phileas';

/*21. Afficher les séjours avec le nom du voyageur et le lieu du logement associé.*/
SELECT s.idSejour, v.nom, l.lieu
FROM Sejour s
JOIN Voyageur v ON s.idVoyageur = v.idVoyageur
JOIN Logement l ON s.codeLogement = l.code;

/*22.	Afficher le nom des voyageurs ayant effectué au moins un séjour, ainsi que l’identifiant du séjour.*/
SELECT v.nom, s.idSejour
FROM Voyageur v
JOIN Sejour s ON v.idVoyageur = s.idVoyageur;

/*23. Afficher le nom des voyageurs et le nom des logements uniquement pour les séjours existants.*/
SELECT v.nom, l.nom
FROM Voyageur v
JOIN Sejour s ON v.idVoyageur = s.idVoyageur
JOIN Logement l ON s.codeLogement = l.code;

/*24. Afficher tous les voyageurs, ainsi que leurs séjours s’ils existent (LEFT JOIN).*/
SELECT v.*, s.idSejour
FROM Voyageur v
LEFT JOIN Sejour s ON v.idVoyageur = s.idVoyageur;

/*25. Afficher les voyageurs n’ayant effectué aucun séjour.*/
SELECT v.*
FROM Voyageur v
LEFT JOIN Sejour s ON v.idVoyageur = s.idVoyageur
WHERE s.idSejour IS NULL;

/*26. Afficher tous les logements, ainsi que les activités proposées (si elles existent).*/
SELECT l.nom, a.description
FROM Logement l
LEFT JOIN Activite a ON l.code = a.codeLogement;

/*27. Afficher tous les séjours, même si le logement associé n’existe pas.*/
SELECT s.*, l.nom
FROM Sejour s
LEFT JOIN Logement l ON s.codeLogement = l.code;

/*28. Afficher tous les voyageurs et tous les séjours, y compris ceux sans correspondance.*/
SELECT v.nom, s.idSejour FROM Voyageur v LEFT JOIN Sejour s ON v.idVoyageur = s.idVoyageur
UNION
SELECT v.nom, s.idSejour FROM Sejour s LEFT JOIN Voyageur v ON s.idVoyageur = v.idVoyageur;

/*29. Afficher les logements qui ne proposent aucune activité.*/
SELECT l.*
FROM Logement l
LEFT JOIN Activite a ON l.code = a.codeLogement
WHERE a.codeActivite IS NULL;

/*30. Afficher les voyageurs qui n’ont jamais séjourné dans aucun logement.*/
SELECT v.*
FROM Voyageur v
LEFT JOIN Sejour s ON v.idVoyageur = s.idVoyageur
WHERE s.idSejour IS NULL;

/*31.	Donner la requête SQL permettant d’afficher :*/
SELECT l.nom AS logement, a.codeActivite
FROM Logement l
LEFT JOIN Activite a ON l.code = a.codeLogement AND a.codeActivite = 'Ski';