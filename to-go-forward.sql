/*52. Afficher les voyageurs et le nombre total de jours passés en séjour (fin - debut).*/
SELECT v.nom, SUM(s.fin - s.debut) as duree_totale
FROM Voyageur v
JOIN Sejour s ON v.idVoyageur = s.idVoyageur
GROUP BY v.idVoyageur;

/*53. Afficher la liste des voyageurs avec les activités qu’ils ont pu pratiquer.*/
SELECT DISTINCT v.nom, a.description
FROM Voyageur v
JOIN Sejour s ON v.idVoyageur = s.idVoyageur
JOIN Logement l ON s.codeLogement = l.code
JOIN Activite a ON l.code = a.codeLogement;

/*54. Trouver les logements ayant toutes les activités disponibles dans la base.*/
SELECT codeLogement
FROM Activite
GROUP BY codeLogement
HAVING COUNT(DISTINCT codeActivite) = (SELECT COUNT(DISTINCT codeActivite) FROM Activite);

/*55. Afficher les voyageurs qui ont séjourné dans toutes les régions existantes.*/
SELECT v.nom
FROM Voyageur v
JOIN Sejour s ON v.idVoyageur = s.idVoyageur
JOIN Logement l ON s.codeLogement = l.code
GROUP BY v.idVoyageur
HAVING COUNT(DISTINCT l.lieu) = (SELECT COUNT(DISTINCT lieu) FROM Logement);