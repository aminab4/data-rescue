# 05 Diagnostic SQL sur les données fictives

Les fiches clients et les factures ont été générées pour cette étude de cas. Elles simulent deux outils, le CRM du commercial et le système de facturation de la finance. J’examine leurs données pour comprendre ce qui peut fausser les chiffres et ce qui mérite une correction.

## Les fichiers

| Fichier | Contenu |
|---|---|
| [Fiches clients](../data/fiches-clients.csv) | 30 fiches du commercial et 30 de la finance |
| [Factures](../data/factures.csv) | 36 factures avec leur date, leur statut et la référence de la fiche Finance |
| [Base SQLite](../data/novalis.sqlite) | Les deux exports déjà chargés, prêts à interroger |
| [Contrôles SQL](../sql/diagnostic.sql) | Cinq requêtes commentées à exécuter l’une après l’autre |

Dans Excel, importe les CSV via **Données → À partir d’un fichier texte/CSV**. Sélectionne la virgule comme séparateur et garde le code postal au format texte pour conserver le zéro de `06000` ou de `06100`.

Chaque ligne a un identifiant de fiche, comme `C-104` ou `F-208`. Le champ `reference_societe` désigne l’entreprise à laquelle la fiche est censée correspondre. Les codes `NOV-...` sont inventés pour la simulation. Dans une mission, je vérifierais l’identité du client sur un justificatif avant de valider un rapprochement.

Les champs d’adresse de facturation sont contrôlés sur les fiches Finance, qui font référence pour ces données. Les cellules vides des exports sont enregistrées comme `NULL` dans la base.

## Exécuter les contrôles

Dans DB Browser for SQLite, ouvre `novalis.sqlite`. Copie une requête de `diagnostic.sql` dans l’onglet **Exécuter le SQL**, puis lance-la. [DB Browser for SQLite](https://sqlitebrowser.org/)

| Contrôle | Résultat sur l’extrait | Suite proposée |
|---|---|---|
| Volume par source | 30 fiches CRM et 30 fiches Finance | Garder ce volume comme point de départ pour comparer les contrôles |
| Référence répétée dans un même outil | Deux groupes, `NOV-002` dans le CRM et `NOV-007` en finance | Faire vérifier les fiches par les référents avant d’en garder une comme référence |
| Adresse de facturation incomplète | Trois fiches sur 30, soit 10 % | Faire compléter les adresses par la finance sur justificatif |
| Facture sans fiche Finance | `FAC-034` pointe vers `F-999`, absente de l’export | Demander à la finance si la fiche manque dans l’export ou si le rattachement est erroné |
| Clients actifs au 30 novembre 2026 | 21 fiches facturées rattachées, correspondant à 20 entreprises identifiables | Compter les entreprises par référence commune et suivre à part les factures sans rattachement |

Le calcul des clients actifs couvre les factures émises ou payées du 1er décembre 2025 au 30 novembre 2026 inclus. Deux fiches Finance de Rivage Logistique ont chacune une facture sur cette période. En comptant la référence entreprise une seule fois, le total passe de 21 fiches à 20 entreprises. Le cas de la facture `FAC-034` reste à vérifier avant de l’inclure.

## Quand faut-il valider à la main ?

| Fiches | Ce que je vois | Décision proposée |
|---|---|---|
| `C-104` et `F-208` | Atlas Services figure dans les deux outils avec la référence `NOV-004` | Relier les fiches à un client commun après validation du commercial et de la finance |
| `C-108` et `F-209` | Les deux fiches « Maison Silex » ont des références différentes | Garder les fiches séparées et vérifier les justificatifs s’il y a un doute |
| `C-110` et `F-211` | Les noms Azalée Éditions et AZALEE EDITIONS sont proches, mais la référence du CRM manque | Demander la référence au commercial avant de décider |

Je traiterais d’abord la facture sans fiche, puis les adresses manquantes qui gênent la facturation. Je proposerais ensuite un contrôle avant la création des fiches pour éviter que les doublons reviennent.
