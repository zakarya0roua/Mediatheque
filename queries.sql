USE library;

-- ** les prets en retard **
SELECT adherents.nom,
    adherents.prenom,
    prets.date_retour_prevue,
    ouvrages.titre
FROM adherents
    INNER JOIN prets ON adherents.id = prets.adherent_id
    INNER JOIN ouvrages ON prets.ouvrage_id = ouvrages.id
WHERE prets.date_retour_reelle IS NULL
    AND prets.date_retour_prevue < CURRENT_DATE();

-- 2. Afficher les ouvrages les plus empruntés
SELECT
    ouvrages.titre,
    COUNT(prets.id) AS nombre_emprunts
FROM ouvrages
INNER JOIN prets
    ON ouvrages.id = prets.ouvrage_id
GROUP BY ouvrages.id, ouvrages.titre
ORDER BY nombre_emprunts DESC
LIMIT 10;

-- 3. Afficher l'historique des prêts
SELECT
    prets.id,
    adherents.nom,
    adherents.prenom,
    ouvrages.titre,
    prets.date_sortie,
    prets.date_retour_prevue,
    prets.date_retour_reelle
FROM prets
INNER JOIN adherents
    ON prets.adherent_id = adherents.id
INNER JOIN ouvrages
    ON prets.ouvrage_id = ouvrages.id
ORDER BY prets.date_sortie DESC;

-- 4. Afficher les ouvrages jamais empruntés
SELECT
    ouvrages.id,
    ouvrages.titre,
    ouvrages.auteur
FROM ouvrages
LEFT JOIN prets
    ON ouvrages.id = prets.ouvrage_id
WHERE prets.id IS NULL;


-- 5. Afficher l'activité des adhérents
SELECT
    adherents.id,
    adherents.nom,
    adherents.prenom,
    COUNT(prets.id) AS nombre_emprunts
FROM adherents
LEFT JOIN prets
    ON adherents.id = prets.adherent_id
GROUP BY adherents.id, adherents.nom, adherents.prenom
HAVING COUNT(prets.id) > 1
ORDER BY nombre_emprunts DESC;

-- 6. Afficher le nombre d'emprunts par ouvrage
SELECT
    ouvrages.titre,
    COUNT(prets.id) AS nombre_emprunts
FROM ouvrages
LEFT JOIN prets
    ON ouvrages.id = prets.ouvrage_id
GROUP BY ouvrages.id, ouvrages.titre
HAVING COUNT(prets.id) > 1
ORDER BY nombre_emprunts DESC;

-- 7. Afficher le nombre d'ouvrages par catégorie
SELECT
    categories.libelle,
    COUNT(ouvrage_categories.ouvrage_id) AS nombre_ouvrages
FROM categories
LEFT JOIN ouvrage_categories
    ON categories.id = ouvrage_categories.categorie_id
GROUP BY categories.id, categories.libelle
ORDER BY nombre_ouvrages DESC;


-- 8. Afficher les adhérents ayant au moins 3 emprunts
SELECT
    adherents.nom,
    adherents.prenom,
    COUNT(prets.id) AS total_emprunts
FROM adherents
INNER JOIN prets
    ON adherents.id = prets.adherent_id
GROUP BY adherents.id, adherents.nom, adherents.prenom
HAVING COUNT(prets.id) >= 3
ORDER BY total_emprunts DESC
LIMIT 10;


