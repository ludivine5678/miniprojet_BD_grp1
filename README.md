Github pour le cours XTI107 de base de données pour le groupe 1 sujet 2
# Projet – Programmation compétitive miniprojet_BD_grp1

##Partie 1

## 2. Modélisation de la base de données
Nous avons commencer à identifier les différentes entités et leurs attributs ainsi que les cardinalités dans un fichier dédié. Cela nous a permis d'identifier plus facilement les relations entre les entités et nous a aidé pour structurer la base de données.

### 2.2 Choix de modélisation
Entité Langage : Nous avons utilisé une entité Langage dissociée de l'entité Probleme afin de nous permettre d'appliquer la multiplications du Temps pour les différents langages utilisés.

Contraintes : Le petit X qui est sur notre MCD devant les associations "rejoint" et "crée" servent à signifier qu'un utilisateur doit être candidat pour rejoindre une équipe et qu'un utilisateur doit être organisateur pour créer un concours.

Association "fait" : Nous avons créé une association "fait" entre les entités Équipe et Soumissions pour pouvoir garder le nom du candidat qui a soumis le programme pour résoudre le problème et pour récupérer le langage de programmation utilisé lors de la soumission.

## 3. Modèle conceptuel de données (MCD)

![MCD de la base de données](image_mcd.png "MCD base de données")

