"""Struttura del progetto e politica sulle melodie (ADR 0002, 0003, 0004).

Esecuzione: python3 tests/test_struttura.py   (anche pytest raccoglie i test_*)
"""
import re
from pathlib import Path
from tempfile import TemporaryDirectory
from unittest.mock import patch

ROOT = Path(__file__).resolve().parents[1]
DOCS = ROOT / 'src/docs'
FAMILIES = ['5-blues', '6-swing-medium', '7-ballad', '8-latin-bossa',
            '9-bebop-contrafact', '10-modale-moderno']
GENERATED = {name: 'brani' for name in FAMILIES} | {'11-piani-di-studio': 'piani', '12-indici': 'indici'}


def toctree_entries():
    text = (DOCS / 'index.rst').read_text()
    block = text.split('.. toctree::', 1)[1]
    return [line.strip() for line in block.splitlines()
            if line.startswith('  ') and line.strip() and not line.strip().startswith(':')]


def test_indice():
    entries = toctree_entries()
    assert entries == ['1-introduzione', '2-imparare-uno-standard', '3-leggere-una-griglia',
                       '4-le-forme', *FAMILIES, '11-piani-di-studio', '12-indici', 'note-di-rilascio'], entries
    for entry in entries:
        assert (DOCS / (entry + '.rst')).is_file(), entry


def test_marcatori_generati():
    # Il generatore riscrive solo ciò che sta fra BEGIN ed END: una coppia per file.
    for name, tag in GENERATED.items():
        text = (DOCS / (name + '.rst')).read_text()
        begin = re.findall(r'^\.\. BEGIN ' + tag + r':', text, re.MULTILINE)
        end = re.findall(r'^\.\. END ' + tag + r'$', text, re.MULTILINE)
        assert len(begin) == 1 and len(end) == 1, name
        assert text.index('.. BEGIN ' + tag) < text.index('.. END ' + tag), name


def test_tema_audio():
    g = generator()
    music = DOCS / '_static/music'
    expected = set()
    for tune in g.load_catalogue():
        slug = tune['slug']
        card = (DOCS / 'brani' / f'{slug}.rst').read_text()
        enabled = tune.get('tema_audio', False)
        assert ('.. BEGIN tema:' in card) == enabled, slug
        if enabled:
            section = card.split('Imparare la melodia a orecchio\n', 1)[1].split('Mappa della forma\n', 1)[0]
            assert g.block_tema(tune) in section, slug
            for suffix in ('-studio', ''):
                name = f'{slug}-tema{suffix}.mp3'
                assert (music / name).stat().st_size > 0 and section.count(f'src="../_static/music/{name}"') == 1, name
                bpm = tune['bpm_studio' if suffix else 'bpm_uso']
                tag = f"count-in={g.meter(tune)}@{bpm};pickup={tune.get('tema_levare', 0)}"
                with (music / name).open('rb') as stream:
                    assert tag.encode() in stream.read(4096), f'{name}: rigenerare il conteggio'
                expected.add(name)
    assert {p.name for p in music.glob('*-tema*.*')} == expected
    assert not list((ROOT / 'src/lilypond').glob('*-tema*.ly'))


def test_nessuna_melodia():
    # ADR 0007 e 0008: gli ascolti e la TAB HTML non generano spartiti del tema.
    for folder in [ROOT / 'src/lilypond', DOCS / '_static/music']:
        offending = [p.name for p in folder.rglob('*') if 'melodia' in p.name.lower()]
        assert not offending, offending
    # ADR 0005: i voicing di chord melody non hanno audio né MIDI.
    for folder in [ROOT / 'src/lilypond', DOCS / '_static/music']:
        audio = [p.name for p in folder.glob('*-chord-melody.*') if p.suffix in ('.mp3', '.midi', '.mid')]
        assert not audio, audio
    # Chord melody in \cadenzaOn: a ogni stanghetta le alterazioni ripartono dall'armatura (2026-12-02).
    for path in (ROOT / 'src/lilypond').glob('*-chord-melody.ly'):
        text = path.read_text()
        assert text.count('\\bar "|"') == text.count('\\bar "|" \\nuovaBattuta') > 0, path.name
    for path in (ROOT / 'data/brani').glob('*.toml'):
        keys = re.findall(r'^\s*-?\s*(melodia|melody|tema_note)\s*[:=]', path.read_text(),
                          re.MULTILINE | re.IGNORECASE)
        assert not keys, (path.name, keys)


def test_navigazione_e_libreria():
    conf = (DOCS / 'conf.py').read_text()
    for title in ['Appunti di Repertorio', 'Appunti di Teoria', 'Appunti di Pratica']:
        assert f'"title": "{title}"' in conf, title
    # ADR 0004: libreria come sottomodulo; Read the Docs non la scarica.
    assert 'path = tools/appunti-musica' in (ROOT / '.gitmodules').read_text()
    assert 'exclude: all' in (ROOT / '.readthedocs.yaml').read_text()
    assert 'tools/appunti-musica/appunti_musica/build.py' in (ROOT / 'build-lilypond.sh').read_text()


SCHEDA = ['Perché studiarlo', 'Storia e contesto', 'Ascolti guidati', 'Imparare la melodia a orecchio',
          'Mappa della forma', 'Lettura armonica', 'Accompagnamento', 'Chord melody', 'Linee per improvvisare',
          'Base per suonare', 'Piano di studio', 'Brani collegati']
SUFFIXES = {'griglia': ('svg',), 'shell': ('svg', 'mp3'), 'guide-tones': ('svg', 'mp3'),
            'base-studio': ('mp3',), 'base': ('mp3',)}


def generator():
    import sys
    sys.path.insert(0, str(ROOT / 'scripts'))
    import generate_standards
    return generate_standards


def test_catalogo_e_schede():
    g = generator()
    tunes = g.load_catalogue()      # valida famiglie, battute e campi vietati
    assert tunes
    for t in tunes:
        card = (DOCS / 'brani' / (t['slug'] + '.rst')).read_text()
        headings = [h for h in re.findall(r'^(.+)\n-+$', card, re.MULTILINE)]
        expected = SCHEDA if g.has_chord_melody(t) else [h for h in SCHEDA if h != 'Chord melody']
        assert headings == expected, (t['slug'], headings)
        assert '*Da scrivere.*' not in card, t['slug']
        for stem, exts in SUFFIXES.items():
            for ext in exts:
                path = DOCS / '_static/music' / f"{t['slug']}-{stem}.{ext}"
                assert path.is_file() and path.stat().st_size, path
        cm = DOCS / '_static/music' / f"{t['slug']}-chord-melody.svg"
        if g.chord_melody_published(t):                 # ADR 0005
            assert cm.is_file() and cm.stat().st_size, cm
            assert f"{t['slug']}-chord-melody.*" in card, t['slug']
        else:
            stale = list((DOCS / '_static/music').glob(f"{t['slug']}-chord-melody.*"))
            assert not stale, (t['slug'], [p.name for p in stale])
        family = (DOCS / (t['famiglia'] + '.rst')).read_text()
        assert f"brani/{t['slug']}" in family, (t['slug'], t['famiglia'])

def test_generatore_rimuove_chord_melody_non_pubblicato():
    g = generator()
    tune = next(t for t in g.load_catalogue() if t['slug'] == 'blues-for-alice')
    assert not g.chord_melody_published(tune)
    with TemporaryDirectory() as tmp:
        root = Path(tmp)
        lilypond = root / 'lilypond'
        music = root / 'music'
        lilypond.mkdir()
        music.mkdir()
        (lilypond / f"{tune['slug']}-chord-melody.ly").write_text('stale source')
        artifacts = [music / f"{tune['slug']}-chord-melody{suffix}"
                     for suffix in ('.pdf', '.svg', '.midi', '.mid', '.mp3')]
        for path in artifacts:
            path.write_bytes(b'stale output')
        with patch.object(g, 'LILYPOND', lilypond), patch.object(g, 'MUSIC', music):
            stems = g.write_sources(tune)
        assert len(stems) == 5 and f"{tune['slug']}-chord-melody" not in stems, stems
        assert not (lilypond / f"{tune['slug']}-chord-melody.ly").exists()
        assert not [path for path in artifacts if path.exists()]


def test_ascolti():
    # ADR 0002: collegamento testuale nella forma standard; un compito per ogni ascolto.
    g = generator()
    for t in g.load_catalogue():
        assert t.get('ascolti'), t['slug']
        for a in t['ascolti']:
            assert a['ruolo'] in g.ROLES and a['compito'].strip(), (t['slug'], a['artista'])
            if a.get('youtube'):
                assert re.fullmatch(r'https://www\.youtube\.com/watch\?v=[\w-]{11}', a['youtube']), a['youtube']
                card = (DOCS / 'brani' / (t['slug'] + '.rst')).read_text()
                assert a['youtube'] in card, (t['slug'], a['youtube'])


def test_ordine_alfabetico():
    g = generator()
    tunes = g.load_catalogue()
    for family in g.FAMILIES:
        text = (DOCS / (family + '.rst')).read_text()
        listed = re.findall(r'^   brani/(\S+)$', text, re.MULTILINE)
        expected = [t['slug'] for t in sorted((t for t in tunes if t['famiglia'] == family), key=g.sort_key)]
        assert listed == expected, (family, listed)


def test_voicing():
    g = generator()
    for t in g.load_catalogue():
        chords = [c for c, _ in g.flat_chords(g.bars_of(t))]
        for chord, voicing in zip(chords, g.voice_lead(chords)):
            strings = tuple(s for s, n, p in voicing)
            if chord.quality in g.FOUR_NOTE:
                assert len(strings) == 4, chord.symbol
            else:
                assert strings in ((6, 4, 3), (5, 4, 3)), (chord.symbol, strings)
            assert voicing[0][1] == chord.root, chord.symbol           # fondamentale al basso
            pcs = {n.pc for s, n, p in voicing}
            assert {chord.tone('3')[0].pc, chord.tone('7')[0].pc} <= pcs, chord.symbol
            assert all(p % 12 == n.pc for s, n, p in voicing), chord.symbol


def test_chord_melody():
    # ADR 0005: un voicing drop 2 o drop 3 per accordo, con la nota indicata al canto.
    # Dati sintetici (terze, settime e tensioni), nessuna melodia reale.
    g = generator()
    tune = {'slug': 'prova', 'titolo': 'Prova', 'feel': 'ballad', 'tonalita': 'Do maggiore', 'sezioni': [{'nome': 'A',
            'battute': ['Cmaj7', 'Dm7 G7', 'Em7b5 A7', 'Ebdim7', 'F6', 'Am7/D', 'Bb7', 'Cm6', 'Fm7', 'Abmaj7',
                        'Fmaj7'],
            'canto': ['B4', 'F4 A4', 'Bb4 C#5', 'A4', 'D5', 'G4', '-', 'Eb5', 'F5', 'C4', 'F4']}]}
    chords = [c for c, _ in g.flat_chords(g.bars_of(tune))]
    canto = g.canto_of(tune)
    kinds = []
    for chord, entry, chosen in zip(chords, canto, g.chord_melody_voicings(tune, chords, with_kind=True)):
        if entry is None:
            assert chosen is None
            continue
        voicing, kind = chosen
        kinds.append(kind)
        strings = tuple(s for s, n, p in voicing)
        assert list(strings) == sorted(strings, reverse=True), (chord.symbol, strings)
        assert g.cm_layout(strings), (chord.symbol, strings)       # corda saltata solo sopra il basso
        octave = kind.endswith(g.CM_OCTAVE)
        sixth = kind.endswith(g.CM_SIXTH)
        kind = kind.removesuffix(g.CM_OCTAVE).removesuffix(g.CM_SIXTH)
        top = entry[1] - (12 if octave else 0)
        assert voicing[-1][2] == top, chord.symbol                        # nota al canto in cima
        if octave or sixth:                      # solo se all'altezza scritta non c'è una forma comoda
            assert not g.cm_comfortable(chord, entry[0], entry[1]), (chord.symbol, kind)
        if sixth:
            assert chord.quality == 'maj7' and entry[0].pc == chord.root.pc, chord.symbol
            chord = g.Chord(chord.symbol, chord.root, '6', chord.bass)
        pitches = [p for s, n, p in voicing]
        assert pitches == sorted(pitches) and len({p % 12 for p in pitches}) == 4, chord.symbol
        if kind in ('drop 2', 'drop 3'):
            assert (strings, kind) in g.cm_string_sets() and g.is_drop(pitches, kind), chord.symbol
        else:                                    # ripiego solo se nessun drop evita la settima al basso
            assert kind in g.CM_FALLBACK and not g.cm_candidates(chord, entry[0], top), (chord.symbol, kind)
        pcs = {p % 12 for p in pitches}
        assert {chord.tone('3')[0].pc, chord.tone('7')[0].pc} <= pcs, chord.symbol
        assert all(p % 12 == n.pc for s, n, p in voicing), chord.symbol
        if (chord.tone('7')[0].pc - chord.root.pc) % 12 in (10, 11):
            assert pitches[0] % 12 != chord.tone('7')[0].pc, chord.symbol     # niente settima al basso
        frets = [p - g.OPEN[s] for s, n, p in voicing]
        assert min(frets) >= 1 and max(frets) - min(frets) <= 3, (chord.symbol, frets)
        assert not g.cm_stretch(frets), (chord.symbol, frets)          # niente prese stirate
        assert not g.is_drop(pitches, 'drop 2-4'), (chord.symbol, pitches)   # niente drop 2-4
    # Fm7 con Fa5: nessuna forma comoda, la nota scende di un'ottava. Abmaj7 con Do4: nessun drop
    # senza settima al basso, rootless. Fmaj7 con Fa4 al canto: accordo di sesta (2026-12-03).
    assert kinds[-3:] == ["drop 3, un'ottava sotto", 'rootless', 'drop 2, sesta'], kinds
    assert not g.cm_layout((5, 4, 3, 1)) and not g.cm_layout((5, 4, 2, 1)) and not g.cm_layout((6, 3, 2, 1))
    assert g.cm_layout((6, 4, 3, 2)) and g.cm_layout((4, 3, 2, 1))
    assert g.cm_stretch([12, 11, 13, 10]) and g.cm_stretch([8, 8, 4, 4]) and not g.cm_stretch([9, 10, 10, 10])
    for bad in (['B4', 'F4', 'A4', 'A4', 'D5', 'G4', '-', 'Eb5', 'F5', 'C4'],  # una nota per due accordi
                ['H4'] + ['C5'] * 9):                                         # nota non valida
        broken = {'slug': 'prova', 'sezioni': [dict(tune['sezioni'][0], canto=bad)]}
        try:
            g.canto_of(broken)
        except ValueError:
            continue
        raise AssertionError(bad)
    # La verifica a orecchio è indipendente dalla pubblicazione. "-" è una pausa.
    assert g.chord_melody_published(tune)
    for verified in (False, True):
        song = dict(tune, canto_verificato=verified)
        assert g.chord_melody_published(song)
        card = g.block_chordmelody(song, g.bars_of(song))
        assert ('da verificare a orecchio' in card) == (not verified)
        section = song['sezioni'][0]
        partial = dict(section, canto=['?'] + section['canto'][1:])
        assert not g.chord_melody_published(dict(song, sezioni=[partial]))
    assert not g.chord_melody_published(dict(tune, chord_melody=False))
    assert not g.chord_melody_published(dict(tune, sezioni=[{'battute': ['Cmaj7']}]))


def test_metro():
    # Campo metro: 3/4 dà battute di tre movimenti (due accordi: 2 + 1) in sigle, basso e batteria.
    g = generator()
    tune = {'slug': 'prova', 'metro': '3/4', 'feel': 'jazz waltz', 'sezioni': [{'nome': 'A',
            'battute': ['Cm7', 'Cm7', 'Cm7', 'Cm7', 'Dm7 G7']}]}
    bars = g.bars_of(tune)
    assert all(sum(b for _, b in bar['chords']) == 3 for bar in bars)
    assert [b for _, b in bars[-1]['chords']] == [2, 1]
    beats = {'4': 1, '2': 2, '2.': 3}
    bass = g.bassline(g.flat_chords(bars), tune['feel'], 3)
    assert sum(beats[d] for _, d in bass) == 3 * len(bars)
    assert '\\time 3/4' in g.chart_score(dict(tune, chiave='c minor'), bars)
    assert g.drum_bar('jazz waltz', 3).count('4') == 3
    assert g.meter({'slug': 'x'}) == 4
    try:
        g.meter({'slug': 'x', 'metro': '5/4'})
    except ValueError:
        return
    raise AssertionError('metro 5/4 accettato')


def test_durata_basso_sezioni_pedale():
    # L’indice di battuta non coincide con quello di accordo dopo i cambi interni.
    g = generator()
    for tune in g.load_catalogue():
        if not tune.get('sezioni_pedale'):
            continue
        bars = g.bars_of(tune)
        chords = [c for c, _ in g.flat_chords(bars)]
        source = g.base_source(tune, bars, g.voice_lead(chords), 1, tune['bpm_studio'], 'Studio')
        line = next(row for row in source.splitlines() if 'electric bass' in row)
        notes = line.split('absolute {', 1)[1].split('}', 1)[0].split()
        eighths = {'4.': 3, '8': 1, '2': 4, '4': 2}
        durations = [eighths[re.search(r'[0-9]+[.]?$', note)[0]] for note in notes]
        assert sum(durations) == 2 * len(bars) * g.meter(tune), tune['slug']


def test_generatore_stabile():
    # Rieseguire il generatore non deve cambiare sorgenti né schede.
    g = generator()
    paths = list((ROOT / 'src/lilypond').glob('*.ly')) + list(DOCS.rglob('*.rst'))
    before = {p: p.read_bytes() for p in paths}
    tunes = g.load_catalogue()
    for t in tunes:
        g.write_sources(t)
    g.write_docs(tunes)
    changed = [p.name for p in paths if p.read_bytes() != before[p]]
    assert not changed, changed


if __name__ == '__main__':
    for name, test in list(globals().items()):
        if name.startswith('test_'):
            test()
    print('PASS: indice, marcatori, audio e TAB del tema, navigazione e libreria, catalogo e schede, ascolti, '
          'ordine alfabetico, voicing, chord melody, metro, generatore stabile')
