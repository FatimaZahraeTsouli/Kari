-- =====================================
-- Projet KARI
-- Insértion des données  initiales
-- =====================================

 INSERT INTO clients
 (ref_carnet, nom, prenom, telephone, email, ville, date_permis, source, remarque)
  VALUES
 ('C01', 'El Amrani', 'Karim', '0612345601', 'karimelamrani@exemple.ma', 'Nador', '2015-06-12', 'Facebook', NULL),
 ('C02', 'Benali', 'Sara', '0623456702', 'sara.benali@exemple.ma', 'Nador', '2019-03-04', 'bouche-a-oreille', NULL),
 ('C03', 'Ouazzani', 'Mehdi', '0634567803', 'mehdi.ouazzani@exemple.ma', 'Selouane', '2012-11-20', 'passage', NULL),
 ('C04', 'Haddou', 'Nadia', '0645678904', 'nadia.haddou@exemple.ma', 'Nador', '2020-09-15', 'Facebook', NULL),
 ('C05', 'Martin', 'Julien', '0656789005', 'julien.martin@exemple.fr', 'Lyon', '2010-01-08', 'Booking', NULL),
 ('C06', 'Ait Brahim', 'Youssra', '0667890106', 'youssra.aitbrahim@exemple.ma', 'Zaio', '2018-07-30', 'bouche-a-oreille', NULL),
 ('C07', 'Tahiri', 'Omar', '0678901207', 'omar.tahiri@exemple.ma', 'Nador', '2016-05-22', 'passage', 'bon client'),
 ('C08', 'Rahmouni', 'Imane', '0689012308', 'imane.rahmouni@exemple.ma', 'Al Hoceima', '2021-02-11', 'Instagram', NULL),
 ('C09', 'Garcia', 'Lucia', '0690123409', 'lucia.garcia@exemple.es', 'Malaga', '2014-10-03', 'Booking', 'visiteuse MRE amie'),
 ('C10', 'Bouzid', 'Anas', '0601234510', 'anas.bouzid@exemple.ma', 'Nador', '2022-12-01', 'Facebook', 'jamais loue');


 INSERT INTO vehicule
 (immatriculation, marque, modele, annee, carburant, couleur, prix_jour, kilometrage)  
   VALUES
    ('48213-A-6', 'Dacia', 'Logan', '2021', 'diesel', 'blanc', '25000','45200'),
    ('51877-B-6', 'Renault', 'Clio 5', '2022', 'essence', 'gris','30000', '31800'),
    ('60342-A-6', 'Peugeot' ,'208', '2023', 'essence', 'rouge', '35000', '18900'),
    ('37129-D-6', 'Hyundai', 'Accent', '2020', 'diesel', 'noir', '28000', '78400'),
    ('55901-B-6', 'Dacia', 'Duster', '2022', 'diesel', 'bleu', '45000', '40150'),
    ('62458-A-6', 'Toyota', 'Corolla Hybride', '2024', 'hybride', 'blanc', '60000', '9600');