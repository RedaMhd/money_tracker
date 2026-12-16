
-- En tant que développeur Back-End, je vais afficher toutes les transactions enregistrées.
SELECT * FROM transactions;

-- En tant que développeur Back-End, je vais afficher uniquement les revenus.
-- En tant que développeur Back-End, je vais afficher uniquement les dépenses.
SELECT * FROM transactions where type = "income";
SELECT * FROM transactions where type = "expense";


-- En tant que développeur Back-End, je vais rechercher les transactions dont le montant dépasse 500 DH.
SELECT * FROM transactions where amount > 500;


-- En tant que développeur Back-End, je vais afficher les transactions effectuées entre deux dates.
SELECT id FROM transactions WHERE transaction_date >= '2026-4-2' AND transaction_date <= '2026-4-6';
SELECT id FROM transactions WHERE transaction_date BETWEEN '2026-4-2' AND '2026-4-6';


-- En tant que développeur Back-End, je vais rechercher les transactions appartenant à une catégorie précise.
SELECT id FROM transactions WHERE category_id = 2;

-- En tant que développeur Back-End, je vais rechercher les transactions dont la description contient un mot précis.
SELECT description from transactions where description LIKE '%test%';


-- En tant que développeur Back-End, je vais afficher les transactions triées par date ou par montant.
SELECT * FROM transactions where amount > 1100 OR transaction_date <= '2026-5-1';

-- En tant que développeur Back-End, je vais afficher les 5 transactions ayant les montants les plus élevés.
SELECT amount from transactions ORDER BY amount desc LIMIT 5;

-- En tant que développeur Back-End, je vais afficher les 10 dernières transactions enregistrées.
SELECT * FROM transactions ORDER BY id DESC LIMIT 10;


-- ============================ SQL — Calculs et statistiques financières ============================

-- En tant que développeur Back-End, je vais calculer le total des revenus.
SELECT SUM(amount) from transactions where type = 'income';

-- En tant que développeur Back-End, je vais calculer le total des dépenses.
SELECT SUM(amount) from transactions where type = 'expense';


-- En tant que développeur Back-End, je vais calculer le solde actuel (revenus - dépenses).
SELECT SUM(amount) into @totincm from transactions where type = 'income';

SELECT SUM(amount) into @totexps from transactions where type = 'expense';

set @balance = @totincm - @totexps;
SELECT @balance as balance;

-- En tant que développeur Back-End, je vais calculer le nombre total de transactions.
SELECT COUNT(*) from transactions;


-- En tant que développeur Back-End, je vais calculer le montant moyen des dépenses
SELECT AVG(amount) from transactions where type = 'income';


-- En tant que développeur Back-End, je vais identifier la dépense la plus élevée.
SELECT max(amount) from transactions where type = 'income';

-- En tant que développeur Back-End, je vais identifier la dépense la moins élevée.
SELECT min(amount) from transactions where type = 'income';


-- En tant que développeur Back-End, je vais calculer le montant total des dépenses effectuées pendant un mois précis.
SELECT SUM(amount) from transactions where transaction_date BETWEEN '2026-1-1' and '2026-1-31' and type= 'income';

-- En tant que développeur Back-End, je vais calculer le montant total des revenus effectués pendant un mois précis
SELECT SUM(amount) from transactions where transaction_date BETWEEN '2026-1-1' and '2026-1-31' and type= 'expense';


