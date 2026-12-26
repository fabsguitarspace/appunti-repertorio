# ADR 0007 — Imparare il tema a orecchio con due ascolti

Decisione dell’utente del 26 dicembre 2026. Aggiorna il punto 1 dell’ADR 0002 limitatamente agli audio didattici ricavati dal materiale fornito.

Per ogni nuovo lead sheet fornito, preparare la melodia con gli accordi al piano elettrico, con la voce superiore in evidenza. Seguire il foglio per anacrusi, durate, pause, legature e finali. Confrontare la forma con quella delle basi e spiegare le eventuali differenze. Non ricostruire parti mancanti.

1. Preparare i due MP3 ai tempi del catalogo, senza conteggio aggiuntivo. Conservare fuori dal repository il foglio e i file di lavoro. Non pubblicare partitura del tema, tracce MIDI del tema o audio dei voicing statici dell’ADR 0005.
2. Inserire in `src/docs/_static/music` i file `<slug>-tema-studio.mp3` e `<slug>-tema.mp3`. Impostare `tema_audio = true` nel TOML del brano e rigenerare le schede. Se si cambiano i tempi, aggiornare anche gli MP3.
3. Nella sezione «Imparare la melodia a orecchio» aggiungere un esercizio riferito alla frase del brano. Il generatore inserisce le due velocità e il percorso di ascolto, canto, ricerca sulla chitarra e prova sulla base senza tema.
4. Controllare durata, attacchi e bilanciamento, eseguire audit, test e build. Per il catalogo esistente aggiungere gli ascolti via via che l’utente fornisce i materiali. Le schede in attesa restano utilizzabili.
