# Kraya — base de données de location de voitures

> Brief 12 · Sprint 4 · *Fatima Zahrae Tsouli* · *17-12-2026*

## 1. Présentation

Kraya est un projet de conception et de réalisation d'une base de données relationnelle pour une agence de location de voitures située à Nador.

L'objectif est de centraliser la gestion des clients, des véhicules, des réservations, des paiements et des entretiens afin d'améliorer le suivi des opérations et de garantir la cohérence des données.

## 2. Installation

SGBD choisi : *MySQL 8.0.46*

```bash
## Prérequis

MySQL Server 8.0.46

MySQL Client

## Création de la base de données

Ouvrir PowerShell dans le dossier du projet et exécuter :

mysql -u root -p < sql/schema.sql

Importation des données

mysql -u root -p kari < sql/seed.sql

Exécution des requêtes

mysql -u root -p kari < sql/queries.sql

## 3. Modélisation 

### Entités et attributs

| Entité | Attributs principaux | Clé primaire |
|clients |ref_carnet, nom, prenom, telephone, email, ville, date_permis, source, remarque|ref_carnet|
|vehicule |immatriculation, marque, modele, annee, carburant, couleur, prix_jour_centimes, kilometrage|immatriculation|
|reservation |ref, ref_carnet, immatriculation, date_debut, date_fin, prix_jour_centimes, caution_centimes, statut, note|ref|
|paiement |ref, ref_reservation, date_paiement, montant_centimes, mode|ref|
|entretien |ref, immatriculation, type, date_prevue, date_realisee, cout_centimes, detail|refù|


### Relations et cardinalités

| Relation | Cardinalité | Clé étrangère |
| client → réservation | 1:N | reservation.ref_carnet |
| vehicule → reservation | 1:N | reservation.immatriculation |
| reservation → paiement | 1:N | paiement.ref_reservation |
| vehicule → entretien | 1:N | entretien.immatriculation |

### ERD

![ERD](docs/ERD.png.png)

*Si une relation N:N apparaît entre client et véhicule, expliquez ici le rôle de la table pivot.*

## 4. Choix de modélisation (au moins 3, justifiés)

1- Choix : Utiliser ref_carnet comme clé primaire de la table clients.

1- Pourquoi : Chaque client possède une référence unique permettant de l'identifier sans dépendre de son nom ou de son numéro de téléphone.

2- Choix : Utiliser la table reservation comme table associative entre clients et vehicule.

2- Pourquoi : Un client peut réserver plusieurs véhicules et un véhicule peut être réservé par plusieurs clients au fil du temps. La table reservation permet de gérer cette relation N:N et de stocker les informations propres à chaque réservation.

3- Choix : Séparer les paiements et les entretiens dans deux tables distinctes.

3- Pourquoi : Cette séparation permet de mieux organiser les informations financières et le suivi de maintenance des véhicules, tout en évitant de mélanger des données de nature différente.


## 5. Contraintes d'intégrité


| Table | Contrainte | Type | Règle de gestion |
| clients | ref_carnet | PK | RG-01 : Chaque client possède une référence unique. |
| clients | nom, prenom, telephone | NOT NULL | RG-02 : Les informations essentielles du client sont obligatoires. |
| clients | email | UNIQUE | RG-03 : Deux clients ne peuvent pas avoir la même adresse e-mail. |
| vehicule | immatriculation | PK | RG-04 : Chaque véhicule est identifié par une immatriculation unique. |
| vehicule | marque, modele, annee, prix_jour_centimes, kilometrage | NOT NULL | RG-05 : Les informations essentielles du véhicule sont obligatoires. |
| reservation | ref | PK | RG-06 : Chaque réservation possède une référence unique. |
| reservation | ref_carnet, immatriculation | FK | RG-07 : Chaque réservation doit être associée à un client et à un véhicule existants. |
| reservation | date_debut, date_fin, statut| NOT NULL | RG-08 : Les informations essentielles d'une réservation sont obligatoires. |
| reservation | caution_centimes, prix_jour_centimes, | NOT NULL | RG-08 : Les informations essentielles d'une réservation sont obligatoires. |
| reservation | date_fin > date_debut | CHECK | RG-09 : La date de fin doit être postérieure à la date de début. |
| paiement | ref | PK | RG-10 : Chaque paiement possède une référence unique. |
| paiement | ref_reservation | FK | RG-11 : Chaque paiement doit être associé à une réservation existante. |
| paiement | date_paiement, montant_centimes, mode | NOT NULL | RG-12 : Les informations essentielles du paiement sont obligatoires. |
| entretien | ref | PK | RG-13 : Chaque entretien possède une référence unique. |
| entretien | immatriculation | FK | RG-14 : Chaque entretien doit être associé à un véhicule existant. |
| entretien | type, date_prevue, cout_centimes | NOT NULL | RG-15 : Les informations essentielles de l'entretien sont obligatoires. |

## 6. Nettoyage des données brutes

| Fichier | Anomalie repérée | Décision (corrigée / écartée) | Justification |
|clients_brut.csv|Doublon potentiel : C03b correspond au client C03 après suppression des espaces dans le numéro de téléphone.|Écartée : suppression de l'enregistrement C03b.|Éviter les doublons et conserver un seul enregistrement par client.|


## 7. Requêtes métier

| N° | Question métier | Notions SQL utilisées |
|---|---|---|
| 1 | Véhicules disponibles aujourd'hui | WHERE, NOT EXISTS, conditions sur les dates |
| 2 | Réservations d'un client (modèle, immatriculation) | INNER JOIN, WHERE |
| 3 | Chiffre d'affaires par mois | SUM(), GROUP BY |
| 4 | Clients sans réservation | LEFT JOIN  IS NULL |
| 5 | Véhicules au-dessus du prix moyen | Sous-requête, AVG(), WHERE |
| 6 | Réservations par statut | GROUP BY COUNT() |
| 7 | Clients avec plus de 2 réservations | HAVING |
| 8 | Total encaissé par véhicule | |
| 9 | Entretiens prévus dans 30 jours | |
| 10 | Top 3 des véhicules les plus loués | LIMIT |

## 8. Difficultés rencontrées

*Problème → recherche effectuée → solution.*

## 9. Captures

*Résultats de requêtes, messages d'erreur, ERD.*

<!-- ERD  -->

![ERD](docs/ERD.png.png)

<!-- 1er requete -->
![requete](docs/1er%20requete.png)

<!-- 2eme requete -->
![requete](docs/2eme.requete.png)

<!-- 3eme requete -->
![requete](docs/3eme.requete.png)

<!-- 4eme requete -->
![requete](docs/4eme%20requete.png)

<!-- 5eme requete -->
![requete](docs/5eme.requette.png)

<!-- 6eme requete -->
![requete](docs/6eme%20requette.png)