USE money_tracker;

INSERT into categories(nom, description)
VALUE ("Alimentation", "Achats alimentaires et courses"), 
    ("Transport", "Déplacements, carburant et taxis"),
    ("Logement", "Loyer, électricité et eau"),
    ("Santé", "Médicaments et consultations médicales"),
    ("Salaire", "Revenus provenant du travail"),
    ("Loisirs", "Cinéma, restaurants et voyages");

-- SELECT * FROM categories;
-- INSERT INTO categories 

INSERT INTO transactions (amount, description, type, category_id)
VALUES
    (8500.00, "Salaire mensuel", "income", 5),
    (450.00, "Courses au supermarché", "expense", 1),
    (120.00, "Taxi", "expense", 2),
    (2500.00, "Paiement du loyer", "expense", 3),
    (300.00, "Consultation médicale", "expense", 4),
    (200.00, "Restaurant avec des amis", "expense", 3),
    (500.00, "Cours de programmation", "expense", 2),
    (8500.00, "Salaire mensuel", "income", 5),
    (350.00, "Achat de vêtements", "expense", 4),
    (180.00, "Carburant", "expense", 2),
    (600.00, "Courses alimentaires", "expense", 1),
    (1500.00, "Facture d'électricité et eau", "expense", 3),
    (1000.00, "Projet freelance", "income", 5),
    (250.00, "Achat de médicaments", "expense", 4),
    (400.00, "Sortie cinéma", "expense", 1),
    (8500.00, "Salaire mensuel", "income", 5),
    (700.00, "Courses du mois", "expense", 1),
    (150.00, "Transport en taxi", "expense", 2),
    (800.00, "Achat de livres", "expense", 3),
    (1200.00, "Achat d'un ordinateur", "expense", 4),
    (2000.00, "Travail freelance", "income", 5),
    (500.00, "Restaurant", "expense", 5),
    (8500.00, "Salaire mensuel", "income", 5),
    (2500.00, "Paiement du loyer", "expense", 3),
    (300.00, "Consultation médicale", "expense", 4),
    (900.00, "Courses alimentaires", "expense", 1),
    (2500.00, "Développement d'un site web freelance", "income", 5),
    (250.00, "Achat de chaussures", "expense", 5),
    (600.00, "Voyage et loisirs", "expense", 5),
    (8500.00, "Salaire mensuel", "income", 5);


update transactions set amount = 100 , description = "this was updated" where id = 2;

delete from transactions where id = 1;