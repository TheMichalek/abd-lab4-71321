-- Wydłużony limit oczekiwania na zakończenie krótkiej transakcji
SET lock_timeout = '8s';

-- Dodanie pustej kolumny nie wymaga przepisywania tabeli
ALTER TABLE konta ADD COLUMN saldo_nowe NUMERIC(14, 2);

-- Przeniesienie danych do nowej kolumny
UPDATE konta SET saldo_nowe = saldo;

SELECT wlasciciel, saldo, saldo_nowe FROM konta ORDER BY wlasciciel;
