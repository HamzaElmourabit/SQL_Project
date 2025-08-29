-- Mini-projet : Gestion Employés
-- Création de la base de données et des tables

CREATE DATABASE IF NOT EXISTS Gestion_Employes;
USE Gestion_Employes;

-- Table des départements
CREATE TABLE Departements (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    localisation VARCHAR(100)
);

-- Table des employés
CREATE TABLE Employes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    poste VARCHAR(100),
    salaire DECIMAL(10,2),
    date_embauche DATE
);

-- Relation employés-départements
CREATE TABLE Relations (
    employe_id INT,
    departement_id INT,
    PRIMARY KEY (employe_id, departement_id),
    FOREIGN KEY (employe_id) REFERENCES Employes(id) ON DELETE CASCADE,
    FOREIGN KEY (departement_id) REFERENCES Departements(id) ON DELETE CASCADE
);

-- Insertion de données exemples
INSERT INTO Departements (nom, localisation) VALUES
('Informatique', 'Casablanca'),
('Ressources Humaines', 'Rabat'),
('Finance', 'Marrakech');

INSERT INTO Employes (nom, prenom, poste, salaire, date_embauche) VALUES
('Benali', 'Ahmed', 'Développeur', 12000.00, '2022-01-15'),
('Karim', 'Samira', 'RH Manager', 15000.00, '2021-05-10'),
('Omar', 'Youssef', 'Comptable', 10000.00, '2023-03-20');

INSERT INTO Relations (employe_id, departement_id) VALUES
(1, 1),
(2, 2),
(3, 3);

-- Requêtes de test
-- 1. Lister tous les employés et leurs départements
SELECT e.nom, e.prenom, e.poste, d.nom AS departement
FROM Employes e
JOIN Relations r ON e.id = r.employe_id
JOIN Departements d ON r.departement_id = d.id;

-- 2. Augmenter le salaire de 10% pour les employés d’Informatique
UPDATE Employes
SET salaire = salaire * 1.10
WHERE id IN (SELECT employe_id FROM Relations WHERE departement_id = 1);

-- 3. Supprimer un département
DELETE FROM Departements WHERE nom = 'Finance';
