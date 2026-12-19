USE library;

SELECT id, nom, prenom FROM adherents;

SELECT COUNT(*) AS total_categories FROM categories;
SELECT COUNT(*) AS total_ouvrages FROM ouvrages;


SELECT COUNT(*) AS total_adherents  FROM adherents;

SELECT COUNT(*) AS total_prets FROM prets;

SELECT COUNT(*) AS total_association FROM ouvrage_categories;

-- ktab matxjlat hta i3ara mno 
SELECT o.id, o.titre FROM  ouvrages o LEFT JOIN prets p ON o.id = p.ouvrage_id WHERE p.id IS NULL;

-- i3ara ma3ndhax adherent
SELECT p.id, p.adherent_id FROM prets p LEFT JOIN adherents a ON p.adherent_id = a.id WHERE a.id IS NULL;

--  i3ara bortabita b all kitab 
SELECT p.id, p.ouvrage_id FROM prets p LEFT JOIN ouvrages o ON p.ouvrage_id = o.id WHERE o.id IS NULL;




-- Test 1: Vérifier l'unicité de l'email
-- Action : insertion d'un adhérent avec un email déjà existant
-- Résultat attendu : rejet de l'insertion
-- Résultat obtenu : ERROR 1062 Duplicate entry
-- Statut : PASS


-- Test 2: Vérifier l'unicité de l'ISBN
-- Action : insertion d'un ouvrage avec un ISBN déjà existant
-- Résultat attendu : rejet de l'insertion
-- Résultat obtenu : ERROR 1062 Duplicate entry
-- Statut : PASS


-- Test 3: Vérifier ON DELETE RESTRICT
-- Action : suppression d'un adhérent ayant des prêts
-- Résultat attendu : suppression refusée
-- Résultat obtenu : ERROR 1451 (foreign key constraint fails)
-- Statut : PASS

```sql
-- Test 4: Vérifier la valeur par défaut du statut
-- Action : insertion d'un adhérent sans préciser le statut
-- Résultat attendu : le statut doit être "actif"
-- Résultat obtenu : le statut par défaut est "actif"
-- Statut : PASS


-- Test 5: Vérifier la contrainte CHECK sur nombre_exemplaires
-- Action : insertion d'un ouvrage avec un nombre_exemplaires négatif
-- Résultat attendu : rejet de l'insertion
-- Résultat obtenu : ERROR 3819 (CHECK constraint is violated)
-- Statut : PASS


-- Test 6: Vérifier la contrainte CHECK sur annee_publication
-- Action : insertion d'un ouvrage avec une année hors limites
-- Résultat attendu : rejet de l'insertion
-- Résultat obtenu : insertion refusée par la contrainte CHECK
-- Statut : PASS


-- Test 7: Vérifier l'intégrité référentielle
-- Action : insertion d'un prêt avec un adherent_id inexistant
-- Résultat attendu : rejet de l'insertion
-- Résultat obtenu : ERROR 1452 (foreign key constraint fails)
-- Statut : PASS
```
