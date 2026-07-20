# Gestione Edicola - Progetto MySQL

Progetto accademico sviluppato per il corso di **Basi di Dati** nell'anno accademico 2025/2026.
L'obiettivo è progettare e implementare una base di dati relazionale per la gestione di un'edicola: catalogo dei prodotti, disponibilità di magazzino, registrazione delle vendite e analisi degli incassi.

## Obiettivi del progetto

Il progetto mostra l'intero processo di progettazione di una base di dati:

- analisi del problema e definizione dei vincoli;
- realizzazione del diagramma Entità-Relazione;
- trasformazione nel modello relazionale;
- verifica della normalizzazione fino alla terza forma normale (3NF);
- implementazione dello schema in MySQL;
- inserimento di dati di esempio;
- interrogazioni per la gestione operativa e la produzione di report.

## Modello dei dati

La base di dati è composta da tre relazioni principali:

- **Prodotto**: contiene codice, nome, tipologia, prezzo e quantità disponibile;
- **Vendita**: registra identificativo, data e ora e metodo di pagamento;
- **Contiene**: associa prodotti e vendite, memorizzando quantità venduta e prezzo unitario applicato.

La relazione `Contiene` risolve l'associazione molti-a-molti tra `Prodotto` e `Vendita`.
Il prezzo unitario è salvato nella riga di vendita per preservare lo storico anche in caso di successive variazioni del prezzo di catalogo.

![Diagramma ER](docs/Diagramma_ER.jpg)

## Funzionalità implementate

Gli script SQL includono:

- creazione dello schema e delle tabelle;
- vincoli di chiave primaria e chiave esterna;
- inserimento, modifica ed eliminazione dei prodotti;
- visualizzazione completa e filtrata dell'inventario;
- individuazione dei prodotti con scorte ridotte;
- registrazione di una nuova vendita;
- aggiornamento delle quantità disponibili;
- generazione della ricevuta con dettaglio e totale;
- calcolo degli incassi giornalieri, settimanali e mensili;
- classifica dei prodotti più venduti;
- analisi dell'incasso per metodo di pagamento;
- calcolo del valore economico del magazzino per categoria.

## Struttura della repository

```text
newsstand-database-mysql/
├── README.md
├── sql/
│   ├── edicola.sql
│   └── edicola_dump.sql
└── docs/
    ├── Relazione.pdf
    ├── Relazione.docx
    ├── Diagramma_ER.jpg
    └── Schema_Relazionale.jpg
```

## Requisiti

- MySQL 8.x;
- un client MySQL da terminale oppure MySQL Workbench.

Il progetto è stato realizzato e verificato con MySQL 8.4.

## Come eseguire il progetto

### Metodo 1 - Script completo

Lo script `edicola.sql` crea nuovamente lo schema, inserisce i dati di esempio ed esegue tutte le operazioni e le query previste dal progetto.

> **Attenzione:** lo script contiene `DROP SCHEMA IF EXISTS edicola` e quindi elimina un eventuale schema già esistente con lo stesso nome.

Da terminale:

```bash
mysql -u root -p < sql/edicola.sql
```

In MySQL Workbench è possibile aprire `sql/edicola.sql` ed eseguirlo integralmente.

### Metodo 2 - Ripristino del dump

Il dump rappresenta lo stato finale della base di dati dopo l'esecuzione delle operazioni dimostrative.

Creare prima il database:

```bash
mysql -u root -p -e "CREATE DATABASE IF NOT EXISTS edicola CHARACTER SET utf8mb4;"
```

Importare quindi il dump:

```bash
mysql -u root -p edicola < sql/edicola_dump.sql
```

## Documentazione

La relazione completa è disponibile nei formati:

- [`Relazione.pdf`](docs/Relazione.pdf), consigliato per la consultazione online;
- [`Relazione.docx`](docs/Relazione.docx), documento originale modificabile.

La documentazione descrive il problema, il modello ER, lo schema relazionale, la normalizzazione e le principali interrogazioni SQL.

## Possibili sviluppi futuri

Il progetto potrebbe essere esteso con:

- transazioni per rendere atomica la registrazione della vendita e l'aggiornamento del magazzino;
- identificativi delle vendite generati automaticamente;
- vincoli `CHECK` sulle quantità e sui prezzi;
- viste per i report più utilizzati;
- stored procedure per la registrazione delle vendite;
- gestione di fornitori, ordini e rifornimenti;
- interfaccia applicativa collegata al database.

## Contesto accademico

Progetto realizzato come elaborato per l'esame di Basi di Dati. I dati presenti sono esclusivamente dimostrativi.
