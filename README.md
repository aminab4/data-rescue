# Data Rescue | Gouvernance et qualité des données clients

Étude de cas fictive en conseil SI et data management. Je compare les données du commercial et de la finance pour repérer les erreurs, proposer des règles communes et préciser qui s’occupe des corrections.

**Données 100 % synthétiques.** Les 60 fiches clients et les 36 factures ont été générées pour cette étude de cas. Elles contiennent volontairement des doublons, des adresses incomplètes et des erreurs de rattachement.

[Voir le diagnostic SQL](docs/05-diagnostic-sql.md) · [Ouvrir les fiches clients](data/fiches-clients.csv) · [Lire le dossier de gouvernance](docs/02-gouvernance-et-risques.md)

## Le problème

Novalis Services est une entreprise fictive de 1 000 salariés, répartis sur trois sites. Le commercial, la finance et la logistique utilisent les mêmes données clients dans des outils différents.

Un client peut être enregistré deux fois, une adresse peut manquer et deux services peuvent annoncer un nombre différent de clients actifs. Cela entraîne des corrections manuelles, des erreurs de facturation et des rapports difficiles à comparer.

## Le projet

L’objectif est de définir des règles communes et de préciser qui crée, vérifie et corrige les données. La démarche commence par un pilote sur un site, avec le commercial et la finance, avant une extension aux autres équipes.

| Point | Choix retenu pour le cas |
|---|---|
| Sponsor | Direction financière |
| Équipes concernées | Commercial, finance, logistique et Direction des Systèmes d’Information (DSI) |
| Données étudiées | Fiches clients entreprises et informations nécessaires au suivi des clients actifs |
| Extrait de démonstration | 60 fiches clients et 36 factures fictives |
| Pilote proposé | 200 fiches clients sur un site, pendant quatre semaines |
| Durée du projet proposé | 12 semaines |
| Résultat attendu | Des règles de qualité, des responsables identifiés et un suivi des corrections |

Le diagnostic SQL porte sur cet extrait. Le pilote de 200 fiches et son planning font partie du scénario d’entreprise.

## Mokka enquête 🐾

Le commercial et la finance ont chacun une fiche « Maison Silex ». Est-ce la même entreprise ?

| Source | Fiche | Nom | Référence société | Ville |
|---|---|---|---|---|
| Commercial | C-108 | Maison Silex | NOV-008 | Lyon |
| Finance | F-209 | Maison Silex | NOV-039 | Bordeaux |

<details>
<summary>Voir la décision proposée</summary>

Je garde les deux fiches séparées. Leurs références société sont différentes. Je demanderais au commercial et à la finance de vérifier les justificatifs si un rapprochement était proposé.

</details>

## Les documents

| Document | Ce qu’il explique |
|---|---|
| [01 Cadrage](docs/01-cadrage.md) | Le besoin, les données utilisées, leur circulation et les règles de qualité |
| [02 Gouvernance et risques](docs/02-gouvernance-et-risques.md) | Qui décide, qui corrige et comment éviter les erreurs |
| [03 Planning](docs/03-planning.md) | Les étapes, les livrables et les conditions pour étendre la démarche |
| [04 Conduite du changement](docs/04-conduite-du-changement.md) | L’accompagnement des équipes et les indicateurs de suivi |
| [05 Diagnostic SQL](docs/05-diagnostic-sql.md) | Les contrôles sur l’extrait, leurs résultats et les décisions proposées |

## Planning en bref

Cadrage (S1 à S2) → Diagnostic (S3 à S4) → Règles communes (S5 à S6) → Pilote (S7 à S10) → Bilan et extension (S11 à S12).

## Pourquoi ce projet

Je suis en Bachelor Ingénierie des données & Business Intelligence et je souhaite poursuivre en management des systèmes d’information.

Ce projet me permet d’aborder les données du point de vue de leur gestion dans l’entreprise : comprendre les besoins des services, définir des responsabilités et préparer un plan d’amélioration. Il fait le lien entre mon parcours en data et mon intérêt pour le conseil et le pilotage de projets SI.

## Auteur

Amina Boukyoud, Bachelor Ingénierie des données & Business Intelligence.

[LinkedIn](https://www.linkedin.com/in/amina-b-046331355)
