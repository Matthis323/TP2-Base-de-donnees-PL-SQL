/*49. Afficher la liste des régions des voyageurs ou des lieux de logement (UNION).*/
SELECT region AS lieu FROM Voyageur
UNION
SELECT lieu FROM Logement;

/*50. Afficher les régions communes aux voyageurs et aux lieux de logement (INTERSECT).*/
SELECT region FROM Voyageur
INTERSECT
SELECT lieu FROM Logement;

/*51. Afficher les régions présentes chez les voyageurs mais absentes dans les lieux de logement (EXCEPT).*/
SELECT region FROM Voyageur
EXCEPT
SELECT lieu FROM Logement;