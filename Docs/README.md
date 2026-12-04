# KB ARCHITECT — Appunti di Repertorio

Aggiornamento: 11 novembre 2026. Esiste lo **scheletro** del progetto: configurazione Sphinx e Read the Docs, la libreria `tools/appunti-musica` come sottomodulo, i capitoli 1–4 in bozza, i capitoli di famiglia, i piani di studio e gli indici con i soli marcatori del generatore, e i test di struttura. Dal 2026-11-11 esistono anche il catalogo `data/brani/*.toml`, il generatore `scripts/generate_standards.py` e le **cinque schede pilota** (Blue Monk, I Got Rhythm, All of Me, Misty, There Will Never Be Another You), con griglie, shell, guide tones e basi audio. Il catalogo comprende anche **Autumn Leaves** (aggiunto l'11 novembre 2026, primo brano in tonalità minore). Il 13 novembre 2026 si sono aggiunti **Blue Bossa** (primo brano della famiglia latin e bossa, feel `bossa`) e **So What** (primo brano modale): otto brani in tutto, con almeno una scheda in ogni famiglia. Il 15 novembre 2026 si sono aggiunti **Mr. P.C.** (primo blues minore, in Do minore) e **Maiden Voyage** (secondo brano modale, su accordi sospesi, feel `crome dritte`): dieci brani. Il 18 novembre 2026 si è aggiunto **Now's the Time** (primo blues bebop, in Fa, con la discesa E7–E♭7–D7): undici brani. Le sue note al canto sono ricavate dal lead sheet fornito dall'utente e sono state verificate a orecchio lo stesso giorno: lo spartito del chord melody è pubblicato. Il 20 novembre 2026 si è aggiunto **Oleo** (primo contrafact sui rhythm changes, in Si♭, a 80 e 200 BPM): dodici brani. Le sue note al canto vengono dal lead sheet fornito dall'utente e sono state verificate a orecchio lo stesso giorno: lo spartito del chord melody è pubblicato. Il 21 novembre 2026 si è aggiunto **The Girl from Ipanema** (prima bossa in maggiore, in Fa, AABA di 40 battute, feel `bossa`, a 70 e 140 BPM): tredici brani. Le sue note al canto vengono dal lead sheet fornito dall'utente e sono state verificate a orecchio lo stesso giorno: lo spartito del chord melody è pubblicato. Il 21 novembre 2026 si è aggiunto anche **In a Sentimental Mood** (seconda ballad, fra Re minore e Fa, bridge in Re♭, AABA di 32 battute, a 50 e 60 BPM): quattordici brani. Le sue note al canto vengono dal lead sheet fornito dall'utente e sono state verificate a orecchio lo stesso giorno: lo spartito del chord melody è pubblicato. Il 22 novembre 2026 si è aggiunto **Satin Doll** (terzo swing medium, in Do, AABA di 32 battute con catene di II–V e turnaround cromatico, a 60 e 120 BPM): quindici brani. Le sue note al canto vengono dal lead sheet fornito dall'utente; il TOML le marca come verificate perché lo spartito sia visibile, ma vanno controllate a orecchio prima della pubblicazione. Testi in bozza da rivedere. Il 24 novembre 2026 si è aggiunto **Footprints** (primo brano in 3/4, blues minore di 24 battute in Do, feel `jazz waltz`, famiglia modale e moderno, a 80 e 160 BPM): sedici brani. Per questo il catalogo ha il nuovo campo facoltativo `metro` (vedi [architettura](architettura.md)). Le note al canto vengono dal lead sheet fornito dall'utente, scritto in 6/4; come per Satin Doll il TOML le marca come verificate perché lo spartito sia visibile, ma vanno controllate a orecchio prima della pubblicazione. Il 26 novembre 2026 si è aggiunto **Blues for Alice** (primo blues di livello 3, «Bird blues» in Fa con la catena di II–V, a 80 e 160 BPM): diciassette brani. Griglia e note al canto vengono dal lead sheet fornito dall'utente; il TOML le marca come verificate perché lo spartito del chord melody sia visibile, ma vanno controllate a orecchio prima della pubblicazione. Ascolti e collegamenti YouTube scelti dall'utente. Testi in bozza da rivedere. Il 1° dicembre 2026 si è aggiunto **Ornithology** (primo contrafact su una canzone di Broadway, *How High the Moon*, ABAC di 32 battute in Sol con modulazioni a Fa e Mi♭, a 80 e 200 BPM): diciannove brani. Brano scelto dall'assistente su richiesta dell'utente; griglia ricostruita senza lead sheet, da confrontare con la registrazione; otto ascolti, sette con il collegamento YouTube scelto dall'utente (due con la chitarra); quello di Ella Fitzgerald, *How High the Moon*, è senza collegamento. Lo stesso giorno l'utente ha stabilito che per temi come questo la sezione Chord melody non ha senso: il catalogo ha il campo facoltativo `chord_melody = false` (vedi [architettura](architettura.md)). Su richiesta dell'utente lo stesso giorno il campo vale anche per Oleo, Now's the Time e Blues for Alice: sezione, spartiti e note al canto rimossi (le note restano nella storia git). I Got Rhythm e Mr. P.C. tengono il chord melody. Testi in bozza da rivedere. Il 2 dicembre 2026 si è aggiunto **All the Things You Are** (swing medium di livello 2 in La♭, AABA di 36 battute con cinque centri tonali, a 70 e 140 BPM): venti brani. Il 3 dicembre 2026 si è aggiunto **Solar** (swing medium di livello 2 in Do minore, forma di 12 battute che non è un blues, sugli accordi di How High the Moon; sigle e note al canto dal lead sheet fornito dall'utente il 3 dicembre, con lo spartito di chord melody): ventuno brani. Griglia e note al canto vengono dal lead sheet fornito dall'utente; nella seconda A la frase delle battute 13–16 è un'ottava sopra, perché con Do4 al canto Am7♭5 non ha voicing. Il TOML marca le note come verificate perché lo spartito del chord melody sia visibile, ma vanno controllate a orecchio. Dodici ascolti, undici con il collegamento YouTube scelto dall'utente (cinque con la chitarra); quello di Ella Fitzgerald è senza collegamento. Testi in bozza da rivedere. Il 4 dicembre 2026 si è aggiunto **Body and Soul** (prima ballad di livello 3, in Re♭, AABA di 32 battute con il bridge in Re e poi in Do, a 50 e 60 BPM): ventidue brani. Griglia e note al canto vengono dal lead sheet fornito dall'utente il 4 dicembre; le sigle sono ridotte ad al più due per battuta (vedi il campo `versione`). Il TOML marca le note come verificate perché lo spartito del chord melody sia visibile, ma vanno controllate a orecchio; nell'ultima battuta della prima metà del bridge il La3 al canto dà un voicing molto grave. Dieci ascolti con il collegamento YouTube scelto dall'utente (cinque con la chitarra). Misty rimanda al nuovo brano. Testi in bozza da rivedere.

I capitoli 1–4 e i testi delle schede pilota sono bozze scritte con assistenza e vanno rilette dall'autore. La prefazione riprende quella di Pratica.

Versione: **0.1** (`VERSIONE` in `src/docs/conf.py`). Per decisione dell'utente dell'11 novembre 2026 verrà incrementata ai prossimi rilasci; Teoria e Pratica sono passati alla 1.0. Dal 14 novembre 2026, su richiesta dell'utente, la versione completa è **MAJOR.MINOR.PATCH**: MAJOR.MINOR si scrive a mano nella riga `VERSIONE = "X.Y"` di `src/docs/conf.py`; la patch conta i commit successivi all'ultimo cambio di quella riga, quindi avanza a ogni push su main e riparte da 0 quando si cambia MAJOR.MINOR. La data di aggiornamento è quella dell'ultimo commit. Entrambe compaiono in fondo alla homepage e nel frontespizio del PDF ed ePub; il calcolo è in `src/docs/versione_git.py`, copia identica nei tre volumi, e `.readthedocs.yaml` completa la storia git prima della build.

## Modalità di lavoro

Prima di proporre interventi, leggere questa pagina e [architettura](architettura.md). In modalità ARCHITECT si producono analisi, alternative e ADR dentro `Docs`, senza modificare i sorgenti. Una proposta non equivale a una decisione approvata. Usare il [modello di analisi](analisi/TEMPLATE.md) e il [modello ADR](adr/TEMPLATE.md).

## Identità e perimetro

- Titolo: **Appunti di Repertorio per Chitarra Jazz**. Cartella e repository: `appunti-repertorio`.
- Repository: https://github.com/fabsguitarspace/appunti-repertorio
- Read the Docs: https://appunti-di-repertorio-per-chitarra-jazz.readthedocs.io/it/latest/ (progetto creato l'11 novembre 2026).
- Argomento: gli standard jazz studiati sulla chitarra, con una scheda monografica per ogni brano. Ogni scheda tratta forma, armonia, accompagnamento, linee per improvvisare e una base audio.

Progetti fratelli:

- `../appunti-teoria` spiega strutture e relazioni.
- `../appunti-pratica` le applica alla tastiera.
- Repertorio porta entrambi dentro i brani e rimanda ai due progetti invece di ripeterne le spiegazioni.

Layout, stile didattico e pipeline musicale riprendono quelli di Pratica.

## Mappa dei capitoli

- `src/docs/1-introduzione.rst`: prefazione, organizzazione, modello di scheda, assenza delle melodie, convenzioni.
- `src/docs/2-imparare-uno-standard.rst`: metodo in sette passi.
- `src/docs/3-leggere-una-griglia.rst`: battute, sezioni, sigle, varianti, intro e finali.
- `src/docs/4-le-forme.rst`: blues, blues minore, AABA, rhythm changes, ABAC, altre forme, forme modali.
- `src/docs/5-blues.rst` … `10-modale-moderno.rst`: famiglie; schede fra `.. BEGIN brani` ed `.. END brani`.
- `src/docs/11-piani-di-studio.rst`, `12-indici.rst`: contenuto generato fra marcatori.
- `src/docs/brani/`: schede monografiche; le parti fra marcatori sono generate dal catalogo, il resto è scritto a mano.

## Decisioni registrate

- [ADR 0001 — LilyPond diretto e generazione Python](adr/0001-lilypond-diretto-e-generazione-python.md): copia dell'ADR comune, Accettato il 2026-11-08. L'estensione a questo progetto è stata accettata il 2026-11-11 con l'ADR 0004.
- [ADR 0002 — Nessuna melodia degli standard; ascolti tramite YouTube](adr/0002-nessuna-melodia-ascolti-youtube.md): Accettato, 2026-11-11; modificato lo stesso giorno: ammessi anche caricamenti YouTube di terzi; superato in parte dallo 0005 il 2026-11-15.
- [ADR 0003 — Struttura per famiglie e schede monografiche](adr/0003-struttura-famiglie-schede-monografiche.md): Accettato, 2026-11-11.
- [ADR 0004 — Libreria musicale comune ai tre progetti](adr/0004-libreria-musicale-comune.md): Accettato, 2026-11-11. Copia comune ai tre repository.
- [ADR 0005 — Voicing di chord melody scelti sul tema](adr/0005-voicing-chord-melody-sul-tema.md): Accettato, 2026-11-15; supera in parte lo 0002. Generatore e test attuati; note al canto da trascrivere. Il 2026-11-18 l’utente ha confermato la regola: solo drop 2 e drop 3, con estensioni o alterazioni al canto se necessario. Lo stesso giorno: settima mai al basso e, dove nessun drop lo permette, ripiego su close, rootless, quarte, upper structure e spread. Il 2026-12-02 l'utente ha vietato le prese stirate (cinque tasti, o quattro tasti diversi su quattro) e, dopo averli provati, anche i drop 2-4: dove nessun drop 2 o drop 3 è comodo restano spread e rootless. Cambiano 48 voicing su 517. Il 2026-12-03 ha escluso le corde saltate fra le voci superiori (si salta solo sopra il basso, come nel drop 3): dove nessuna forma è comoda, accordo di sesta sui maj7 con la fondamentale al canto, poi la nota del tema un'ottava sotto. Cambiano 26 voicing.
- [ADR 0006 — Piano elettrico al posto della chitarra negli esempi audio](adr/0006-piano-elettrico-negli-esempi-audio.md): Accettato, 2026-11-24. Copia comune ai tre volumi: soundfont predefinito `AppuntiEPiano.sf2` (piano elettrico originale in FM, variante morbida) generato dalla libreria appunti-musica; tutti gli MP3 ricompilati.

## Analisi disponibili

- [001 — Struttura del progetto e modello della scheda brano](analisi/001-struttura-e-scheda-brano.md): proposta di indice, modello di scheda, catalogo dati e pilota. I punti aperti sono elencati nel documento.
- [002 — Libreria musicale comune ai tre progetti](analisi/002-libreria-musicale-comune.md): inventario delle differenze fra Pratica e Teoria, collocazione e piano di migrazione.
- [003 — Una vera sezione per studiare il tema in ogni scheda](analisi/003-sezione-tema-melodia.md): stato attuale, alternative, modello proposto, campi qualitativi del catalogo, test e piano di attuazione. Proposta, non decisione.

## Gestione delle decisioni

Le nuove decisioni vanno in `adr/NNNN-titolo.md`, con numero progressivo e stato iniziale Proposto.

- Stati possibili: Proposto, Accettato, Respinto, Superato.
- Registrare decisore e data solo quando sono noti.
- Un ADR superato resta consultabile e rimanda al successore.

Le decisioni comuni con i progetti fratelli (pipeline, navigazione) vanno riportate in ciascun repository.

## Manutenzione

Quando esisteranno i sorgenti, saranno loro a prevalere sulla KB. `Docs` è distinta da `src/docs` e non entra nella build Sphinx.

**Note di rilascio** (dal 19 novembre 2026, su richiesta dell'utente): `src/docs/note-di-rilascio.rst`, ultima voce dell'indice e collegata dal piè di pagina della homepage. A ogni modifica dei contenuti pubblicata (ogni push su main fa avanzare la PATCH) aggiungere una voce, scritta per il lettore, nella sezione «Prossimo aggiornamento»; alla pubblicazione la sezione diventa una sottosezione datata («19 novembre 2026») sotto la versione MAJOR.MINOR corrente. Quando cambia `VERSIONE` in `src/docs/conf.py` aprire una nuova sezione «X.Y (dal …)» in cima. `tests/test_note_di_rilascio.py` (copia identica nei tre volumi) controlla pagina, indice, sezione della versione attuale e ordine delle date.
