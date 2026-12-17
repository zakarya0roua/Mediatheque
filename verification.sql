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