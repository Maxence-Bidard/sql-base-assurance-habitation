-- =====================================================================
--  Requêtes SQL : base de données des contrats d'assurance habitation
--  Base : assurance.db (tables Contrat et Region)
-- =====================================================================

-- Requête 1 : lister les numéros de contrats avec leur surface pour le code postal 92100.
SELECT Contrat_ID, Surface
FROM Contrat
WHERE Code_postal = '92100';

-- Requête 2 : lister le nom des régions de France.
SELECT DISTINCT reg_nom
FROM Region;

-- Requête 3 : combien existe-t-il de contrats sur les résidences principales ?
SELECT COUNT(*) AS nb_residences_principales
FROM Contrat
WHERE Type_contrat = 'Residence principale';

-- Requête 4 : quels sont les 5 contrats qui ont les surfaces les plus élevées ?
SELECT Contrat_ID, Surface
FROM Contrat
ORDER BY Surface DESC
LIMIT 5;

-- Requête 5 : quel est le prix moyen de la cotisation mensuelle ?
SELECT ROUND(AVG(Prix_cotisation_mensuel), 2) AS cotisation_moyenne
FROM Contrat;

-- Requête 6 : quel est le nombre de contrats pour chaque catégorie de prix de la valeur déclarée des biens ?
SELECT Valeur_declaree_biens, COUNT(*) AS nb_contrats
FROM Contrat
GROUP BY Valeur_declaree_biens;

-- Requête 7 : quel est le nombre de formules « Integral » sur la région Pays de la Loire ?
SELECT COUNT(*) AS nb_integral_pays_de_la_loire
FROM Contrat
JOIN Region ON Contrat.Code_dep_code_commune = Region.Code_dep_code_commune
WHERE Region.reg_nom = 'Pays de la Loire'
  AND Contrat.Formule = 'Integral';

-- Requête 8 : lister les numéros de contrats avec le type de contrat et leur formule
--             pour les maisons du département 71.
SELECT Contrat.Contrat_ID, Contrat.Type_contrat, Contrat.Formule
FROM Contrat
JOIN Region ON Contrat.Code_dep_code_commune = Region.Code_dep_code_commune
WHERE Region.dep_code = '71'
  AND Contrat.Type_local = 'Maison';

-- Requête 9 : quelle est la surface moyenne des contrats à Paris ?
SELECT ROUND(AVG(Contrat.Surface), 2) AS surface_moyenne_paris
FROM Contrat
JOIN Region ON Contrat.Code_dep_code_commune = Region.Code_dep_code_commune
WHERE Region.dep_code = '75';

-- Requête 10 : classement des 10 départements où le prix moyen de la cotisation est le plus élevé.
SELECT Region.dep_nom, ROUND(AVG(Contrat.Prix_cotisation_mensuel), 2) AS cotisation_moyenne
FROM Contrat
JOIN Region ON Contrat.Code_dep_code_commune = Region.Code_dep_code_commune
GROUP BY Region.dep_nom
ORDER BY cotisation_moyenne DESC
LIMIT 10;

-- Requête 11 : liste des communes ayant eu au moins 150 contrats.
SELECT Region.com_nom_maj_court, COUNT(*) AS nb_contrats
FROM Contrat
JOIN Region ON Contrat.Code_dep_code_commune = Region.Code_dep_code_commune
GROUP BY Region.com_nom_maj_court
HAVING COUNT(*) >= 150
ORDER BY nb_contrats DESC;

-- Requête 12 : quel est le nombre de contrats pour chaque région ?
SELECT Region.reg_nom, COUNT(*) AS nb_contrats
FROM Contrat
JOIN Region ON Contrat.Code_dep_code_commune = Region.Code_dep_code_commune
GROUP BY Region.reg_nom
ORDER BY nb_contrats DESC;
