USE videotheque;

CREATE TABLE films (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titre VARCHAR(150) NOT NULL,
    realisateur VARCHAR(100) NOT NULL,
    annee INT NOT NULL,
    genre VARCHAR(50),
    duree_min INT,
    note DECIMAL(3,1) NULL,
    vu BOOLEAN DEFAULT FALSE,
    date_ajout DATE
);

INSERT INTO films (titre, realisateur, annee, genre, duree_min, note, vu, date_ajout)
VALUES
('Titanic', 'James Cameron', 1997, 'Romance', 195, 9.0, TRUE, '2026-12-13'),
('The Dark Knight', 'Christopher Nolan', 2008, 'Action', 152, 9.5, TRUE, '2026-12-13'),
('Interstellar', 'Christopher Nolan', 2014, 'Science Fiction', 169, 9.5, TRUE, '2026-12-13'),
('Parasite', 'Bong Joon-ho', 2019, 'Drame', 132, 9.0, TRUE, '2026-12-13'),
('Barbie', 'Greta Gerwig', 2023, 'Comédie', 114, NULL, FALSE, '2026-12-13'),
('Oppenheimer', 'Christopher Nolan', 2023, 'Drame', 180, NULL, FALSE, '2026-12-13'),
('Le Fabuleux Destin d''Amélie Poulain', 'Jean-Pierre Jeunet', 2001, 'Romance', 122, 8.5, TRUE, '2026-12-13');

--Lire et filtrer
--1
SELECT * FROM films;

--2
SELECT titre, annee FROM films;

--3
SELECT * FROM films
WHERE genre = 'Action';

--4
SELECT * FROM films
WHERE vu = TRUE AND note >= 8;

--5
SELECT * FROM films
WHERE vu = FALSE;

--6
SELECT * FROM films
WHERE annee < 2010 OR duree_min > 150;

--7
SELECT * FROM films
WHERE titre LIKE '%Dark%';

--8
SELECT * FROM films
WHERE note IS NULL;

--9
SELECT * FROM films
ORDER BY annee DESC;

--10
SELECT * FROM films
ORDER BY note DESC
LIMIT 3;

--11
SELECT COUNT(*) AS nombre_films_non_vus
FROM films
WHERE vu = FALSE;

--Modifier
--1
UPDATE films
SET vu = TRUE, note = 9.5
WHERE titre = 'Inception';

--2
UPDATE films
SET titre = 'The Dark Knight'
WHERE titre = 'Dark Knight';

--3
UPDATE films
SET duree_min = duree_min + 10
WHERE titre = 'Inception';

--supprimer
--1
DELETE FROM films
WHERE id = 1;

SELECT * FROM films
WHERE id = 1;

--2
DELETE FROM films
WHERE genre = 'Action';

SELECT * FROM films
WHERE genre = 'Action';

--Le piège, puis les règles

-- Creer une copie de la table films avec toutes ses donnees

CREATE TABLE films_copie AS
SELECT * FROM films;

-- Toutes les notes ont été remplacees par 0
UPDATE films_copie
SET note = 0;

-- Nombre de lignes modifiees : 7
SELECT titre, note
FROM films_copie;

-- Supprimer la table films_copie
DROP TABLE films_copie;

--Une deuxième table reliée

--1
CREATE TABLE avis (
    id INT AUTO_INCREMENT PRIMARY KEY,
    film_id INT NOT NULL,
    auteur VARCHAR(50) NOT NULL,
    commentaire TEXT,
    date_avis DATE,
    FOREIGN KEY (film_id)
    REFERENCES films(id)
);

INSERT INTO avis (film_id, auteur, commentaire, date_avis)
VALUES
(1, 'Sara', 'Excellent film !', '2026-12-10'),
(1, 'Amine', 'Très intéressant.', '2026-12-11'),
(2, 'Salma', 'Une belle histoire.', '2026-12-12'),
(2, 'Youssef', 'J ai beaucoup aimé.', '2026-12-13'),
(3, 'Nadia', 'Un film magnifique.', '2026-12-13');

--2
SELECT f.titre, a.auteur, a.commentaire
FROM avis AS a
INNER JOIN films AS f
ON a.film_id = f.id;

--3
SELECT f.titre, COUNT(a.id) AS nombre_avis
FROM films AS f
INNER JOIN avis AS a
ON f.id = a.film_id
GROUP BY f.titre;

--4
SELECT f.titre, COUNT(a.id) AS nombre_avis
FROM films AS f
LEFT JOIN avis AS a
ON f.id = a.film_id
GROUP BY f.titre;

--5
INSERT INTO avis (film_id, auteur, commentaire)
VALUES (999, 'Sara', 'Très bon film');

SELECT f.id, f.titre
FROM films AS f
INNER JOIN avis AS a
ON f.id = a.film_id;