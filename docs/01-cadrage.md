# 01 Cadrage

## Le besoin

Les services commercial, finance et logistique gèrent des informations sur les mêmes clients. Sans règles communes, chacun complète ses fichiers et corrige ses erreurs de son côté.

| Problème supposé | Conséquence pour l’entreprise |
|---|---|
| Un client enregistré plusieurs fois | Nombre de clients surestimé et historique dispersé |
| Adresse de facturation incomplète | Facture à reprendre et temps de traitement supplémentaire |
| Modification non transmise aux autres services | Informations différentes selon l’outil consulté |
| Définitions différentes du « client actif » | Rapports impossibles à comparer directement |
| Aucun responsable désigné | Erreurs qui restent sans correction |

Ces constats appartiennent au scénario fictif. Dans une mission réelle, ils seraient vérifiés par des entretiens et l’examen d’un échantillon de données.

## Objectifs

- Réduire les doublons et les informations manquantes.
- Définir une source de référence pour chaque donnée importante.
- Donner aux équipes une procédure simple de création et de correction.
- Comparer les rapports avec les mêmes définitions et la même date d’arrêté.

## Périmètre

| Inclus | Hors périmètre |
|---|---|
| Fiches de clients entreprises | Données des salariés et dossiers RH |
| Identifiant, nom, adresse de facturation et statut du client | Données bancaires et contacts individuels |
| Règles de création, modification et rapprochement des fiches | Remplacement des logiciels existants |
| Informations de facturation utiles au calcul des clients actifs | Refonte de la comptabilité ou des processus de vente |
| Pilote sur un site avec le commercial et la finance | Correction de toutes les données de l’entreprise en 12 semaines |

## Où passent les données ?

| Étape | Outil concerné | Utilisation | Point à vérifier |
|---|---|---|---|
| Création d’un client | Outil commercial (CRM) | Ouvrir la relation commerciale | Le client existe-t-il déjà ? |
| Préparation de la facturation | Outil de finance | Associer le bon client et son adresse de facturation | Les identifiants des deux outils sont-ils reliés ? |
| Suivi des commandes | Outil logistique | Retrouver le client d’une commande | Le même client est-il reconnu ? |
| Rapport mensuel | Tableau de bord BI | Compter les clients actifs | Les sources, la période et la définition sont-elles communes ? |

Le CRM est l’outil de gestion de la relation client. La BI, ou Business Intelligence, sert ici à produire les rapports de suivi.

## Règles communes proposées

Chaque donnée dispose d’une définition et d’une source de référence. Cela ne signifie pas que toutes les informations doivent être regroupées dans un nouvel outil.

| Donnée | Définition | Source de référence proposée | Règle de qualité |
|---|---|---|---|
| Identifiant client commun | Numéro qui relie les fiches d’un même client entre outils | Table de correspondance tenue par les référents et gérée par la DSI | Un seul identifiant commun par client validé |
| Nom de l’entreprise | Nom officiel du client entreprise | CRM, après validation du référent commercial | Renseigné et vérifié sur un justificatif adapté |
| Adresse de facturation | Adresse utilisée pour établir la facture | Outil de finance | Rue, ville, code postal et pays renseignés avant facturation |
| Statut commercial | Prospect, client ou fermé | CRM | Une valeur choisie dans la liste commune |
| Client actif | Client ayant au moins une facture non annulée sur les 12 mois précédant la date d’arrêté | Données de facturation, reliées à l’identifiant commun | Même période et même date d’arrêté pour tous les rapports |

Le statut commercial et le fait d’être un client actif sont deux informations différentes. Un prospect ne devient pas actif simplement parce qu’une fiche est créée.

## Traiter un doublon

1. Repérer deux fiches qui semblent concerner la même entreprise.
2. Comparer les informations et les justificatifs. Un nom similaire ne suffit pas.
3. Faire confirmer le rapprochement par le commercial et la finance.
4. Relier les fiches au même identifiant commun sans supprimer les factures ni les commandes.
5. Vérifier les rapports après la correction et garder une trace de la décision.

## Moyens à prévoir

Le budget serait estimé après le diagnostic : temps des équipes, examen des fichiers, corrections, éventuels réglages des outils, formation et suivi. Aucun montant n’est présenté comme un devis réel.
