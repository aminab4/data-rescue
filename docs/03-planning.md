# 03 Planning

Le projet est prévu sur 12 semaines dans le scénario Novalis. Le [diagnostic SQL](05-diagnostic-sql.md) montre quelques contrôles sur un extrait de 60 fiches. Le pilote décrit ci-dessous porterait sur 200 fiches.

| Phase | Semaines | Travaux | Livrables | Décision attendue |
|---|---|---|---|---|
| Cadrage | S1 à S2 | Recueillir les besoins, choisir les données et le site pilote, désigner les responsables | Note de cadrage et liste des acteurs | Valider le périmètre |
| Diagnostic | S3 à S4 | Décrire la circulation des données, examiner les erreurs et mesurer la situation de départ | Cartographie et bilan de qualité | Choisir les problèmes prioritaires |
| Règles communes | S5 à S6 | Définir les données, leurs sources, les contrôles et la procédure de correction | Dictionnaire des données et règles validées | Autoriser le pilote |
| Pilote | S7 à S10 | Appliquer la démarche sur 200 fiches fictives d’un site avec le commercial et la finance | Registre des corrections et bilan du pilote | Étendre, ajuster ou prolonger |
| Bilan et extension | S11 à S12 | Former les autres référents et préparer l’application aux autres sites et à la logistique | Guide court, plan d’extension et responsables du suivi | Valider la suite et les moyens |

La fin des 12 semaines correspond à une démarche testée et à un plan d’extension. Elle ne signifie pas que toutes les fiches de l’entreprise sont corrigées.

## Déroulement du pilote

| Semaine | Travail prévu |
|---|---|
| S7 | Former les référents, vérifier les accès et tester les corrections sur une copie |
| S8 | Appliquer les premières corrections validées et contrôler les liens entre outils |
| S9 | Tester les règles sur les créations et modifications de fiches ; traiter les difficultés |
| S10 | Mesurer les résultats, recueillir les retours et préparer la décision |

Un point hebdomadaire sert à revoir les erreurs, les blocages et les règles à préciser.

## Vérifications prévues

| Situation testée | Résultat attendu |
|---|---|
| Un utilisateur tente de créer un client déjà présent | La recherche permet de repérer la fiche existante avant création |
| Deux sociétés portent des noms proches | Les fiches restent séparées tant que leur identité commune n’est pas confirmée |
| Deux fiches d’un même client sont rapprochées | Les factures et commandes conservent le bon rattachement |
| Une adresse de facturation est incomplète | L’erreur est signalée et transmise au référent |
| Deux services calculent le nombre de clients actifs | Le résultat est identique à partir des mêmes données et de la même date d’arrêté |
| Un utilisateur sans droit de modification essaie de corriger une fiche | La modification est refusée |

## Conditions pour étendre la démarche

- Les règles sont approuvées par le commercial et la finance.
- Les tests critiques sur les accès et les liens avec les factures et commandes sont réussis.
- Les cibles de qualité sont atteintes ou les écarts font l’objet d’un plan accepté.
- Aucun problème critique n’est ouvert.
- Les prochains sites disposent de référents et de temps pour appliquer les règles.

Le comité peut prolonger le pilote si ces conditions ne sont pas réunies. Une revue est prévue trois mois après l’extension pour vérifier que les erreurs ne réapparaissent pas.
