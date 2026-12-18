Github pour le cours XTI107 de base de données pour le groupe 1 sujet 2
# Projet – Programmation compétitive miniprojet_BD_grp1

##Partie 1

## 1. Modélisation de la base de données
Nous avons commencer à identifier les différentes entités et leurs attributs ainsi que les cardinalités dans un fichier dédié. Cela nous a permis d'identifier plus facilement les relations entre les entités et nous a aidé pour structurer la base de données.

### 2. Choix de modélisation
Entité Langage : Nous avons utilisé une entité Langage dissociée de l'entité Probleme afin de nous permettre d'appliquer la multiplications du Temps pour les différents langages utilisés.

Contraintes : Le petit X qui est sur notre MCD devant les associations "rejoint" et "crée" servent à signifier qu'un utilisateur doit être candidat pour rejoindre une équipe et qu'un utilisateur doit être organisateur pour créer un concours.

Association "fait" : Nous avons créé une association "fait" entre les entités Équipe et Soumissions pour pouvoir garder le nom du candidat qui a soumis le programme pour résoudre le problème et pour récupérer le langage de programmation utilisé lors de la soumission.

## 3. Modèle conceptuel de données (MCD)

![MCD de la base de données](image_mcd.png "MCD base de données")


## 4. Modèle Logique de Données (MLD)
**Utilisateurs**(**<ins>pseudo_utilisateur : varchar(50)</ins>**, **adresse_mail : varchar(50)**, rôle : varchar(50), mot_de_passe : varchar(50), date_inscription : date, etablissement : varchar(50))

**Équipe**(<u>**nom_équipe : varchar(50)**</u>, **chef_équipe : varchar(50)**, membres : varchar(100), #id_score_équipe : varchar(50))

**Rejoint**(<u>**#pseudo_utilisateur : varchar(50)**</u>, date : date, #nom_équipe : varchar(50))

**Crée**(<u>**#nom_concours : varchar(50)**</u>, date_création : date, #pseudo_utilisateur : varchar(50))

**Concours**(<u>**nom_concours : varchar(50)**</u>, **organisateur : varchar(50)**, description_concours : varchar(50), date_heure_concours : datetime, #id_score_équipe : varchar(50))

**Exclusion**(<u>**#nom_concours : varchar(50)**</u>, motif : varchar(50), date_exclusion : date, #nom_équipe : varchar(50))

**S’incrit**(<u>**#nom_équipe : varchar(50), #nom_concours : varchar(50)**</u>, date_d_inscription : date)

**Score_Classement**(<u>**id_score_équipe : varchar(50)**</u>, problemes_resolus : int, penalite : int)

**Problèmes**( **<u>identification : varchar(1)</u>**, titre : varchar(50), énoncé : varchar(150),temps_problème :int, limite_mémoire : int, thématique : varchar(50),#nom_concours : varchar(50))

**Soumissions**(**<u>id_soumission : int</u>**, date_heure_soumission : datetime, code_source : varchar(300),verdict : varchar(50), #identification : varchar(1))

**fait**(**<u>#nom_équipe : varchar(50)</u>**,id_soumission : int, membre : varchar(50),langage : varchar(15))

**langages**(**<u>nom_langage(varchar(15)</u>**,version_compilateur : varchar(50))

**en**(**<u>#identification : varchar(1)</u>**,nom_langage : varchar(15),temps : time, multiplicateur : decimal(15,2))

**Jeux_de_tests**(**<u>id_jeu : int</u>**, entrée : varchar(50), sortie : varchar(50), visibilité_candidat : varchar(50), identification : varchar(1))



