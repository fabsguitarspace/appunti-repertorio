# ADR 0008 — Tablatura del tema per il controllo a orecchio

Decisione dell’utente del 26 dicembre 2026. Integra gli ADR 0002 e 0007 per le schede con i due ascolti del tema ricavati da materiale fornito dall’utente.

Dopo i player mostrare sul sito un riquadro chiuso, con la sola tablatura della linea melodica in accordatura standard. Indicare sezioni, numeri di battuta, sigle, levare, note tenute e coda. Il ritmo si impara dagli ascolti. Il chord melody resta separato. Non aggiungere pentagramma del tema, PDF del lead sheet o MIDI al sito.

## Procedura

1. Usare il MIDI di lavoro senza conteggio, nella tonalità degli MP3. La prima traccia deve contenere il tema monofonico. Eseguire con mido installato `python3 scripts/prepare_tab.py SLUG FILE.mid`. Se la coda cambia la durata, aggiungere `--bars N` con il numero di battute effettive esclusa la levare. Confrontare le uscite delle due velocità.
2. Inserire il blocco `[tab_tema]` nel TOML. Ogni attacco è rappresentato da corda e tasto separati da due punti. Il simbolo `~` a inizio battuta prolunga la nota precedente e `-` indica una battuta di pausa. Verificare le posizioni suggerite e le note in corrispondenza delle legature.
3. Il generatore riusa le sigle della griglia. Per le differenze degli ascolti usare `[tab_tema.sigle]` con numeri di battuta da 1. Per un finale alternativo inserire `coda` in `[tab_tema]` con una sigla o gruppo di sigle per ogni battuta conclusiva. La coda occupa le ultime battute della TAB ed è numerata separatamente.
4. Rigenerare e controllare il riquadro sotto gli ascolti su schermo largo e stretto. Conservare il MIDI fuori dal repository.
