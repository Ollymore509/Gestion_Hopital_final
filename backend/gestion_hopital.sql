-- ============================================================================
-- Gestion Hopital — Script d'installation de la base de données
-- ----------------------------------------------------------------------------
-- Ce fichier crée l'ensemble du schéma puis insère un jeu de données de
-- démonstration. À importer une seule fois après avoir créé la base
-- gestion_hopital dans phpMyAdmin (XAMPP).
--
-- Comptes de démonstration créés ci-dessous (mots de passe en clair) :
--   admin       / admin123       (rôle : Administrateur)
--   med         / medecin123     (rôle : Medecin)
--   secretaire  / secretaire123  (rôle : Secretaire)
--
-- Les mots de passe sont stockés sous forme de hashs bcrypt.
-- ============================================================================

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";
SET NAMES utf8mb4;

-- Nettoyage : permet de ré-importer par-dessus une installation existante.
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS prescription;
DROP TABLE IF EXISTS consultation;
DROP TABLE IF EXISTS medecin;
DROP TABLE IF EXISTS patient;
DROP TABLE IF EXISTS utilisateur;
SET FOREIGN_KEY_CHECKS = 1;

-- ---------------------------------------------------------------------------
-- Table : patient
-- ---------------------------------------------------------------------------
CREATE TABLE patient (
  Id_Patient INT(11) NOT NULL AUTO_INCREMENT,
  Nom VARCHAR(50) DEFAULT NULL,
  Prenom VARCHAR(50) DEFAULT NULL,
  Sexe VARCHAR(8) DEFAULT NULL,
  Tel VARCHAR(20) DEFAULT NULL,
  Adresse VARCHAR(100) DEFAULT NULL,
  Email VARCHAR(50) DEFAULT NULL,
  Date_enregistrement DATE DEFAULT NULL,
  PRIMARY KEY (Id_Patient)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO patient (Id_Patient, Nom, Prenom, Sexe, Tel, Adresse, Email, Date_enregistrement) VALUES
(1,  'Thermidor',   'Fabiola',    'Féminin',  '+509 3456-1120', '7, Rue Pavée, Port-au-Prince',          'fabiola.thermidor@gmail.com',   '2026-01-10'),
(2,  'Cassagnol',   'Hervé',      'Masculin', '+509 4701-8835', '31, Avenue Panaméricaine, Pétion-Ville', 'herve.cassagnol@yahoo.fr',      '2026-01-28'),
(3,  'Morisseau',   'Natacha',    'Féminin',  '+509 3289-4417', '55, Rue 18, Cap-Haïtien',               'natacha.morisseau@gmail.com',   '2026-02-14'),
(4,  'Dorsainvil',  'Reginald',   'Masculin', '+509 3910-6523', '19, Route de Frères, Pétion-Ville',     'reginald.dorsainvil@hotmail.com','2026-03-05'),
(5,  'Lafortune',   'Mirlande',   'Féminin',  '+509 4133-7708', '2, Impasse Jérémie, Delmas 75',         'mirlande.lafortune@gmail.com',  '2026-03-22'),
(6,  'Sévère',      'Duckens',    'Masculin', '+509 3645-2190', '40, Rue Espagnole, Jacmel',             'duckens.severe@gmail.com',      '2026-04-18'),
(7,  'Préval',      'Yolène',     'Féminin',  '+509 4502-8864', '88, Boulevard Toussaint Louverture, Tabarre', 'yolene.preval@yahoo.fr',  '2026-05-09'),
(8,  'Gédéon',      'Stanley',    'Masculin', '+509 3178-5541', '11, Rue Antoine Simon, Les Cayes',      'stanley.gedeon@gmail.com',      '2026-06-27'),
(9,  'Toussaint',   'Kettia',     'Féminin',  '+509 4867-3302', '26, Rue Bonne Foi, Pétion-Ville',       'kettia.toussaint@gmail.com',    '2026-08-15'),
(10, 'Hyppolite',   'Edouard',    'Masculin', '+509 3523-9178', '9, Avenue Magloire Ambroise, Port-au-Prince', 'edouard.hyppolite@outlook.com','2026-09-30');

-- ---------------------------------------------------------------------------
-- Table : medecin
-- ---------------------------------------------------------------------------
CREATE TABLE medecin (
  Code_Med VARCHAR(10) NOT NULL,
  Nom VARCHAR(50) NOT NULL,
  Prenom VARCHAR(50) NOT NULL,
  Specialite VARCHAR(50) DEFAULT NULL,
  Tel VARCHAR(20) DEFAULT NULL,
  PRIMARY KEY (Code_Med)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO medecin (Code_Med, Nom, Prenom, Specialite, Tel) VALUES
('MED01', 'Dorcélus',  'Rodrigue',  'Médecine générale', '+509 3700-2010'),
('MED02', 'Momplaisir','Fabienne',  'Cardiologie',       '+509 3700-2020'),
('MED03', 'Célestin',  'Emmanuel',  'Pédiatrie',         '+509 3700-2030'),
('MED04', 'Beauvais',  'Stéphanie', 'Médecine interne',  '+509 3700-2040'),
('MED05', 'François',  'Garry',     'Diabétologie',      '+509 3700-2050');

-- ---------------------------------------------------------------------------
-- Table : consultation
-- ---------------------------------------------------------------------------
CREATE TABLE consultation (
  no_Consultation INT(11) NOT NULL AUTO_INCREMENT,
  Id_Patient INT(11) DEFAULT NULL,
  Code_Med VARCHAR(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  Nom_Prenom_medecin VARCHAR(100) DEFAULT NULL,
  Telephone VARCHAR(15) NOT NULL,
  Poids DOUBLE DEFAULT NULL,
  Taille_cm DOUBLE DEFAULT NULL,
  Diagnostique TEXT DEFAULT NULL,
  Date_Consultation DATE DEFAULT NULL,
  Frais DECIMAL(10, 2) DEFAULT NULL,
  PRIMARY KEY (no_Consultation),
  KEY Id_Patient (Id_Patient),
  KEY fk_consultation_medecin (Code_Med),
  CONSTRAINT consultation_ibfk_1 FOREIGN KEY (Id_Patient) REFERENCES patient (Id_Patient),
  CONSTRAINT fk_consultation_medecin FOREIGN KEY (Code_Med) REFERENCES medecin (Code_Med)
    ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO consultation (no_Consultation, Id_Patient, Code_Med, Nom_Prenom_medecin, Telephone, Poids, Taille_cm, Diagnostique, Date_Consultation, Frais) VALUES
(1,  1,  'MED01', NULL, '+509 3700-2010', 57.0, 162, 'Rhinopharyngite aiguë avec toux sèche.',                       '2026-01-12', 1500.00),
(2,  2,  'MED02', NULL, '+509 3700-2020', 88.5, 176, 'Hypertension artérielle de stade 2, céphalées fréquentes.',     '2026-02-01', 2500.00),
(3,  3,  'MED01', NULL, '+509 3700-2010', 63.0, 167, 'Bronchite aiguë avec expectoration mucopurulente.',             '2026-02-15', 1500.00),
(4,  4,  'MED05', NULL, '+509 3700-2050', 95.2, 180, 'Diabète de type 2, HbA1c à 8,2 %.',                            '2026-03-06', 3000.00),
(5,  5,  'MED04', NULL, '+509 3700-2040', 51.3, 155, 'Gastrite chronique, douleurs épigastriques récurrentes.',        '2026-03-25', 2000.00),
(6,  1,  'MED04', NULL, '+509 3700-2040', 56.5, 162, 'Contrôle post-rhinopharyngite : guérison complète.',            '2026-04-02', 1000.00),
(7,  6,  'MED01', NULL, '+509 3700-2010', 78.0, 174, 'Paludisme simple confirmé par goutte épaisse.',                 '2026-04-20', 1500.00),
(8,  7,  'MED02', NULL, '+509 3700-2020', 64.8, 168, 'Arythmie sinusale bénigne, palpitations intermittentes.',        '2026-05-10', 2500.00),
(9,  8,  'MED01', NULL, '+509 3700-2010', 73.5, 175, 'Lombalgie mécanique aiguë.',                                    '2026-06-28', 1500.00),
(10, 2,  'MED02', NULL, '+509 3700-2020', 86.1, 176, 'Suivi hypertension : tension normalisée sous bithérapie.',       '2026-07-15', 1000.00),
(11, 9,  'MED04', NULL, '+509 3700-2040', 55.9, 160, 'Anémie mégaloblastique, carence en vitamine B12.',              '2026-08-18', 2000.00),
(12, 4,  'MED05', NULL, '+509 3700-2050', 92.0, 180, 'Suivi diabète : glycémie à jeun améliorée (1,15 g/L).',         '2026-09-10', 1500.00),
(13, 10, 'MED01', NULL, '+509 3700-2010', 82.3, 183, 'Pharyngite virale avec adénopathies cervicales.',               '2026-10-01', 1500.00),
(14, 5,  'MED04', NULL, '+509 3700-2040', 52.0, 155, 'Suivi gastrite : symptômes résolus sous IPP.',                  '2026-11-05', 1000.00),
(15, 7,  'MED02', NULL, '+509 3700-2020', 65.2, 168, 'Contrôle arythmie : rythme sinusal stable, ECG normal.',        '2026-12-03', 1000.00);

ALTER TABLE consultation AUTO_INCREMENT = 16;

-- ---------------------------------------------------------------------------
-- Table : prescription
-- Clé composite (no_consultation, prescription) : plusieurs prescriptions par
-- consultation possibles. La FK supprime automatiquement les prescriptions
-- associées lorsqu'une consultation est supprimée.
-- ---------------------------------------------------------------------------
CREATE TABLE prescription (
  no_consultation INT(11) NOT NULL,
  prescription VARCHAR(250) NOT NULL,
  PRIMARY KEY (no_consultation, prescription),
  KEY no_consultation (no_consultation),
  CONSTRAINT prescription_ibfk_1 FOREIGN KEY (no_consultation) REFERENCES consultation (no_Consultation) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO prescription (no_consultation, prescription) VALUES
(1,  'Paracétamol 1 g : 1 comprimé toutes les 8 heures pendant 4 jours'),
(1,  'Sirop antitussif dextrométhorphane : 10 mL 3 fois par jour pendant 5 jours'),
(2,  'Losartan 50 mg : 1 comprimé par jour le matin'),
(2,  'Hydrochlorothiazide 12,5 mg : 1 comprimé par jour'),
(2,  'Réduction de la consommation de sel, marche 30 min par jour'),
(3,  'Amoxicilline 500 mg : 1 comprimé 3 fois par jour pendant 7 jours'),
(3,  'Acétylcystéine 200 mg : 1 sachet 3 fois par jour pendant 5 jours'),
(4,  'Metformine 850 mg : 1 comprimé matin et soir au cours des repas'),
(4,  'Contrôle de l''HbA1c dans 3 mois'),
(4,  'Régime hypoglucidique et activité physique 150 min par semaine'),
(5,  'Oméprazole 20 mg : 1 gélule le matin à jeun pendant 4 semaines'),
(5,  'Éviter alcool, café et aliments épicés'),
(7,  'Artéméther-luméfantrine : 4 comprimés 2 fois par jour pendant 3 jours'),
(7,  'Paracétamol 500 mg en cas de fièvre, maximum 4 par jour'),
(8,  'Propranolol 40 mg : 1 comprimé 2 fois par jour'),
(8,  'Éviter caféine et stimulants, consulter si syncope'),
(9,  'Diclofénac 50 mg : 1 comprimé 2 fois par jour pendant 5 jours'),
(9,  'Myorelaxant thiocolchicoside 4 mg : 1 comprimé matin et soir pendant 5 jours'),
(9,  'Repos relatif, application de chaleur locale'),
(10, 'Poursuivre Losartan 50 mg + Hydrochlorothiazide 12,5 mg par jour'),
(11, 'Cyanocobalamine 1 000 µg : 1 injection IM par semaine pendant 4 semaines'),
(11, 'Acide folique 5 mg : 1 comprimé par jour pendant 3 mois'),
(12, 'Poursuivre Metformine 850 mg : 1 comprimé matin et soir'),
(12, 'Contrôle glycémie à jeun dans 2 mois'),
(13, 'Paracétamol 1 g : 1 comprimé 3 fois par jour pendant 3 jours'),
(13, 'Gargarisme eau salée tiède 3 fois par jour'),
(15, 'Poursuivre Propranolol 40 mg, contrôle ECG dans 6 mois');

-- ---------------------------------------------------------------------------
-- Table : utilisateur
-- Les mots de passe sont stockés sous forme de hashs bcrypt (coût 10).
-- Les valeurs en clair correspondantes sont rappelées dans l'en-tête de ce
-- fichier et dans le README.
-- ---------------------------------------------------------------------------
CREATE TABLE utilisateur (
  Id_Utilisateur INT(11) NOT NULL AUTO_INCREMENT,
  nomUtilisateur VARCHAR(50) DEFAULT NULL,
  motPasse VARCHAR(100) DEFAULT NULL,
  role VARCHAR(25) DEFAULT NULL,
  PRIMARY KEY (Id_Utilisateur)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO utilisateur (Id_Utilisateur, nomUtilisateur, motPasse, role) VALUES
(1, 'admin',      '$2b$10$oaxGVCTqHTE4E1Q.6QCxu.G/S8zefSe0i3BSJr7emU8MoL8Xgdwzq', 'Administrateur'),
(2, 'med',        '$2b$10$BGm/nwlzIh81HESb26TJPewUiMn/7Y6JmSHOU576LpcxpEQg/uQ82', 'Medecin'),
(3, 'secretaire', '$2b$10$vlerwBZc7JChekkns63BjOeobKPuIUEyNZoXeGEvIJDp413GYQPRm', 'Secretaire');

ALTER TABLE utilisateur AUTO_INCREMENT = 4;
