# Contratto editoriale delle schede

## Scopo e perimetro

Questo contratto rende confrontabili le schede senza imporre che abbiano tutte la stessa lunghezza. La scheda è una guida per imparare uno standard a orecchio, riconoscerne la forma e l'armonia, accompagnarlo e improvvisare. La correttezza musicale e l'efficacia didattica richiedono comunque ascolto e revisione esperta.

La struttura segue l'ADR 0003 e `scripts/generate_standards.py`. Il campo `livello` nel catalogo indica la difficoltà musicale; non è un punteggio di completezza editoriale.

## Struttura RST

Le intestazioni e il loro ordine sono fissi. La sezione **Chord melody** è l'unica facoltativa: si omette quando il catalogo dichiara `chord_melody = false` e il motivo è documentato. Identità, ascolti, mappa della forma, accompagnamento, guide tones, basi e collegamenti contengono blocchi generati. Non modificarli a mano: cambiare il catalogo o il generatore e rigenerare. Il resto della prosa è editoriale e va scritto nella scheda.

| Sezione | Contenuto atteso |
|---|---|
| Identità | Autori e ruoli, anno, origine, forma, tonalità, feel, tempo di studio/uso, livello e versione armonica seguita. |
| Perché studiarlo | Obiettivo didattico legato a forma, armonia, ritmo o fraseggio specifici del brano. |
| Storia e contesto | Fatti pertinenti alla composizione, alle incisioni o alla diffusione, con almeno una fonte esterna citata nella sezione. Distinguere fatti documentati da ipotesi o attribuzioni controverse. |
| Ascolti guidati | Almeno due registrazioni con un compito concreto per ciascuna; comprendere una versione di riferimento e una per chitarra quando disponibile. Non contare gli URL come compiti. |
| Imparare la melodia a orecchio | Passaggi pratici di ascolto, canto e ricerca sullo strumento. Con il lead sheet fornito, includere i due MP3 di melodia e accordi, seguiti dalla sola TAB melodica in un riquadro chiuso (ADR 0007 e 0008). |
| Mappa della forma | Tutte le sezioni, battute e sigle coerenti con il catalogo e con la versione dichiarata. La validazione numerica è automatica; l'armonia va confrontata con le fonti e gli ascolti. |
| Lettura armonica | Funzioni, risoluzioni, centri tonali, collegamenti fra voci e varianti che caratterizzano questo standard. Separare le varianti e dichiarare quale versione guida la scheda. |
| Accompagnamento | Indicazioni eseguibili per shell, voci superiori e ritmo, con esempi riferiti a punti riconoscibili della forma. Gli asset generati non dimostrano che le diteggiature siano musicalmente efficaci. |
| Chord melody | Procedura per costruire un arrangiamento dal tema appreso a orecchio. Pubblicare subito lo spartito con il canto completo e segnalare la verifica a orecchio ancora da fare secondo ADR 0005; la scheda non pubblica melodia o audio/MIDI di chord melody. |
| Linee per improvvisare | Collegamenti specifici tra accordi, note guida, intervalli, ritmo e sviluppo di una cellula. Rendere esplicito il rapporto fra esempio e armonia del brano. |
| Base per suonare | Uso distinto della base lenta e di quella a tempo; indicazioni di forma, entrate e compiti d'ascolto. |
| Piano di studio | Sequenza progressiva di esercizi con un'azione osservabile e un modo per verificare se è riuscita. |
| Brani collegati | Almeno un collegamento pertinente, con il motivo musicale o didattico esplicitato; non creare collegamenti decorativi. |

## Eccezioni motivate

La completezza non si ottiene aggiungendo materiale che non serve al brano. Ogni deroga deve indicare il criterio e un motivo verificabile, e va collocata dove il dato resta vicino alla scheda:

- Per escludere **Chord melody**, impostare `chord_melody = false` e aggiungere `chord_melody_escluso_motivo = "..."` al TOML. Il motivo deve spiegare perché un voicing per cambio non serve o non rappresenta bene il tema, oppure perché la verifica musicale non è disponibile. L'esclusione evita di pubblicare un arrangiamento non validato; non implica che il tema sia meno importante.
- Per un rimando non pertinente a Teoria o Pratica, usare una voce `[[eccezioni_editoriali]]` con `criterio = "rimando-teoria"` o `"rimando-pratica"` e un `motivo` specifico.
- Per altre deroghe, registrare nella scheda o nel catalogo il requisito, il motivo, l'evidenza e, quando la deroga è temporanea, la condizione per riesaminarla.

Una deroga non sostituisce una fonte storica mancante né autorizza a lasciare un requisito assente senza spiegazione. L'audit riporta le eccezioni non motivate come lacune, senza assegnare qualità o penalità numeriche.

## Rubrica e priorità

La rubrica distingue controlli oggettivi da giudizi musicali. Per le verifiche automatiche si usano questi stati:

- **OK / presente**: l'evidenza richiesta è individuata; non equivale a certificare la qualità del testo o la correttezza musicale.
- **Lacuna**: un campo, un collegamento, una sezione, una motivazione o una risorsa prevista non è stato trovato.
- **Eccezione motivata**: il criterio non si applica e la deroga ha un motivo registrato.
- **Da verificare**: l'aspetto è qualitativo o musicale e richiede un revisore.

Le priorità ordinano il lavoro, non misurano il brano:

| Priorità | Significato | Esempi |
|---|---|---|
| P1 | Problema che rompe struttura, coerenza del catalogo, blocchi generati o risorse necessarie alla build. | Scheda assente, intestazioni fuori contratto, asset generato richiesto mancante. |
| P2 | Requisito editoriale osservabile mancante, da risolvere o motivare prima di dichiarare la scheda completa. | Sezione storica senza fonte, ascolto senza compito, rimando necessario assente, eccezione non motivata. |
| P3 | Miglioramento non obbligatorio, utile se aggiunge un valore concreto e specifico. | Ulteriori ascolti o varianti documentate. |

Le fasce di maturità concordate sono **Essenziale** (identità, ascolto, orecchio, forma, armonia e piano), **Operativa** (aggiunge accompagnamento, guide tones e basi verificati) e **Completa** (aggiunge chord melody verificato quando applicabile, studio di improvvisazione originale e rimandi puntuali). Sono descrizioni editoriali, non un voto. L'audit deterministico non assegna una fascia: riporta evidenze e lacune criterio per criterio.

## Limiti dell'automazione

`scripts/audit_repertorio.py` controlla copertura del catalogo, ordine delle intestazioni, prosa non vuota nelle sezioni manuali, marcatori e blocchi generati non vuoti, fonti citate nel contesto storico, numero/ruolo/compito degli ascolti, rimandi ai volumi, eccezioni, brani collegati e presenza degli asset. Questi controlli rilevano solo assenze e segnaposto espliciti, non valutano la prosa. I test verificano inoltre la coerenza fra dati, schede e build.

L'audit non può stabilire se una fonte supporti davvero l'affermazione, se l'analisi armonica sia corretta, se il fraseggio sia specifico, se un voicing sia comodo o se un esercizio funzioni. Questi aspetti non ricevono punteggi automatici e passano al revisore indipendente.

## Comandi

```sh
python3 scripts/audit_repertorio.py
python3 scripts/audit_repertorio.py --check
python3 tests/test_struttura.py
python3 -m unittest discover -s tests -p 'test_*.py'
./build.sh
```
