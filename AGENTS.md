# Regole di lavoro — Appunti di Repertorio

- Prima di intervenire, leggere il contratto in `Docs/editorial/contratto-editoriale.md`, gli ADR pertinenti in `Docs/adr/` e il generatore `scripts/generate_standards.py`.
- Il catalogo `data/brani/*.toml` è la fonte dei dati armonici e dei blocchi RST generati. Non modificare a mano il contenuto fra `BEGIN`/`END` e non editare gli output `.ly`.
- Non aggiungere o alterare melodie, note al canto, armonie, diteggiature o arrangiamenti senza una richiesta musicale esplicita e verifica secondo gli ADR. Non riempire una sezione con materiale generico solo per farla sembrare completa.
- Ogni eccezione a un requisito va motivata nel catalogo o nella scheda con il campo/forma documentati nel contratto; una sezione assente non è automaticamente un'eccezione.
- Non assegnare voti o punteggi qualitativi. L'audit automatico registra soltanto evidenze verificabili; le valutazioni musicali restano alla revisione indipendente.
- Eseguire `python3 scripts/audit_repertorio.py` dopo modifiche editoriali; includere gli aggiornamenti di `Docs/editorial/audit-iniziale.md` e `.json`. Usare `--check` per verificare la coerenza dei report.
- Verificare con `python3 tests/test_struttura.py`, `python3 -m unittest discover -s tests -p 'test_*.py'` e `./build.sh` quando le dipendenze sono disponibili.
- Il revisore AI segue `Docs/editorial/istruzioni-revisore-ai.md` e non modifica i sorgenti.
- Non eseguire push. Le modifiche locali e i worktree estranei a questo intervento vanno preservati.
