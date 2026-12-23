DROP programmation_competitive;
CREATE DATABASE programmation_competitive;
USE programmation_competitive;

CREATE TABLE Utilisateurs (
 pseudo_utilisateur varchar(50),
 adresse_mail varchar(50) UNIQUE,
 role varchar(50),
 mot_de_passe varchar(50),
 date_inscription date,
 etablissement varchar(50),
 PRIMARY KEY(pseudo_utilisateur)
);

CREATE TABLE Equipe (
 nom_equipe varchar(50),
 chef_equipe varchar(50) UNIQUE,
 membres varchar(100),
 id_score_equipe varchar(50),
 PRIMARY KEY(nom_equipe),
 FOREIGN KEY(id_score_equipe) REFERENCES Score_Classement(id_score_equipe)
);

CREATE TABLE Rejoint (
 pseudo_utilisateur varchar(50),
 date_rejoint date,
 nom_equipe varchar(50),
 PRIMARY KEY(pseudo_utilisateur),
 FOREIGN KEY(pseudo_utilisateur) REFERENCES Utilisateur(pseudo_utilisateur),
 FOREIGN KEY(nom_equipe) REFERENCES Equipe(nom_equipe)
);

CREATE TABLE Cree (
 nom_concours varchar(50),
 date_creation date,
 pseudo_utilisateur varchar(50),
 PRIMARY KEY(nom_concours),
 FOREIGN KEY(nom_concours) REFERENCES Concours(nom_concours),
 FOREIGN KEY(pseudo_utilisateur) REFERENCES Utilisateur(pseudo_utilisateur)
);

CREATE TABLE Concours (
 nom_concours varchar(50),
 organisateur varchar(50) UNIQUE,
 description_concours : varchar(50), — A MODIFIER : varchar(50) -> 300
 date_heure_concours datetime,
 id_score_equipe varchar(50),
 PRIMARY KEY(nom_concours),
 FOREIGN KEY(id_score_equipe) REFERENCES Score_Classement(id_score_equipe)
);

CREATE TABLE Exclusion (
 nom_concours varchar(50),
 motif varchar(50),
 date_exclusion date,
 nom_equipe varchar(50),
 PRIMARY KEY(nom_concours),
 FOREIGN KEY(nom_concours) REFERENCES Concours(nom_concours),
 FOREIGN KEY(nom_equipe) REFERENCES Equipe(nom_equipe)
);

CREATE TABLE Inscrit (
 nom_equipe varchar(50),
 nom_concours varchar(50),
 date_d_inscription date,
 PRIMARY KEY(nom_equipe, nom_concours),
 FOREIGN KEY(nom_equipe) REFERENCES Equipe(nom_equipe),
 FOREIGN KEY(nom_concours) REFERENCES Concours(nom_concours)
);

CREATE TABLE Score_Classement (
 id_score_equipe varchar(50),
 problemes_resolus int,
 penalite int,
 PRIMARY KEY(id_score_equipe)
);
