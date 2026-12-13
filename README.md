
# Mini-lab SQL – Ma vidéothèque

## Description
Projet pratique pour apprendre SQL avec MySQL.
Gestion des films et des avis.

## Technologies
- MySQL
- Docker
- Docker Compose
- VS Code
- Database Client

## Installation et lancement

### 1. Lancer Docker
```bash
docker compose up -d
```

### 2. Vérifier le conteneur
```bash
docker ps
```

### 3. Se connecter à MySQL
```bash
docker exec -it ma-base mysql -u root -p
```

### 4. Créer la base de données
```sql
CREATE DATABASE videotheque;
```

### 5. Utiliser la base
```sql
USE videotheque;
```

## Structure de la base

### Table films
Gestion des informations des films.

### Table avis
Gestion des avis associés aux films.

## Fichier SQL
Le fichier mini-lab.sql contient :
- Création des tables
- Insertion des données
- Requêtes SELECT
- UPDATE et DELETE
- Jointures INNER JOIN et LEFT JOIN
- Tests des contraintes et des erreurs
