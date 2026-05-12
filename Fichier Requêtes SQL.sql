#Requête 1

SELECT Nom_agence
FROM Agences;

#Requête 2

SELECT employee.Nom_employe , agence.Nom_agence
FROM Employes JOIN Agences ON employee.ID_agence = agence.ID_agence
WHERE employee.Poste_employe = 'Agent technique'
	AND agence.Ville_agence = 'Bordeaux';

#Requête 3

SELECT COUNT(*)
FROM Capteurs;

#Requête 4

SELECT *
FROM Rapports
WHERE Date_rapport BETWEEN '2018-01-01' AND '2022-12-31';

#Requête 5

SELECT r.Valeur_releve, g.Nom_gaz, rg.Nom_Region, r.Date_releve
FROM Releves r
JOIN Gaz g ON r.ID_Gaz = g.ID_Gaz
JOIN Capteurs c ON r.ID_Capteur = c.ID_Capteur
JOIN Ville v ON c.ID_Ville = v.ID_Ville
JOIN Region rg ON v.ID_Region = rg.ID_Region
WHERE g.Sigle_gaz = 'CH4'
  AND rg.Nom_Region IN ('Ile-de-France', 'Bretagne', 'Occitanie')
  AND r.Date_releve BETWEEN '2023-05-01' AND '2023-06-30';
  
#Requête 6

SELECT DISTINCT e.Nom_employe, e.Prenom_employe
FROM Employes e
JOIN Verifier v ON e.ID_Employe = v.ID_Employe
JOIN Capteurs c ON v.ID_Capteur = c.ID_Capteur
JOIN Releves r ON c.ID_Capteur = r.ID_Capteur
JOIN Gaz g ON r.ID_Gaz = g.ID_Gaz
WHERE e.type_employe = 'technique'
  AND g.Type_gaz = 'GESI';

#Requête 7

SELECT DISTINCT rp.ID_Rapport, rp.Date_rapport
FROM Rapports rp
JOIN Contenir c ON rp.ID_Rapport = c.ID_Rapport
JOIN Releves r ON c.ID_Releve = r.ID_Releve
JOIN Gaz g ON r.ID_Gaz = g.ID_Gaz
WHERE g.Sigle_gaz = 'NH3'
ORDER BY rp.Date_rapport DESC;

#Requête 8

SELECT rg.Nom_Region, 
EXTRACT(MONTH FROM r.Date_releve) AS mois,
MIN(r.Valeur_releve) AS min_valeur
FROM Releves r
JOIN Gaz g ON r.ID_Gaz = g.ID_Gaz
JOIN Capteurs c ON r.ID_Capteur = c.ID_Capteur
JOIN Ville v ON c.ID_Ville = v.ID_Ville
JOIN Region rg ON v.ID_Region = rg.ID_Region
WHERE g.Sigle_gaz = 'PFC'
GROUP BY rg.Nom_Region, EXTRACT(MONTH FROM r.Date_releve);

#Requête 9

SELECT g.Nom_gaz, AVG(r.Valeur_releve) AS moyenne_ppm
FROM Releves r
JOIN Gaz g ON r.ID_Gaz = g.ID_Gaz
JOIN Capteurs c ON r.ID_Capteur = c.ID_Capteur
JOIN Ville v ON c.ID_Ville = v.ID_Ville
JOIN Region rg ON v.ID_Region = rg.ID_Region
WHERE rg.Nom_Region = 'Ile-de-France'
  AND r.Date_releve BETWEEN '2020-01-01' AND '2020-12-31'
GROUP BY g.Nom_gaz;

#Requête 10

SELECT e.Nom_employe, e.Prenom_employe,
COUNT(r.ID_Rapport) / 
(TIMESTAMPDIFF(MONTH, e.Date_prise_poste_employe, CURDATE())) AS taux_productivite
FROM Employes e
JOIN Agences a ON e.ID_Agence = a.ID_Agence
LEFT JOIN Rapports r ON e.ID_Employe = r.ID_Employe
WHERE a.Nom_agence = 'Toulouse'
  AND e.type_employe = 'administratif'
GROUP BY e.ID_Employe;

#Requête 11

SELECT DISTINCT rp.ID_Rapport, rp.Date_rapport
FROM Rapports rp
JOIN Contenir c ON rp.ID_Rapport = c.ID_Rapport
JOIN Releves r ON c.ID_Releve = r.ID_Releve
JOIN Gaz g ON r.ID_Gaz = g.ID_Gaz
WHERE g.Nom_gaz = '<<NOM_GAZ>>';

#Requête 12

SELECT rg.Nom_Region
FROM Region rg
JOIN Ville v ON rg.ID_Region = v.ID_Region
JOIN Capteurs c ON v.ID_Ville = c.ID_Ville
JOIN Agences a ON rg.ID_Region = a.ID_Region
JOIN Employes e ON a.ID_Agence = e.ID_Agence
GROUP BY rg.ID_Region
HAVING COUNT(DISTINCT c.ID_Capteur) > COUNT(DISTINCT e.ID_Employe);
