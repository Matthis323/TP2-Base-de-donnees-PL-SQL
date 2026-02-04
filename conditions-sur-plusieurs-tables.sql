/*32. Afficher les voyageurs ayant fait un séjour dans un logement dont la capacité est supérieure à 30.*/
SELECT DISTINCT v.*
FROM Voyageur v
JOIN Sejour s ON v.idVoyageur = s.idVoyageur
JOIN Logement l ON s.codeLogement = l.code
WHERE l.capacite > 30;

/*33. Afficher les logements qui n’ont aucune activité.*/
SELECT * FROM Logement WHERE code NOT IN (SELECT codeLogement FROM Activite);

/*34. Afficher les voyageurs n’ayant jamais séjourné dans un hôtel.*/
SELECT * FROM Voyageur 
WHERE idVoyageur NOT IN (
    SELECT s.idVoyageur 
    FROM Sejour s 
    JOIN Logement l ON s.codeLogement = l.code 
    WHERE l.type = 'Hôtel'
);

/*35. Afficher les logements où plusieurs voyageurs différents ont séjourné.*/
SELECT l.nom
FROM Logement l
JOIN Sejour s ON l.code = s.codeLogement
GROUP BY l.code
HAVING COUNT(DISTINCT s.idVoyageur) > 1;