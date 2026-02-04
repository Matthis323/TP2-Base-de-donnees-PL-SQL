/*44. Afficher les voyageurs ayant fait un séjour dans les Alpes (avec EXISTS).*/
SELECT * FROM Voyageur v
WHERE EXISTS (
    SELECT 1 FROM Sejour s
    JOIN Logement l ON s.codeLogement = l.code
    WHERE s.idVoyageur = v.idVoyageur AND l.lieu = 'Alpes'
);

/*45. Afficher les voyageurs n’ayant jamais fait de séjour en Corse (avec NOT EXISTS).*/
SELECT * FROM Voyageur v
WHERE NOT EXISTS (
    SELECT 1 FROM Sejour s
    JOIN Logement l ON s.codeLogement = l.code
    WHERE s.idVoyageur = v.idVoyageur AND l.lieu = 'Corse'
);

/*46. Afficher les logements où ont séjourné des voyageurs de la même région que le logement (avec IN).*/
SELECT * FROM Logement l
WHERE l.lieu IN (
    SELECT v.region 
    FROM Voyageur v 
    JOIN Sejour s ON v.idVoyageur = s.idVoyageur 
    WHERE s.codeLogement = l.code
);

/*47. Afficher les logements qui n’ont pas d’activités (avec NOT IN).*/
SELECT * FROM Logement WHERE code NOT IN (SELECT codeLogement FROM Activite);

/*48. Afficher les voyageurs dont le nombre de séjours est supérieur à la moyenne (> ALL / sous-requête agrégée).*/
SELECT idVoyageur, COUNT(*) as nb_sejours
FROM Sejour
GROUP BY idVoyageur
HAVING COUNT(*) > (
    SELECT AVG(nb) FROM (SELECT COUNT(*) as nb FROM Sejour GROUP BY idVoyageur)
);
