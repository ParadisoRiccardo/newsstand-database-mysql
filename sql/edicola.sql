-- PROGETTO BASI DI DATI AA 25/26 
-- Gestione Edicola 
-- Autore: Riccardo Paradiso

DROP SCHEMA IF EXISTS edicola;
CREATE SCHEMA IF NOT EXISTS edicola;

USE edicola;

-- CREAZIONE TABELLE
CREATE TABLE Prodotto (
  CodProdotto VARCHAR(10) PRIMARY KEY,
  Nome VARCHAR(100) NOT NULL,
  Tipo VARCHAR(20) NOT NULL,
  Prezzo DECIMAL(6,2) NOT NULL,
  Quantita INT NOT NULL
);

CREATE TABLE Vendita (
  IdVendita INT PRIMARY KEY,
  DataOra TIMESTAMP NOT NULL,
  MetodoPagamento VARCHAR(20) NOT NULL
);

CREATE TABLE Contiene (
  CodProdotto VARCHAR(10) NOT NULL,
  IdVendita INT NOT NULL,
  QuantitaVenduta INT NOT NULL,
  PrezzoUnitario DECIMAL(6,2) NOT NULL,
  PRIMARY KEY (CodProdotto, IdVendita),
  FOREIGN KEY (CodProdotto) REFERENCES Prodotto(CodProdotto) ON UPDATE CASCADE,
  FOREIGN KEY (IdVendita) REFERENCES Vendita(IdVendita) ON DELETE CASCADE ON UPDATE CASCADE
);

-- INSERIMENTO DATI INIZIALI

-- Prodotti presenti in edicola
INSERT INTO Prodotto VALUES
  ('P001', 'Corriere della Sera', 'giornale', 1.50, 30),
  ('P002', 'La Repubblica', 'giornale', 1.50, 25),
  ('P003', 'Il Sole 24 Ore', 'giornale', 2.50, 15),
  ('P004', 'Focus', 'rivista', 4.90, 20),
  ('P005', 'National Geographic', 'rivista', 5.90, 12),
  ('P006', 'Topolino', 'rivista', 3.50, 18),
  ('P007', 'Enigmistica piu', 'rivista', 2.00, 22),
  ('P008', 'Harry Potter e la pietra', 'libro', 12.00, 3),
  ('P009', 'Il nome della rosa', 'libro', 10.00, 4),
  ('P010', 'Carte pokemon', 'altro', 5.00, 50),
  ('P011', 'Chi', 'rivista', 7.99, 7);
  

-- Vendite registrate nel mese 
INSERT INTO Vendita VALUES
  (1, '2026-05-01 08:15:00', 'contanti'),
  (2, '2026-05-02 09:30:00', 'carta'),
  (3, '2026-05-03 10:00:00', 'contanti'),
  (4, '2026-05-04 08:05:00', 'carta'),
  (5, '2026-05-05 11:20:00', 'contanti'),
  (6, '2026-05-06 08:45:00', 'contanti'),
  (7, '2026-05-07 12:10:00', 'carta'),
  (8, '2026-05-08 09:00:00', 'contanti'),
  (9, '2026-05-09 14:30:00', 'carta'),
  (10, '2026-05-10 08:20:00', 'contanti'),
  (11, '2026-05-11 09:10:00', 'carta'),
  (12, '2026-05-12 10:40:00', 'contanti'),
  (13, '2026-05-13 08:55:00', 'carta'),
  (14, '2026-05-14 11:30:00', 'contanti'),
  (15, '2026-05-15 08:25:00', 'contanti'),
  (16, '2026-05-16 12:05:00', 'carta'),
  (17, '2026-05-17 09:45:00', 'contanti'),
  (18, '2026-05-18 10:15:00', 'carta'),
  (19, '2026-05-19 08:35:00', 'contanti'),
  (20, '2026-05-20 11:50:00', 'carta'),
  (21, '2026-05-21 09:20:00', 'contanti'),
  (22, '2026-05-22 08:10:00', 'carta'),
  (23, '2026-05-23 10:25:00', 'contanti'),
  (24, '2026-05-24 09:05:00', 'carta'),
  (25, '2026-05-25 11:15:00', 'contanti'),
  (26, '2026-05-26 08:50:00', 'carta'),
  (27, '2026-05-27 10:30:00', 'contanti'),
  (28, '2026-05-28 12:00:00', 'carta'),
  (29, '2026-05-29 09:40:00', 'contanti'),
  (30, '2026-05-30 08:35:00', 'carta');

-- Prodotti contenuti nelle vendite registrate
INSERT INTO Contiene VALUES
  ('P001', 1, 1, 1.50),
  ('P004', 1, 1, 4.90),
  ('P002', 2, 1, 1.50),
  ('P003', 3, 1, 2.50),
  ('P010', 3, 1, 5.00),
  ('P004', 4, 1, 4.90),
  ('P005', 5, 1, 5.90),
  ('P007', 5, 1, 2.00),
  ('P006', 6, 2, 3.50),
  ('P001', 7, 1, 1.50),
  ('P008', 7, 1, 12.00),
  ('P002', 8, 1, 1.50),
  ('P007', 8, 2, 2.00),
  ('P004', 9, 1, 4.90),
  ('P010', 10, 1, 5.00),
  ('P001', 10, 1, 1.50),
  ('P003', 11, 1, 2.50),
  ('P006', 12, 1, 3.50),
  ('P005', 12, 1, 5.90),
  ('P007', 13, 1, 2.00),
  ('P009', 14, 1, 10.00),
  ('P002', 14, 1, 1.50),
  ('P001', 15, 2, 1.50),
  ('P004', 16, 1, 4.90),
  ('P010', 16, 1, 5.00),
  ('P006', 17, 1, 3.50),
  ('P003', 18, 1, 2.50),
  ('P007', 18, 1, 2.00),
  ('P008', 19, 1, 12.00),
  ('P002', 20, 2, 1.50),
  ('P005', 20, 1, 5.90),
  ('P010', 21, 1, 5.00),
  ('P001', 22, 1, 1.50),
  ('P004', 22, 1, 4.90),
  ('P002', 23, 1, 1.50),
  ('P007', 23, 1, 2.00),
  ('P003', 24, 1, 2.50),
  ('P006', 25, 1, 3.50),
  ('P010', 25, 1, 5.00),
  ('P005', 26, 1, 5.90),
  ('P001', 27, 1, 1.50),
  ('P009', 27, 1, 10.00),
  ('P004', 28, 1, 4.90),
  ('P007', 28, 1, 2.00),
  ('P002', 29, 1, 1.50),
  ('P010', 30, 2, 5.00),
  ('P006', 30, 1, 3.50);

-- QUERY RICHIESTE DALLA TRACCIA
-- Inserire un nuovo prodotto
INSERT INTO Prodotto VALUES ('P012', 'Album panini', 'altro', 7.90, 20);

-- Modifica di un prodotto, ad esempio il prezzo
UPDATE Prodotto
SET Prezzo = 1.80
WHERE CodProdotto = 'P001';

-- Eliminare un prodotto non ancora venduto
DELETE FROM Prodotto
WHERE CodProdotto = 'P011';

-- Visualizzare l'elenco completo dei prodotti
SELECT CodProdotto, Nome, Tipo, Prezzo, Quantita
FROM Prodotto
ORDER BY Tipo, Nome;

-- Visualizzare i prodotti filtrando per tipo, ad esempio 'rivista'
SELECT CodProdotto, Nome, Tipo, Prezzo, Quantita
FROM Prodotto
WHERE Tipo = 'rivista'
ORDER BY Nome;

-- Trovare i prodotti con quantita minore di 5
SELECT CodProdotto, Nome, Tipo, Quantita
FROM Prodotto
WHERE Quantita < 5
ORDER BY Quantita;

-- Registrare una nuova vendita
INSERT INTO Vendita VALUES (31, '2026-05-31 08:30:00', 'contanti');

INSERT INTO Contiene VALUES
  ('P002', 31, 1, 1.50),
  ('P007', 31, 1, 2.00),
  ('P012', 31, 1, 7.90),
  ('P006', 31, 1, 3.50);
  
-- Aggiornamento quantità
UPDATE Prodotto
SET Quantita = Quantita - 1
WHERE CodProdotto = 'P002' AND Quantita >= 1;

UPDATE Prodotto
SET Quantita = Quantita - 1
WHERE CodProdotto = 'P007' AND Quantita >= 1;

UPDATE Prodotto
SET Quantita = Quantita - 1
WHERE CodProdotto = 'P012' AND Quantita >= 1;

UPDATE Prodotto
SET Quantita = Quantita - 1
WHERE CodProdotto = 'P006' AND Quantita >= 1;

-- Ricevuta della vendita
SELECT DataOra, Descrizione, Quantita, PrezzoUnitario, Importo
FROM (
    SELECT 1 AS Ordine,
           NULL AS DataOra,
           P.Nome AS Descrizione,
           C.QuantitaVenduta AS Quantita,
           C.PrezzoUnitario AS PrezzoUnitario,
           C.QuantitaVenduta * C.PrezzoUnitario AS Importo
    FROM Vendita V, Contiene C, Prodotto P
    WHERE V.IdVendita = C.IdVendita
      AND C.CodProdotto = P.CodProdotto
      AND V.IdVendita = 31

    UNION ALL

    SELECT 2 AS Ordine,
           V.DataOra AS DataOra,
           'TOTALE VENDITA' AS Descrizione,
           NULL AS Quantita,
           NULL AS PrezzoUnitario,
           SUM(C.QuantitaVenduta * C.PrezzoUnitario) AS Importo
    FROM Vendita V, Contiene C
    WHERE V.IdVendita = C.IdVendita
      AND V.IdVendita = 31
    GROUP BY V.IdVendita, V.DataOra
) AS Ricevuta
ORDER BY Ordine, Descrizione;

-- Incasso giornaliero
SELECT COUNT(DISTINCT V.IdVendita) AS NumeroVendite,
       SUM(C.QuantitaVenduta * C.PrezzoUnitario) AS IncassoGiornaliero
FROM Vendita V, Contiene C
WHERE V.IdVendita = C.IdVendita
  AND V.DataOra BETWEEN '2026-05-31 00:00:00' AND '2026-05-31 23:59:59';

-- Incasso settimanale
SELECT COUNT(DISTINCT V.IdVendita) AS NumeroVendite,
       SUM(C.QuantitaVenduta * C.PrezzoUnitario) AS IncassoSettimanale
FROM Vendita V, Contiene C
WHERE V.IdVendita = C.IdVendita
  AND V.DataOra BETWEEN '2026-05-01 00:00:00' AND '2026-05-07 23:59:59';

-- Incasso mensile
SELECT COUNT(DISTINCT V.IdVendita) AS NumeroVendite,
       SUM(C.QuantitaVenduta * C.PrezzoUnitario) AS IncassoMensile
FROM Vendita V, Contiene C
WHERE V.IdVendita = C.IdVendita
  AND V.DataOra BETWEEN '2026-05-01 00:00:00' AND '2026-05-31 23:59:59';

-- Prodotti più venduti
SELECT P.CodProdotto, P.Nome, P.Tipo,
       SUM(C.QuantitaVenduta) AS TotaleVenduto,
       SUM(C.QuantitaVenduta * C.PrezzoUnitario) AS FatturatoProdotto
FROM Prodotto P, Contiene C
WHERE P.CodProdotto = C.CodProdotto
GROUP BY P.CodProdotto, P.Nome, P.Tipo
ORDER BY TotaleVenduto DESC, FatturatoProdotto DESC;


-- QUERY AGGIUNTIVE
-- Incasso medio per metodo di pagamento
SELECT V.MetodoPagamento,
       COUNT(DISTINCT V.IdVendita) AS NumeroVendite,
       SUM(C.QuantitaVenduta * C.PrezzoUnitario) AS IncassoTotale,
       SUM(C.QuantitaVenduta * C.PrezzoUnitario) / COUNT(DISTINCT V.IdVendita) AS IncassoMedioVendita
FROM Vendita V, Contiene C
WHERE V.IdVendita = C.IdVendita
GROUP BY V.MetodoPagamento
ORDER BY IncassoTotale DESC;

-- Valore economico del magazzino per tipo 
SELECT Tipo,
       SUM(Quantita) AS PezziDisponibili,
       AVG(Prezzo) AS PrezzoMedio,
       SUM(Quantita * Prezzo) AS ValoreMagazzino
FROM Prodotto
GROUP BY Tipo
ORDER BY ValoreMagazzino DESC;
