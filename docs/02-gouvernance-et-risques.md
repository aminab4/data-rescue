# 02 Gouvernance et risques

## Qui fait quoi ?

La gouvernance des données répond à trois questions : qui fixe les règles, qui les applique et qui tranche en cas de désaccord ?

| Rôle | Responsabilité |
|---|---|
| Direction financière, sponsor | Valide les objectifs et les moyens du projet |
| Comité de pilotage : finance, commercial, logistique et DSI | Arbitre les désaccords et valide les passages entre phases |
| Consultante SI / cheffe de projet | Organise les entretiens, suit les actions et prépare les décisions. C’est le rôle mis en pratique dans cette étude |
| Responsable commercial | Valide les règles sur l’identité du client et son statut commercial |
| Responsable finance | Valide les règles de facturation et la définition du client actif |
| Référents données du commercial et de la finance | Vérifient les fiches et traitent les demandes de correction |
| Responsable logistique | Vérifie les effets des changements sur les commandes |
| DSI | Gère les accès, les correspondances entre outils et les modifications techniques |

Le comité se réunit à la fin de chaque phase. Les référents font un point hebdomadaire pendant le pilote.

## Comment traiter une erreur ?

| Action | Qui intervient ? |
|---|---|
| Signaler le problème dans le registre de suivi | Utilisateur qui le constate |
| Vérifier la donnée et proposer une correction | Référent du service concerné |
| Valider la correction | Responsable métier de la donnée |
| Appliquer la correction autorisée | Référent habilité, avec la DSI si plusieurs outils sont touchés |
| Vérifier le résultat et fermer la demande | Référent avec le demandeur |

Une correction courante suit les règles déjà validées. Un rapprochement de fiches entre outils nécessite l’accord du commercial et de la finance. Un désaccord non résolu remonte au comité de pilotage.

## Matrice des risques

Probabilité et impact sont notés de 1 à 3. Score = probabilité × impact. Un score de 6 ou 9 est prioritaire, de 3 ou 4 demande un suivi régulier, de 1 ou 2 reste à surveiller.

| Risque | Probabilité | Impact | Score | Mesure prévue | Responsable |
|---|---|---|---|---|---|
| Rapprocher deux clients qui sont en réalité différents | 2 | 3 | 6 | Vérification des justificatifs et double validation avant rapprochement | Responsables commercial et finance |
| Perdre le lien avec les anciennes factures | 2 | 3 | 6 | Sauvegarde, conservation des correspondances et test avant modification | DSI |
| Continuer à créer des doublons | 3 | 2 | 6 | Recherche obligatoire avant création et contrôle chaque semaine | Référent commercial |
| Maintenir des chiffres différents entre services | 2 | 2 | 4 | Définition commune du client actif, même période et même date d’arrêté | Responsable finance |
| Donner des accès trop larges | 2 | 3 | 6 | Accès limités aux besoins de chaque rôle et test des habilitations | DSI |
| Manquer de temps pour corriger les données | 2 | 2 | 4 | Temps réservé aux référents et priorité aux erreurs qui bloquent le travail | Cheffe de projet |
| Reprendre les anciennes habitudes après le pilote | 2 | 2 | 4 | Procédure courte, formation et contrôle mensuel | Responsables métiers |

Les risques prioritaires sont suivis chaque semaine pendant le pilote. Le comité examine les risques restants avant d’autoriser l’extension.

## Registre de suivi des corrections

Exemple fictif de demande :

| N° | Problème | Responsable du suivi | Action attendue | État |
|---|---|---|---|---|
| D-01 | C-104 et F-208 semblent désigner Atlas Services | Référent commercial | Vérifier les justificatifs avec la finance avant tout rapprochement | À vérifier |

Chaque demande conserve la date du signalement, les fiches concernées, la décision, le validateur et la date de clôture.

## Conditions avant toute modification

- Les personnes autorisées à modifier les données sont identifiées.
- Une sauvegarde et une méthode de retour à l’état précédent sont disponibles.
- Les changements touchant plusieurs outils ont été testés sur une copie.
- Les commandes et factures restent reliées au bon client.
- Les personnes concernées savent où signaler un problème.

Si une correction produit un mauvais résultat, les modifications concernées sont arrêtées. La DSI et le responsable métier vérifient les effets avant de corriger ou de revenir à l’état précédent.
