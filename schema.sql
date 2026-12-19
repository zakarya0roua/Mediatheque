
CREATE DATABASE IF NOT EXISTS library;

USE library;   -- nkhdmo hadi 

CREATE TABLE IF NOT EXISTS adherents ( -- ila makanx nxao tabl
    id INT AUTO_INCREMENT PRIMARY KEY, -- ikon farid o y3ti id jdid 
    nom VARCHAR(100) NOT NULL,  --  lhad a9sa nta3 ahrof o maidonx null 
    prenom VARCHAR(100) NOT NULL, 
    email VARCHAR(150) NOT NULL UNIQUE,   -- bax mayt3awdx email 
    telephone VARCHAR(20),
    date_inscription DATE NOT NULL,  -- talrikh 
    statut ENUM('actif', 'suspendu') DEFAULT 'actif'
);
9
CREATE TABLE IF NOT EXISTS ouvrages (    -- Ma3lomat al kitab
    id INT AUTO_INCREMENT PRIMARY KEY,
    auteur VARCHAR(100) NOT NULL,
    isbn VARCHAR(150)  UNIQUE NOT NULL,
    annee_publication SMALLINT,
    titre VARCHAR(250) NOT NULL,
    nombre_exemplaires INT NOT NULL DEFAULT 1,

    CHECK (nombre_exemplaires >= 0),
    CHECK (annee_publication BETWEEN 1000 AND 2026)
);

CREATE TABLE IF NOT EXISTS categories (     -- ma3lomat tsnif al kitaab 
    id INT AUTO_INCREMENT PRIMARY KEY,
    libelle VARCHAR(100) NOT NULL UNIQUE,
    description TEXT   -- i9dr ikon 3ndna wasf twil  
);

CREATE TABLE IF NOT EXISTS prets (    -- 3amalyat i3ara 
    id INT AUTO_INCREMENT PRIMARY KEY,
    date_sortie DATE NOT NULL, 
    date_retour_prevue DATE NOT NULL,
    date_retour_reelle DATE NULL,
    adherent_id INT NOT NULL,  -- ism xakhs li khda ktab 
    ouvrage_id INT NOT NULL,

    FOREIGN KEY (adherent_id) REFERENCES adherents(id) ON DELETE RESTRICT,
    FOREIGN KEY (ouvrage_id) REFERENCES ouvrages(id) ON DELETE RESTRICT
);


CREATE TABLE IF NOT EXISTS ouvrage_categories (
    ouvrage_id INT NOT NULL, 
    categorie_id INT NOT NULL,

    PRIMARY KEY (ouvrage_id, categorie_id), -- bax lktab maytxjlx jojj mrat m3a nafs tasnif  

    FOREIGN KEY (ouvrage_id) REFERENCES ouvrages(id) ON DELETE CASCADE,
    FOREIGN KEY (categorie_id) REFERENCES categories(id) ON DELETE CASCADE
);

