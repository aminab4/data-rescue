-- Diagnostic Novalis Services sur les exports fictifs.
-- Ouvrir data/novalis.sqlite et exécuter les requêtes une par une.

-- 1. Compter les fiches par source.
SELECT source, COUNT(*) AS nombre_fiches
FROM fiches_clients
GROUP BY source
ORDER BY source;

-- 2. Repérer plusieurs fiches du même dossier dans un même outil.
-- Les fiches d'un même client peuvent exister dans les deux outils.
SELECT source, reference_societe, COUNT(*) AS nombre_fiches
FROM fiches_clients
WHERE reference_societe IS NOT NULL
GROUP BY source, reference_societe
HAVING COUNT(*) > 1
ORDER BY source, reference_societe;

-- 3. Lister les fiches Finance dont l'adresse de facturation est incomplète.
SELECT id_fiche, nom_entreprise, rue_facturation, code_postal, ville, pays
FROM fiches_clients
WHERE source = 'Finance'
  AND (
    NULLIF(TRIM(rue_facturation), '') IS NULL
    OR NULLIF(TRIM(code_postal), '') IS NULL
    OR NULLIF(TRIM(ville), '') IS NULL
    OR NULLIF(TRIM(pays), '') IS NULL
  )
ORDER BY id_fiche;

-- 4. Conserver toutes les factures pour voir celles sans fiche Finance.
SELECT f.numero_facture, f.id_fiche_finance, f.date_facture, f.montant_eur
FROM factures AS f
LEFT JOIN fiches_clients AS c
  ON f.id_fiche_finance = c.id_fiche AND c.source = 'Finance'
WHERE c.id_fiche IS NULL
ORDER BY f.numero_facture;

-- 5. Comparer les fiches facturées et les entreprises actives à date fixe.
-- Les doublons de factures ou de fiches ne doivent pas gonfler le total.
-- Une facture sans fiche rattachée reste à vérifier avec la finance.
SELECT
  COUNT(DISTINCT c.id_fiche) AS fiches_facturees,
  COUNT(DISTINCT c.reference_societe) AS entreprises_actives,
  COUNT(DISTINCT CASE WHEN c.reference_societe IS NULL THEN c.id_fiche END)
    AS fiches_sans_reference
FROM factures AS f
JOIN fiches_clients AS c
  ON f.id_fiche_finance = c.id_fiche AND c.source = 'Finance'
WHERE f.date_facture BETWEEN '2025-12-01' AND '2026-11-30'
  AND f.statut_facture IN ('Émise', 'Payée');
