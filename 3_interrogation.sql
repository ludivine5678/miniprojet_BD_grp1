-- Projections et sélections
SELECT pseudo_utilisateur, adresse_mail, date_inscription FROM Utilisateurs WHERE role = 'candidat' ORDER BY date_inscription ASC; --liste des candidats inscrit, triées par date d'incrisption
SELECT nom_concours, description_concours, date_heure_concours FROM Concours ORDER BY date_heure_concours ASC; --  Liste des concours à venir (ou passés), triés par date/heure
SELECT id_score_equipe, problemes_resolus FROM Score_Classement ORDER BY problemes_resolus DESC; --  Classement des équipes 
SELECT nom_langage, version_compilateur FROM Langages ORDER BY nom_langage; -- Liste des langages autorisés avec versions
SELECT SELECT identification, titre, thématique  FROM Problemes  ORDER BY identification; --Liste des problèmes avec leur thématique


-- Fonctions d’agrégation
SELECT nom_concours, COUNT(*) AS Nom_de_problèmes FROM Problemes GROUP BY nom_concours HAVING COUNT(*) >= 3; -- Nombre de problèmes par concours (≥ 3 problèmes)
SELECT nom_equipe, COUNT(pseudo_utilisateur) AS Nombre_de_membres FROM Rejoint GROUP BY nom_equipe HAVING COUNT(pseudo_utilisateur) = 1; --Nombre de membres par équipe (équipes à 1 membre)
SELECT idetifiction, COUNT(*) AS Nombre_de_soumissions FROM Soumissions GROUP BY identification HAVING COUNT(*) > 15; --Problèmes ayant reçu plus de 15 soumissions
SELECT AVG(problemes_resolus) AS Moyenne_problemes_resolus  FROM Score_Classement;-- Nombre moyen de problèmes résolus par score
SELECT MAX(problemes_resolus) AS Max_problemes_resolus FROM Score_Classement; -- Nombre maximum de problèmes résolus



-- Jointures
SELECT C.nom_concours, P.identification, P.titre, P.enonce FROM Concours AS C JOIN Problemes AS P ON C.nom_concours = P.nom_concours; --Problèmes associés à chaque concours
SELECT E.nom_equipe, F.membre, S.id_soumission, S.verdict FROM Fait AS F JOIN Equipe AS E ON F.nom_equipe = E.nom_equipe JOIN Soumissions AS S ON F.id_soumission = S.id_soumission WHERE S.verdict = 'Accepté'; -- Soumissions acceptées avec nom de l'équipe et du membre
SELECT I.nom_equipe, I.nom_concours, I.date_d_inscription, C.date_heur_concours FROM Inscrit AS I JOIN Concours AS C ON I.nom_concours = C.nom_concours; --Inscriptions des équipes aux concours
SELECT E.nom_equipe,SC.problemes_resolus, SC.penalite  FROM Score_Classement AS SC JOIN Équipe E ON SC.id_score_équipe = E.id_score_équipe; --Scores avec les équipes correspondantes
SELECT S.id_soumission, S.verdict, P.titre FROM soumissions AS S Join Problemes AS P ON S.identification = P.identification; --Soumissions avec le problème associé
