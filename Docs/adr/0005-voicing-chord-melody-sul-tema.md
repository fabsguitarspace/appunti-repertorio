# ADR 0005 — Voicing di chord melody scelti sul tema

- Stato: Accettato; generatore e test attuati il 2026-11-15, note al canto da trascrivere; divieto delle prese stirate dal 2026-12-02; corde saltate solo sopra il basso, sesta e ottava sotto come ripiego dal 2026-12-03
- Data: 2026-11-15
- Decisore: utente responsabile dei progetti, nella conversazione di lavoro
- Ambito: appunti-repertorio
- Analisi collegata: [001 — Struttura e scheda brano](../analisi/001-struttura-e-scheda-brano.md), sezione 8b
- Supera in parte: [ADR 0002](0002-nessuna-melodia-ascolti-youtube.md), punto 1, limitatamente al chord melody

## Contesto ed evidenze

Dal 2026-11-15 ogni scheda ha una sezione «Chord melody». Spiega come arrangiare il tema imparato a orecchio, ma non contiene alcuna nota, perché l'ADR 0002 (punto 1) esclude il chord-melody in qualunque forma. Il vocabolario è solo nel capitolo generale di Pratica (`chord-melody-voicings`), staccato dagli accordi del brano.

Sono state valutate due varianti:

- un **dizionario a regola fissa**: per ogni accordo della griglia, tutte le forme con ogni possibile nota al canto, decise solo dalla sigla. Non dipende dalla melodia e rientra già nell'ADR 0002 (accompagnamenti e voicing sono ammessi);
- una **selezione**: per ogni cambio di accordo, il voicing che porta al canto la nota del tema.

La selezione rende visibile la sequenza delle note al canto sui cambi, cioè uno scheletro della melodia. L'ADR 0002 trattava questo caso come riproduzione parziale e ne rimandava la riammissione a un nuovo ADR che documentasse la verifica dei diritti.

**Valutazione dell'utente (2026-11-15):** la selezione non viola i diritti sulle opere. Questo ADR registra quella valutazione come base della decisione. Non è un parere legale. Nella stessa conversazione l'assistente ha indicato una posizione più prudente: lo scheletro sui cambi potrebbe essere considerato una riproduzione parziale riconoscibile. La decisione resta dell'utente.

## Opzioni considerate

| Opzione | Benefici | Costi e rischi |
|---|---|---|
| Stato attuale: solo il metodo, nessuna nota | Nessun rischio; già pubblicato | Lo studente non ha riferimenti concreti sul brano |
| Dizionario a regola fissa | Vocabolario sugli accordi del brano; nessuna dipendenza dalla melodia | Pagine lunghe (circa 50–60 forme per Misty); la scelta resta tutta allo studente |
| **Selezione di un voicing per cambio, con la nota del tema al canto** | Massima utilità didattica: un punto di partenza suonabile | Rende visibile lo scheletro della melodia; serve un dato nuovo nel catalogo, da verificare a orecchio |
| Arrangiamento completo (ritmo, note di passaggio, audio) | Pronto da suonare | Riproduzione della melodia; escluso anche da questo ADR |

## Decisione

1. Le schede possono pubblicare, nella sezione «Chord melody», **un voicing per ogni cambio di accordo** con la nota del tema al canto.
2. I voicing sono **statici**: sigla e forma, in notazione e TAB, senza ritmo, durate, note di passaggio o legature di frase. Ogni voicing occupa la stessa durata grafica.
3. **Non si pubblicano** l'audio della sequenza, le note del tema fra un cambio e l'altro, né lead sheet, pentagramma o TAB della melodia. Il resto dell'ADR 0002 resta in vigore: niente melodia in alcuna forma fuori da questa eccezione, ascolti tramite YouTube.
4. Il catalogo può avere un campo **`canto`**: una nota per ogni accordo della griglia, nell'ordine delle sigle. Restano vietate le chiavi `melodia`, `melody` e `tema_note`.
5. Ogni valore di `canto` va **verificato a orecchio** sulla versione di riferimento della scheda prima della pubblicazione. Un brano non ancora verificato non pubblica la selezione.
6. Il generatore sceglie, fra le forme drop 2 e drop 3 con quella nota in cima, quella che muove meno la mano rispetto alla precedente. Nessuna forma si sceglie a mano (ADR 0001).

## Conseguenze

- **Editoriali.** La sezione «Chord melody» passa dal solo metodo a metodo più voicing. Compito e verifica restano: ritmo e note di passaggio li aggiunge lo studente a orecchio. Il passo 2 del metodo rimanda allo spartito.
- **Tecniche.** Nuovo campo `canto` nel catalogo; nuova sorgente `<slug>-chord-melody.ly` (spartito e TAB, senza MIDI né MP3); nuovo blocco generato o estensione di `chordmelody`.
- **Test.** Il test «nessuna melodia» va adattato: `canto` deve avere esattamente un valore per accordo; nessun file `*-chord-melody.mp3` o `.midi`; restano vietati i file `*-melodia-*` e le chiavi della melodia.
- **Reversibilità.** Togliere il campo `canto` e rigenerare riporta le schede allo stato precedente, senza modifiche a mano.
- **Rischio residuo.** È quello indicato nel Contesto, accettato dall'utente. Se un titolare dei diritti contesta un brano, si toglie `canto` da quel brano e si rigenera.

## Verifica

- I test automatici del punto Test passano.
- La revisione editoriale conferma, brano per brano, che i valori di `canto` sono stati verificati a orecchio e che lo spartito non mostra ritmo né note di passaggio.

## Attuazione (2026-11-15)

- **Formato.** In ogni sezione del catalogo, `canto` è parallelo a `battute`: una stringa per battuta, con una nota per accordo separata da spazi. Le note sono ad altezza reale con ottava (`E4` = prima corda a vuoto, `G4` = prima corda al terzo tasto). `-` indica una pausa sull'attacco dell'accordo, `?` una nota ancora da trascrivere.
- **Quale nota.** La nota che suona sull'attacco dell'accordo, anche se tenuta o anticipata dalla battuta precedente. Se lì il tema tace, la prima nota attaccata mentre dura l'accordo; `-` solo se il tema tace per tutto l'accordo. L'ottava si sceglie per la chitarra: dove una nota è troppo grave per tre voci sotto, si sposta all'ottava superiore.
- **Verifica.** Ogni brano ha `canto_verificato`. Il generatore pubblica lo spartito `<slug>-chord-melody` solo con `canto_verificato = true` e nessun `?`; altrimenti la sezione resta il solo metodo e un eventuale spartito precedente viene cancellato.
- **Voicing.** Quattro voci sulle corde 4-3-2-1 o 5-4-3-2 (drop 2) e 6-4-3-2 o 5-3-2-1 (drop 3), tasti 1–15, estensione massima di quattro tasti, terza e settima sempre presenti. Una tensione al canto sostituisce la fondamentale (nona, ♭9, ♯9) o la quinta (11, ♯11, 13, ♭13); nei m7♭5 e dim7 sostituisce sempre la fondamentale. Fra le forme valide si sceglie la più vicina alla precedente. Dal 2026-11-18 senza settima al basso e con le famiglie di ripiego: vedi la sezione dedicata.
- **Test.** `test_chord_melody` verifica, con dati sintetici e nessuna melodia reale, corde, nota in cima, struttura drop, terza e settima, estensione e rifiuto dei formati errati. `test_nessuna_melodia` vieta MP3 e MIDI `*-chord-melody` e ora controlla davvero i file TOML (prima cercava file YAML, assenti).

## Regola confermata (2026-11-18)

Su richiesta dell'utente, nel chord melody degli standard si usano **solo voicing drop 2 e drop 3**. Si usano le varianti con un'estensione al canto (9, 11, 13) o un'alterazione (♭9, ♯9, ♯11, ♭13) solo quando la nota del tema non è un suono dell'accordo. La sostituzione è quella del punto Voicing dell'Attuazione. La regola vale sia per lo spartito generato sia per il metodo che la scheda propone allo studente. Per questo il testo generato non suggerisce più forme ridotte («due o tre voci») né, nei brani modali, gli accordi per quarte. Gli accordi per quarte restano ammessi nell'accompagnamento. La selezione del generatore rispettava già la regola: nessuno spartito è cambiato.

## Niente settima al basso e famiglie di ripiego (2026-11-18)

Su richiesta dell'utente, nella stessa giornata:

1. **Settima mai al basso.** Fra le forme drop 2 e drop 3 si scartano quelle con la settima minore o maggiore come voce più grave. La sesta degli accordi 6 e la settima diminuita dei dim7 restano ammesse al basso.
2. **Ripiego.** Se un accordo non ha alcun drop 2 o drop 3 valido senza settima al basso, il generatore prova le altre famiglie in quest'ordine e usa la prima che ha soluzioni (`CM_FALLBACK`):
   - **close position**: i suoni del drop (con la stessa sostituzione delle tensioni) entro un'ottava;
   - **rootless**: senza fondamentale, con terza, quinta, settima e le tensioni ammesse;
   - **per quarte**: intervalli di quarta giusta fra voci vicine, l'ultimo anche di terza maggiore;
   - **upper structure**, solo sugli accordi di dominante: la terza al basso e sopra una triade maggiore su II, ♭III, ♭V, ♭VI o VI;
   - **spread**: forma aperta con la terza al basso.
3. **Regole comuni a tutte le famiglie.** Quattro voci su quattro corde qualsiasi; tasti 1–15; estensione massima di quattro tasti; terza e settima presenti (anche la quinta in m7♭5 e dim7); settima mai al basso. Le tensioni ammesse sotto il canto sono in `CM_TENSIONS`: 9 e 13 su maj7 e 7, 9 su 6, 9 e 11 su m7, m6 e dim7, 11 e ♭13 su m7♭5. Una tensione al canto è sempre ammessa.
4. **Scelta.** Dentro la famiglia vince la forma più vicina alla precedente. A parità di comodità, sotto il canto la nona viene prima dell'undicesima e della tredicesima.

**Effetto sui dieci brani.** Prima della modifica 60 dei 288 voicing pubblicati avevano la settima al basso. Ne cambiano 72: gli altri 12 cambiano a cascata, per la scelta del voicing più vicino al precedente. Solo quattro accordi escono dai drop. In Blue Bossa, Fm7 con Fa5 al canto diventa uno spread La♭-Mi♭-Sol-Fa (corde 5-4-3-1, tasti 11-13-12-13). In Misty, Abmaj7 con Do4 al canto diventa, tre volte, un rootless Si♭-Mi♭-Sol-Do (corde 6-5-4-3, tasti 6-6-5-5). La scelta della forma spread per Fm7 è dell'utente.

## Niente prese stirate (2026-12-02)

L'utente ha segnalato quattro voicing scomodi in All the Things You Are: D7 (corde 5-3-2-1, tasti 12-11-13-10), E7 (14-13-15-15, ♯9 al canto), G♭7 (corde 4-3-2-1, tasti 8-9-7-11) ed E♭7 (13-12-14-11). L'assistente ha cercato le stesse prese negli altri chord melody e ha proposto alternative in uno spartito di confronto. Decisioni dell'utente, nella stessa giornata:

1. **Niente prese stirate** (`cm_stretch`): si scartano le forme che coprono cinque tasti (estensione di quattro) e quelle con quattro tasti diversi su un'estensione di tre. La regola vale per tutte le famiglie, ripiego compreso. Prima della modifica le prese stirate erano 38 su 517, in 11 brani.
2. **Niente drop 2-4.** Una prima versione li ammetteva fra le forme di prima scelta (commit del 2026-12-02): l'utente li ha giudicati peggiori delle prese stirate. Ora sono esclusi anche dal ripiego; resta in vigore la regola del 2026-11-18, «solo drop 2 e drop 3».
3. **Ripiego invariato.** Dove nessun drop 2 o drop 3 evita lo stiramento e la settima al basso, il generatore usa le famiglie di ripiego (close, rootless, quarte, upper structure, spread). L'utente ha scelto spread e rootless rispetto alla drop 3 stirata. Solo se nessuna famiglia ha soluzioni torna la drop 2/drop 3 stirata; oggi non succede.
4. **E7 in All the Things You Are**: il Sol al canto (♯9) resta all'altezza scritta nel lead sheet, Sol4 invece di Sol5; la presa è una drop 3 al settimo tasto.

**Effetto.** Nessuna presa stirata resta; rispetto al 2026-12-01 cambiano 48 voicing su 517, molti a cascata. Le forme sono 294 drop 3, 203 drop 2, 10 spread e 10 rootless. Nuovi ripieghi: spread con la terza al basso e la nona sotto la fondamentale al canto sui D7 con Re al canto (All the Things You Are, I Got Rhythm, In a Sentimental Mood: sette accordi, tasti 9-10-9-10) e su E♭7, A♭maj7 (All the Things You Are) e Fmaj7 (Take the "A" Train); rootless su Gm6 in Autumn Leaves (tasti 7-8-7-7). Lo spread di Fm7 in Blue Bossa, scelto dall'utente il 2026-11-18, non cambia.

## Corde saltate solo sopra il basso (2026-12-03)

Dopo la pubblicazione l'utente ha scartato anche gli spread scelti il giorno prima, per esempio E♭7 su corde 5-4-3-1 (tasti 10-11-10-11) e A♭maj7 su 6-5-4-2 (8-10-8-9): non vuole forme con una corda saltata fra le voci superiori. Decisioni dell'utente:

1. **Corde come nel drop 3** (`cm_layout`): le voci superiori stanno su corde contigue; si può saltare al massimo una corda, fra il basso e le altre voci. La regola vale anche per il ripiego. Le forme drop 2 e drop 3 la rispettano già.
2. **Accordo di sesta sui maj7 con la fondamentale al canto**, se nessuna forma è comoda: la sesta prende il posto della settima maggiore, che con la fondamentale sopra farebbe un intervallo di ♭9. La sigla resta maj7.
3. **Nota del tema un'ottava sotto**, se ancora nessuna forma è comoda, solo su quell'accordo. La drop 2/drop 3 stirata resta l'ultima scelta; oggi non succede.

**Effetto.** Cambiano 26 voicing su 517, alcuni a cascata. Le forme sono 297 drop 3, 200 drop 2, 10 rootless; 8 drop 3 hanno la nota del tema un'ottava sotto e 2 sono accordi di sesta. Un'ottava sotto: i sette D7 con Re al canto di All the Things You Are, I Got Rhythm e In a Sentimental Mood (tasti 5-4-5-3 su 6-4-3-2; in All the Things You Are il Re4 è l'altezza del lead sheet), E♭7 in All the Things You Are (6-5-6-4) e Fm7 in Blue Bossa (8-6-8-6 su 6-4-3-2), che sostituisce lo spread del 2026-11-18. Sesta: A♭maj7 in All the Things You Are (A♭6, 6-5-6-4 su 5-3-2-1) e Fmaj7 in Take the "A" Train (F6, 8-7-7-6 su 6-4-3-2). Il rootless di Dm7 in In a Sentimental Mood passa da corde 6-5-2-1 a 4-3-2-1 (15-14-13-15).

## Questioni aperte

1. **Trascrizione (2026-11-15).** L'assistente ha ricavato le note al canto di nove brani da lead sheet forniti dall'utente, letti fuori dal repository e non copiati. Tutti i brani restano con `canto_verificato = false` fino al confronto a orecchio con la versione di riferimento. Maiden Voyage manca dalla raccolta fornita: le sue note restano `?`.
2. **Differenze di armonia fra lead sheet e catalogo.** In Misty (ultime due battute delle sezioni A dopo la prima) e There Will Never Be Another You (sezione C) i lead sheet hanno un'armonia diversa da quella del catalogo; le note sono state assegnate agli accordi del catalogo. Da verificare a orecchio.
3. **So What.** Il tema è affidato al basso; come nota al canto si è presa la voce superiore della prima risposta degli accordi (Si su Dm7, Do su E♭m7), e `-` nelle battute del solo basso. Da confermare.
4. **Now's the Time (2026-11-18).** Note al canto ricavate dal lead sheet fornito dall'utente, letto fuori dal repository e non copiato, sulla griglia del tema: Fa su tutte le battute 1–8 (anche su E7 ed E♭7 e su D7, dove è la ♯9 del D7(♯9) del lead sheet), La su Gm7, Sol su C7 (prima nota dopo la pausa), Do su F7 nelle ultime due battute (la seconda è l'anacrusi della ripresa). Verificate a orecchio dall'utente il 2026-11-18 (`canto_verificato = true`), spartito pubblicato. Con queste note il generatore sceglie solo forme drop 3, senza ripiego.
5. **Oleo (2026-11-20).** Note al canto ricavate dal lead sheet fornito dall'utente, letto fuori dal repository e non copiato. Su ogni accordo la nota sull'attacco o, dopo una pausa, la prima attaccata: per esempio Si♭ su B♭6 e Do su Gm7 alla prima battuta, Sol su B♭7 alla quinta (dopo la pausa), Si♭ su G7 alla settima, ♯9 dell'accordo. Il lead sheet scrive Cm7–F7–B♭6 nell'ultima battuta della seconda e della terza A; il catalogo ha F7–B♭6, con Re♭ su F7 e Si♭ (anticipato) su B♭6. Bridge senza tema: `-` su tutte le otto battute. Con queste note il generatore sceglie 34 forme drop 3 e 14 drop 2, senza ripiego. Verificate a orecchio dall'utente il 2026-11-20 (`canto_verificato = true`), spartito pubblicato.
6. **The Girl from Ipanema (2026-11-21).** Note al canto ricavate dal lead sheet fornito dall'utente, letto fuori dal repository e non copiato, sugli accordi del catalogo (sigle semplificate: G7 per G13, G♭7 per G♭7(♭5) e G♭13(♯11), B7 per B9, D7 per D9(♯11), C7 per C7(♭9 ♯11)). Nelle battute con accordo ripetuto la nota è quella che suona sull'attacco, spesso legata dalla battuta precedente. Nella settima battuta delle prime due A la nota è Do4 e nel bridge Do♯4 su B7: il generatore trova comunque forme drop 3 senza spostarle all'ottava superiore. Pausa (`-`) nell'ultima battuta di ogni A. Con queste note il generatore sceglie 28 forme drop 3 e 9 drop 2, senza ripiego. Verificate a orecchio dall'utente il 2026-11-21 (`canto_verificato = true`), spartito pubblicato.
7. **In a Sentimental Mood (2026-11-21).** Note al canto ricavate dal lead sheet fornito dall'utente, letto fuori dal repository e non copiato, sugli accordi del catalogo. Le battute del lead sheet con tre o quattro accordi sono ridotte a due (Gm7–E7, Dm7–Bm7♭5, F6–A♭7, F6–A7, C7–A7) e la discesa cromatica Dm–Dm(maj7)–Dm7–Dm6 diventa Dm7–Dm7–Dm6: la nota è quella che suona sull'attacco dell'accordo ridotto, anche se legata. Nella battuta 4 della A la sigla tenuta è E7 e non A7, perché la nota al terzo movimento, Re, è la settima di E7 e sarebbe l'undicesima di A7. Il Sol5 lungo all'inizio di ogni A è al quindicesimo tasto: su Dm7 nessun drop 2/drop 3 evita la settima al basso e il generatore ripiega sulla famiglia rootless. Pause (`-`) su E7 nella terza battuta del bridge e su E♭m7 nella quarta. Con queste note il generatore sceglie 26 forme drop 2, 22 drop 3 e 6 rootless. Verificate a orecchio dall'utente il 2026-11-21 (`canto_verificato = true`), spartito pubblicato.
8. **Footprints (2026-11-24).** Note al canto ricavate dal lead sheet fornito dall'utente, letto fuori dal repository e non copiato. Il lead sheet scrive la forma in 6/4 (12 battute); il catalogo la scrive in 3/4 (24 battute) e ogni battuta da sei movimenti dà due note, una per metà. Sigle semplificate: Em7 per Emi, E♭7 per E♭9, accordi minori settima per gli altri. Nelle battute con accordo ripetuto la nota è quella che suona sull'attacco, anche se legata; `-` dove il tema tace (battute 5–8, 15–16 e 24). Re4 su Cm7 nelle battute 4 e 14: il generatore trova forme drop 3 senza spostarlo all'ottava superiore. Da verificare a orecchio la battuta 20: sul lead sheet D♭mi è scritto sopra la coppia di crome Sol–Sol♭ e il catalogo assegna Sol a Dm7 e Sol♭ a D♭m7. Con queste note il generatore sceglie 12 forme drop 3 e 6 drop 2, senza ripiego. `canto_verificato = true` perché lo spartito sia visibile, come per Satin Doll; la verifica a orecchio dell'utente è ancora da fare.
9. **Stella by Starlight (2026-12-07).** Note al canto ricavate dal lead sheet fornito dall'utente, letto fuori dal repository e non copiato. Il catalogo segue il lead sheet con le sigle semplificate (A7 per A+7 e A7(♭9), G7 per G+7(♯9), A♭7 per A♭13 e A♭9, D7 per D7(♭9)); E♭9sus–E♭7 alla dodicesima battuta diventa B♭m7–E♭7 ed E♭m(maj7) alla ventunesima A♭7, con Re al canto (♯11). Su ogni accordo la nota che suona sull'attacco, anche se legata: per esempio La4 su A7 alla seconda battuta e Fa4 su E♭7 alla dodicesima (nona). Eccezione come in Body and Soul: su A7 alla decima battuta, sul terzo movimento, suona ancora il Re (undicesima); si prende il Mi del quarto, dove il lead sheet mette A7(♭9). Il Si♭3 su E♭maj7 e A♭7 (battute 7–8) resta all'altezza del lead sheet: il generatore trova forme rootless con il canto sulla terza corda. Con queste note il generatore sceglie 22 forme drop 3, 11 drop 2 e 2 rootless. `canto_verificato = true` perché lo spartito sia visibile; la verifica a orecchio dell'utente è ancora da fare.
10. **Black Orpheus (2026-12-10).** Note al canto ricavate dal lead sheet fornito dall'utente, letto fuori dal repository e non copiato. Sigle semplificate: Am7 e Dm7 per A- e D-, E7 e A7 per E7(♭9) e A7(♭9), C♯dim7 per C♯°7; l'anacrusi e la coda sono omesse. Su ogni accordo la nota che suona sull'attacco, anche se legata, o la prima dopo una pausa (Do4 su Am7 alla ventisettesima battuta, dopo una pausa di semiminima). Eccezione come in Body and Soul e Stella by Starlight: su E7 nella seconda battuta delle A, sul terzo movimento, suona ancora il La (undicesima); si prende il Sol♯ del quarto. Nell'ultima battuta il La legato su E7 è seguito da una pausa: `-`. Re4, Do4 e Si3 (sezioni B e C) restano all'altezza del lead sheet. Con queste note il generatore sceglie 23 forme drop 3, 15 drop 2 e 3 rootless (E7 con Si3 al canto, Am7 e Am7/G con Do4; il rootless di Am7/G non ha il Sol al basso). `canto_verificato = false`: spartito non pubblicato finché l'utente non verifica le note a orecchio.
11. **Summertime (2026-12-12).** Note al canto ricavate dal lead sheet fornito dall'utente, letto fuori dal repository e non copiato (Re minore, 16 battute). Sigle semplificate: Dm7 e Gm7 per D- e G-, A7 e D7 per A7(♯9) e D7(♯9), Em7♭5 per Eø, Fmaj7 per FΔ. Su ogni accordo la nota che suona sull'attacco, anche se legata, o la prima dopo una pausa (Fa4 su Gm7 alla sesta battuta, Sol4 su Dm7 alla decima). D7 alla quarta battuta e C7 alla dodicesima cominciano sul terzo movimento; su A7 nell'ultima battuta c'è una pausa e si prende il La4 dell'anacrusi che riporta al tema. Alla dodicesima battuta il La3 del lead sheet è troppo grave per tre voci sotto Gm7 e C7 e sale a La4; il La3 su Dm7 alla quarta battuta e il Do4 su Fmaj7 restano all'altezza scritta. Con queste note il generatore sceglie 16 forme drop 3, 3 drop 2 e 1 rootless (Dm7 con La3 al canto). `canto_verificato = false`: spartito non pubblicato finché l'utente non verifica le note a orecchio.
12. **My Funny Valentine (2026-12-13).** Note al canto ricavate dal lead sheet fornito dall'utente, letto fuori dal repository e non copiato (Do minore, AABA di 36 battute, l'ultima A di 12). Sigle semplificate alle forme del catalogo: Cm7 per Cm, G7/B per Cm/B e Cm(maj7), Fm7/B♭ per B♭9sus, dominanti senza tensioni; l'elenco completo è nel campo `versione`. Su ogni accordo la nota che suona sull'attacco, anche se legata; su Gm7 alla 13 e su G♭7 alla 33 la nota del terzo movimento. Alla 24 Dm7♭5 cade su una pausa; la 36 è una battuta di turnaround senza tema, e le sue due sigle restano senza nota. Il Re4 su G7 alla 24 dà un voicing grave: da riesaminare con la verifica a orecchio. `canto_verificato = false`: lo spartito non è pubblicato.
13. **Giant Steps (2026-12-13).** Note al canto ricavate dal lead sheet fornito dall'utente, letto fuori dal repository e non copiato (Si maggiore, 16 battute, sigle già nelle forme del catalogo; coda omessa). Su ogni accordo la nota che suona sull'attacco, anche se legata dall'anticipo della battuta precedente. Sulle dominanti al terzo movimento la nota è spesso una tredicesima: Sol su B♭7 alle battute 2 e 14, Re♯ su F♯7 alle battute 6 e 12. Alla 16 il tema tace su F♯7: `-`. Il Re♯4 su F♯7 alla sesta battuta resta all'altezza del lead sheet. Con queste note il generatore sceglie 20 forme drop 3 (tre con la nota del tema un'ottava sotto: D7 alla prima battuta, Fm7 alla 14 ed E♭maj7 alla 15), 2 drop 2 e 3 rootless. `canto_verificato = false`: lo spartito non è pubblicato.
14. **Wave (2026-12-15).** Note al canto ricavate dal lead sheet in Do fornito dall'utente, letto fuori dal repository e non copiato (Re maggiore, AABA di 44 battute). Sigle ridotte alle forme del catalogo; dove il lead sheet ha due sigle su una nota tenuta (F♯13–F♯+7, E9sus–E9, B9–B7(♭9)) la griglia ha un solo accordo. Su ogni accordo la nota che suona sull'attacco, anche se legata, o la prima dopo una pausa (Fa♯5 su B7, Si4 su G7 alla dodicesima battuta della prima A). Il Re4 delle battute 11–12 resta all'altezza del lead sheet.
15. **Pubblicazione senza verifica (2026-12-16).** Su richiesta dell'utente `canto_verificato = true` per All the Things You Are, Black Orpheus, Body and Soul, Giant Steps, Just Friends, My Funny Valentine, Solar, Song for My Father, Stella by Starlight, Summertime e Wave, prima della verifica a orecchio, che resta da fare; ogni TOML lo annota accanto al campo. Cinque di questi spartiti, ritirati con la revisione del 7 dicembre 2026, tornano pubblicati. Il punto 5 della decisione resta la regola: quando la verifica a orecchio trova una nota sbagliata si corregge il catalogo e si rigenera.

16. **Lady Bird (2026-12-20).** Note al canto ricavate dal lead sheet in Do fornito dall'utente, letto fuori dal repository e non copiato (Do maggiore, 16 battute, accordi identici alla griglia del catalogo; coda omessa). Su ogni accordo la nota che suona sull'attacco, anche se legata, o la prima dopo una pausa (Sol4 su Cmaj7 alle battute 1 e 5, Si♭4 e Si4 dopo la pausa di croma alle battute 9 e 11). Il Mi4 su G7 alla 14 è legato dalla battuta precedente. Il Sol4 anticipato alla fine della 14 dura su tutto il turnaround: è la nota al canto di Cmaj7, E♭maj7, A♭maj7 e D♭maj7 (su quest'ultimo ♯11). Con queste note il generatore sceglie forme drop 2 e drop 3 senza ripiego. Su richiesta dell'utente `canto_verificato = true` e spartito pubblicato prima della verifica a orecchio, che resta da fare.
17. **Days of Wine and Roses (2026-12-22).** Note al canto dal lead sheet in Fa fornito dall'utente, lette sui 37 cambi della griglia di studio, incluse le legature. Anacrusi e coda escluse. A battuta 28 il Mi resta al canto su B♭m6 anziché E7(♯9). Come per Lady Bird, pubblicazione su richiesta dell'utente con `canto_verificato = true` prima del confronto a orecchio, ancora da fare.

## Collegamenti

- Supera in parte l'[ADR 0002](0002-nessuna-melodia-ascolti-youtube.md), punto 1, solo per il chord melody.
- [ADR 0001](0001-lilypond-diretto-e-generazione-python.md): file `.ly` generati, mai modificati a mano.
