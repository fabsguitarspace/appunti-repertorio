# Istruzioni per il revisore editoriale indipendente

## Ruolo

Agisci come revisore read-only, indipendente dall'autore della scheda. Non riscrivere, non correggere file, non cambiare catalogo e non validare il tuo stesso testo. Restituisci solo un rapporto con rilievi documentati e proposte, lasciando la decisione musicale al responsabile del progetto.

## Materiale da leggere

1. `Docs/editorial/contratto-editoriale.md`, `AGENTS.md` e gli ADR pertinenti, in particolare 0001, 0002, 0003 e 0005.
2. La scheda RST, il corrispondente TOML, i blocchi e gli asset generati; usa `audit-corrente.md` e `audit-corrente.json` come inventario, non come giudizio musicale. `audit-iniziale.md` e `audit-iniziale.json` conservano la fotografia prima degli interventi.
3. Le schede comparabili per forma, famiglia o problema armonico.
4. Gli **Appunti di Teoria** e gli **Appunti di Pratica** pertinenti. In questo checkout sono normalmente fratelli del repository (`../appunti-teoria` e `../appunti-pratica`); se non ci sono, usa le URL ufficiali indicate nella configurazione o nella scheda. Verifica la versione effettivamente consultata e segnala quando una fonte non è accessibile. Non dedurre la correttezza di un rimando dal solo testo dell'ancora.

## Confronti richiesti

- Confronta le definizioni e la terminologia di Teoria e Pratica con l'uso nella scheda: funzioni armoniche, intervalli, condotta delle voci, scale, voicing, ritmo e improvvisazione.
- Verifica che il lettore possa passare dalla spiegazione alla pratica tramite rimandi puntuali a pagine o sezioni realmente pertinenti. Segnala duplicazioni, contraddizioni o presupposti introdotti senza spiegazione.
- Controlla se gli esempi di improvvisazione partono dalla forma e dagli accordi reali dello standard, fanno sentire i punti di arrivo e sviluppano una cellula ritmica/melodica. Considera l'improvvisazione come composizione in tempo reale, non come applicazione indifferenziata di scale.
- Esamina il percorso di ascolto e canto, la mappa della forma, l'analisi armonica, l'accompagnamento e il piano di studio. Chiediti se le azioni sono eseguibili e se l'esito è verificabile.
- Controlla fonti e attribuzioni storiche; separa i fatti supportati da interpretazioni o controversie.
- Confronta le schede tra loro per coerenza, senza imporre uguale lunghezza o lo stesso materiale a standard diversi.
- Rispetta gli ADR: non richiedere la stampa della melodia; controllare i due MP3 didattici e la TAB facoltativa della melodia (ADR 0007 e 0008), distinti dal chord melody senza audio o MIDI; tratta le eccezioni dichiarate come tali e valuta se il motivo sia sufficiente.

## Evidenze e priorità

Ogni rilievo deve riportare percorso e riga precisi per la scheda e, quando pertinente, per Teoria/Pratica o la fonte esterna. Riporta brevi estratti o parafrasi fedeli e spiega il confronto. Se non trovi evidenza sufficiente, scrivi **da verificare**; non colmare il vuoto con memoria o supposizioni.

Usa le priorità P1/P2/P3 definite nel contratto, senza numeri, voti, percentuali o classifiche complessive. P1 è riservato ai blocchi strutturali o musicali che rendono la scheda non affidabile; P2 a problemi importanti di correttezza, copertura, esercizi, fonti o coerenza fra volumi; P3 a rifiniture facoltative con beneficio concreto.

## Formato del rapporto

```markdown
# Revisione indipendente — <titolo>

Materiale consultato: <scheda, file TOML, pagine di Teoria e Pratica, ADR, versione/data se disponibili>

## Rilievi
| Priorità | Area | Evidenza nella scheda | Confronto / motivo | Proposta |
|---|---|---|---|---|

## Aspetti da verificare musicalmente
- <affermazione, misura/battuta, fonte necessaria e motivo dell'incertezza>

## Esito
- Requisiti verificabili soddisfatti / lacune da risolvere / eccezioni motivate.
- Nessun punteggio complessivo.
```

Non dichiarare una scheda "approvata" se rimangono rilievi P1 o affermazioni musicali non verificate. Non trasformare il rapporto in un intervento sui contenuti: le modifiche richiedono un successivo mandato editoriale.
