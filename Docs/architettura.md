# Architettura prevista e punti di attenzione

Stato: **pilota implementato** l'11 novembre 2026: configurazione, sottomodulo, capitoli, catalogo TOML, generatore, cinque schede con risorse e `tests/test_struttura.py`. La struttura riprende quella osservata in `../appunti-pratica` l'11 novembre 2026: Sphinx 8.2.3, tema Shibuya 2026.1.9, RTD su Ubuntu 24.04 con Python 3.12, formati PDF ed ePub.

## Albero previsto

```
README.md                 identità, logo, indirizzo pubblico
.readthedocs.yaml         come Pratica: configurazione Sphinx, requirements, PDF/ePub
requirements.txt          sphinx, shibuya (versioni fissate come nei fratelli)
requirements-music.txt    dipendenze della pipeline musicale locale
build.sh                  sphinx-build -b html -W --keep-going src/docs out
build-lilypond.sh         richiama la build di tools/appunti-musica
data/brani/<slug>.toml    catalogo dati di ogni standard (TOML: letto con tomllib, nessuna dipendenza)
tools/appunti-musica/     sottomodulo git della libreria comune (ADR 0004): build, macro, soundfont, moduli Python;
                          soundfont predefinito AppuntiEPiano.sf2, piano elettrico originale (ADR 0006, dal 24 novembre 2026)
scripts/
  generate_standards.py   catalogo → sezioni generate delle schede e sorgenti .ly
tests/test_struttura.py   indice, marcatori, politica melodie, navigazione, sottomodulo (eseguibile senza pytest)
src/docs/
  conf.py                 lingua it, Shibuya, nav_links verso i quattro volumi, LuaLaTeX
  index.rst
  N-capitolo.rst          capitoli di metodo e di famiglia
  brani/<slug>.rst        schede monografiche
  _static/                logo.png e logo_256.png (comuni), logo-repertorio.png (homepage, da appunti-musica), custom.css (.yt-video, spartiti in modalità scura, menu laterale), menu-laterale.js (pulsante che chiude la barra a sinistra), link-youtube.js (link a YouTube in una nuova scheda, identico nei quattro volumi), music/
src/lilypond/
  (macro e soundfont provengono da tools/appunti-musica: -I e ricerca nella libreria)
  <slug>-<sezione>-<n>.ly sorgenti generati o manuali
```

## Flusso

1. `data/brani/<slug>.toml` alimenta `generate_standards.py`.
2. Il generatore scrive cinque sorgenti `.ly` per brano (`-griglia`, `-shell`, `-guide-tones`, `-base-studio`, `-base`) e aggiorna nelle schede RST le parti racchiuse fra i marcatori BEGIN/END. Il testo scritto a mano fuori dai marcatori non viene toccato.
   Il campo `feel` del catalogo sceglie il disegno ritmico delle basi (dal 13 novembre 2026): `ballad` dà basso in due e piatto in quarti; `bossa` e `crome dritte` (dal 15 novembre 2026, per Maiden Voyage) danno crome regolari, con basso su fondamentale e quinta e anticipo in levare; ogni altro valore dà walking e swing. Nel walking, quando lo stesso accordo dura quattro o più battute di seguito (`LONG_RUN`, brani modali), il disegno del basso cambia a ogni battuta; le serie più brevi restano invariate, quindi i brani precedenti non cambiano. Gli accordi sospesi si scrivono come accordo minore settima con il basso una quinta sotto (`Am7/D` = D9sus4): lo shell usa l'accordo scritto, il basso della base la nota dopo la barra. Il soundfont `PracticeRhythm.sf2` offre solo cassa, rullante, charleston chiuso e ride: il pattern di bossa usa charleston e cassa.
   Il campo facoltativo `metro` (dal 24 novembre 2026, per Footprints) vale `"4/4"` se assente oppure `"3/4"`. In 3/4 ogni battuta ha tre movimenti; una battuta con due accordi si divide in due movimenti più uno. Griglia, shell, guide tones e basi usano `\time 3/4`, il conteggio iniziale ha tre colpi, il walking tre note per battuta (fondamentale, quinta, approccio; sulle serie lunghe quattro disegni a rotazione) e la batteria un ride in tre con il charleston sul secondo movimento. La scheda mostra il metro accanto al feel. I sorgenti dei brani in 4/4 non cambiano. Altri metri vanno aggiunti a `METERS` e `SPLIT` nel generatore.
3. `build-lilypond.sh` produce SVG/PDF e MP3 in `src/docs/_static/music/`.
4. `build.sh` produce l'HTML in `out/`, mentre RTD costruisce HTML, PDF ed ePub.

Come in Pratica, RTD non esegue la pipeline musicale: le risorse vanno generate in locale e versionate. `.readthedocs.yaml` dichiara `submodules: exclude: all`.

## Convenzioni

- Nomi delle risorse: `<slug>-<sezione>-<n>`, per esempio `blue-monk-comp-1.svg` o `blue-monk-base-60.mp3`. Il nome base collega RST, `.ly` e risorse: rinominarlo richiede di aggiornare tutti i riferimenti.
- I file `.ly` generati non si modificano a mano (ADR 0001).
- Gli ascolti YouTube seguono l'ADR 0002: sempre un collegamento testuale, a cui si può aggiungere un iframe `.yt-video` solo in HTML.

## Punti di attenzione

1. **Pipeline comune.** Deciso con l'ADR 0004: libreria in un repository dedicato, usata come sottomodulo dai tre progetti. Un clone richiede `--recurse-submodules`. Il piano di migrazione è nell'analisi 002.
2. **Navigazione a tre.** Dall'11 novembre 2026 i `nav_links` dei tre `conf.py` sono uniformi: Teoria, Pratica, Repertorio, poi il canale YouTube. Ogni sito usa `index` per sé stesso. Una modifica all'elenco va riportata in tutti e tre.
3. **iframe nei PDF ed ePub.** Nelle uscite non HTML l'iframe non viene reso, quindi il collegamento testuale è obbligatorio.
4. **Collegamenti YouTube instabili.** I video possono essere rimossi. Va previsto un controllo periodico (`sphinx-build -b linkcheck`) che non blocchi la build HTML.
6. **Peso dell'audio.** Deciso l'11 novembre 2026: MP3 a **64 kbps mono, 44,1 kHz** (`--mp3-options "-m m -b 64"` in `build-lilypond.sh`, opzione della libreria). Le cinque schede pilota passano da 39 a 20 MB di MP3, circa 5 MB per brano con SVG, PDF e MIDI; la stima per 200 brani è circa 1 GB. Teoria e Pratica restano a 128 kbps stereo. Resta possibile togliere l'audio dei soli shell (circa il 25% in meno), non deciso.
5. **Politica melodie.** L’[ADR 0007](adr/0007-tema-a-orecchio.md) consente due ascolti MP3 del tema con accordi ricavati dal lead sheet fornito, senza pentagramma del tema. L’[ADR 0008](adr/0008-tablatura-del-tema.md) prevede una TAB a una voce sotto gli ascolti. Il divieto dell'ADR 0002 va reso verificabile da test automatici: nessun campo melodia nel catalogo, nessuna risorsa `*-melodia-*`. L'ADR 0005 ammette il solo campo `canto` (una nota per accordo, `-` pausa, `?` da trascrivere) per i voicing di chord melody, senza audio; lo spartito si genera appena il canto è completo, indipendentemente da `canto_verificato`. Dal 1° dicembre 2026, per decisione dell'utente, il campo facoltativo `chord_melody = false` toglie dalla scheda la sezione Chord melody per i temi che un voicing per accordo non rende, come le linee bebop veloci (Ornithology, Oleo, Now's the Time e Blues for Alice); il brano allora non può avere il campo `canto`, e lo scheletro della scheda e i test di struttura omettono la sezione. La correttezza degli studi originali richiede invece una revisione editoriale.
