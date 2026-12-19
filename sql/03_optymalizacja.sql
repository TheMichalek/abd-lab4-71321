-- 1. Indeksy na kolumnach używanych w WHERE i przy łączeniu tabel
CREATE INDEX IF NOT EXISTS idx_zamowienia_data_kwota ON zamowienia (data_zam, kwota);
CREATE INDEX IF NOT EXISTS idx_zamowienia_klient ON zamowienia (klient_id);
CREATE INDEX IF NOT EXISTS idx_klienci_miasto ON klienci (miasto);

-- 2. Aktualizacja statystyk tabel
ANALYZE klienci;
ANALYZE zamowienia;

-- 3. Zapytanie 1 po poprawce: zakres dat bez funkcji na kolumnie
EXPLAIN ANALYZE
SELECT id, klient_id, kwota, data_zam
FROM zamowienia
WHERE data_zam >= TIMESTAMP '2025-01-01'
  AND data_zam < TIMESTAMP '2026-01-01'
  AND kwota > 400;

-- 4. Zapytanie 2 po poprawce: LEFT JOIN zachowuje klientów bez zamówień
EXPLAIN ANALYZE
SELECT k.email, COUNT(z.id) AS ile_zamowien
FROM klienci k
LEFT JOIN zamowienia z ON z.klient_id = k.id
WHERE k.miasto = 'Rzeszów'
GROUP BY k.id, k.email;
