-- Projections et sélections
SELECT pseudo_utilisateur, adresse_mail, date_inscription FROM Utilisateurs WHERE role = 'candidat' ORDER BY date_inscription ASC;
SELECT nom_concours, description_concours, date_heure_concours FROM Concours ORDER BY date_heure_concours ASC;
SELECT id_score_equipe, problemes_resolus FROM Score_Classement ORDER BY problemes_resolus DESC;



-- Fonctions d’agrégation
SELECT nom_concours, COUNT(*) AS Nom_de_problèmes FROM Problemes GROUP BY nom_concours HAVING COUNT(*) >= 3;
SELECT nom_equipe, COUNT(pseudo_utilisateur) AS Nombre_de_membres FROM Rejoint GROUP BY nom_equipe HAVING COUNT(pseudo_utilisateur) = 1;
SELECT idetifiction, COUNT(*) AS Nombre_de_soumissions FROM Soumissions GROUP BY identification HAVING COUNT(*) > 15;


-- Jointures
SELECT C.nom_concours, P.identification, P.titre, P.enonce FROM Concours AS C JOIN Problemes AS P ON C.nom_concours = P.nom_concours;
SELECT E.nom_equipe, F.membre, S.id_soumission, S.verdict FROM Fait AS F JOIN Equipe AS E ON F.nom_equipe = E.nom_equipe JOIN Soumissions AS S ON F.id_soumission = S.id_soumission WHERE S.verdict = 'Accepté';
SELECT I.nom_equipe, I.nom_concours, I.date_d_inscription, C.date_heur_concours FROM Inscrit AS I JOIN Concours AS C ON I.nom_concours = C.nom_concours;
