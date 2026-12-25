CREATE DATABASE bibliothèque;
USE bibliothèque; 
CREATE TABLE categories (
idcategories INT PRIMARY KEY AUTO_INCREMENT,
nomcategories VARCHAR(50)	NOT NULL,
description	VARCHAR(150)
);
CREATE TABLE livres (
idlivres INT PRIMARY KEY AUTO_INCREMENT,
titrelivres	VARCHAR(100) NOT NULL,
auteur VARCHAR(100)	NOT NULL,
annee_publication INT , 
prix DECIMAL(6,2),
disponible BOOLEAN,
 idcategories INT,
FOREIGN KEY (idcategories) REFERENCES categories(idcategories) 
);

INSERT INTO categories (nomcategories, description)
VALUES
 ('Informatique', 'Livres sur la programmation'),
 ('Roman', 'Romans et littérature'),
 ('Science', 'Livres scientifiques');
 
INSERT INTO livres
(titrelivres, auteur, annee_publication, prix, disponible, idcategories)
VALUES
('PHP pour débutants', 'Jean Martin', 2022, 120, 1, 1),
('Apprendre SQL', 'Sara Ali', 2023, 150, 1, 1),
('Le Petit Prince', 'Antoine de Saint-Exupéry', 1943, 80, 1, 2),
('Les Misérables', 'Victor Hugo', 1862, 100, 0, 2),
('L’univers', 'Marc Dupont', 2021, 200, 1, 3),
('JavaScript moderne', 'Paul Bernard', 2024, 180, 0, 1),
('La science du vivant', 'Nadia Karim', 2020, 130, 1, 3);

SELECT *
FROM livres;

SELECT titrelivres, auteur
 FROM livres;
 
 SELECT *
 FROM livres
 WHERE prix > 120;
 
 SELECT *
FROM livres
WHERE disponible = 1

SELECT *
FROM livres
WHERE annee_publication >2020;

SELECT *
FROM livres
WHERE prix BETWEEN 100 AND 180;

SELECT *
FROM livres
ORDER BY prix DESC;

SELECT *
FROM livres
ORDER BY prix DESC
LIMIT 3;

SELECT COUNT(*) AS total_livres
FROM livres;

SELECT AVG(prix) AS prix_moyen
FROM livres;
 SELECT MAX(prix) AS prix_maximum
FROM livres;