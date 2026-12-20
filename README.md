# Médiathèque

## Présentation
Projet SQL de gestion d'une médiathèque permettant de gérer les adhérents, les ouvrages, les catégories et les prêts.

## Technologies
- MySQL 8.0
- Docker
- SQL

## Structure du projet

```text
Mediatheque/
├── README.md
├── schema.sql
├── seed.sql
├── queries.sql
├── verification.sql
└── Untitled Diagram-Page-1.drawio.png
```

## Installation

### 1. Créer le conteneur MySQL

```bash
docker run -d --name library-db -e MYSQL_ROOT_PASSWORD=votre_mot_de_passe -e MYSQL_DATABASE=library -p 3308:3306 -v mediatheque_data:/var/lib/mysql mysql:8.0
```

### 2. Créer les tables

```bash
docker exec -i library-db sh -c 'exec mysql -uroot -p"$MYSQL_ROOT_PASSWORD" library' < schema.sql
```

### 3. Insérer les données

```bash
docker exec -i library-db sh -c 'exec mysql -uroot -p"$MYSQL_ROOT_PASSWORD" library' < seed.sql
```

### 4. Exécuter les requêtes

```bash
docker exec -i library-db sh -c 'exec mysql -uroot -p"$MYSQL_ROOT_PASSWORD" library' < queries.sql
```

## Diagramme ERD

Le diagramme ERD présente les tables, leurs attributs et les relations entre elles.

Fichier : `Untitled Diagram-Page-1.drawio.png`

## Auteur

Zakarya Roua  
YouCode Nador