#!/usr/bin/env python3
"""Genera sorgenti LilyPond e parti RST delle schede dal catalogo data/brani/*.toml.

Uso:
    python3 scripts/generate_standards.py      # scrive .ly e aggiorna le parti generate
    ./build-lilypond.sh                        # compila SVG/PDF e MP3 tramite tools/appunti-musica

Per ogni brano produce:
    <slug>-griglia.ly      forma con sole sigle e barre (nessuna melodia, ADR 0002)
    <slug>-shell.ly        accompagnamento con shell sulle corde 6-4-3 e 5-4-3
    <slug>-guide-tones.ly  linea di terze e settime su tutta la forma
    <slug>-base-studio.ly  base a velocità di studio, un chorus
    <slug>-base.ly         base a velocità d'uso, due chorus

Le basi hanno basso, batteria e accompagnamento, senza melodia. Il campo ``feel`` sceglie
il disegno ritmico: ``ballad`` (due movimenti), ``bossa`` o ``crome dritte`` (crome regolari) o swing negli altri casi.
Il campo facoltativo ``chord_melody = false`` toglie dalla scheda la sezione Chord melody, per i temi
che un voicing per accordo non rende (linee bebop veloci): il brano allora non ha il campo ``canto``.
Il campo facoltativo ``metro`` (``"4/4"`` se assente, oppure ``"3/4"``) dà il numero di movimenti per battuta. I file .ly generati
non vanno modificati a mano. Nelle schede RST il generatore riscrive solo le parti
comprese fra i marcatori ``.. BEGIN nome:`` e ``.. END nome``; se una scheda non
esiste, ne crea lo scheletro con le sezioni del modello (analisi 001).
"""
from __future__ import annotations

from html import escape
import math
import itertools
import re
import sys
import tomllib
from dataclasses import dataclass
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / 'data/brani'
LILYPOND = ROOT / 'src/lilypond'
DOCS = ROOT / 'src/docs'
MUSIC = DOCS / '_static/music'

FAMILIES = {
    '5-blues': 'Blues', '6-swing-medium': 'Swing medium', '7-ballad': 'Ballad',
    '8-latin-bossa': 'Latin e bossa', '9-bebop-contrafact': 'Bebop e contrafact',
    '10-modale-moderno': 'Modale e moderno',
}
LEVELS = {1: 'Livello 1', 2: 'Livello 2', 3: 'Livello 3'}
OPEN = {6: 40, 5: 45, 4: 50, 3: 55, 2: 59, 1: 64}
LETTERS = 'CDEFGAB'
NATURAL = {'C': 0, 'D': 2, 'E': 4, 'F': 5, 'G': 7, 'A': 9, 'B': 11}
# qualità → (terza, settima o sesta, quinta) come (passi di lettera, semitoni)
QUALITIES = {
    '7#5': ((2, 4), (6, 10), (4, 8)),
    'maj7': ((2, 4), (6, 11), (4, 7)),
    '6': ((2, 4), (5, 9), (4, 7)),
    '7': ((2, 4), (6, 10), (4, 7)),
    'm7': ((2, 3), (6, 10), (4, 7)),
    'm6': ((2, 3), (5, 9), (4, 7)),
    'm7b5': ((2, 3), (6, 10), (4, 6)),
    'dim7': ((2, 3), (6, 9), (4, 6)),
}
FOUR_NOTE = {'m7b5', 'dim7', '7#5'}
# Feel con crome regolari: basso su fondamentale e quinta con anticipo, charleston e cassa.
STRAIGHT = {'bossa', 'crome dritte'}   # niente shell: servono la quinta diminuita e la terza
CHORD_RE = re.compile(r'^([A-G])([b#]?)(maj7|m7b5|dim7|m7|m6|6|7#5|7)(?:/([A-G])([b#]?))?$')
SECTION_ORDER = ['identita', 'perche', 'storia', 'ascolti', 'melodia', 'forma', 'armonia',
                 'accompagnamento', 'guide', 'base', 'piano', 'collegati']


# --------------------------------------------------------------------------- note e accordi

@dataclass(frozen=True)
class Note:
    letter: str
    acc: int = 0

    @property
    def pc(self):
        return (NATURAL[self.letter] + self.acc) % 12

    def up(self, steps, semitones):
        """Nota a `steps` lettere e `semitones` semitoni sopra, con ortografia corretta."""
        letter = LETTERS[(LETTERS.index(self.letter) + steps) % 7]
        acc = (self.pc + semitones - NATURAL[letter] + 6) % 12 - 6
        return Note(letter, acc)

    def text(self):
        return self.letter + {-2: '♭♭', -1: '♭', 0: '', 1: '♯', 2: '♯♯'}[self.acc]

    def markup(self):
        glyph = {-1: r' \raise #0.7 \fontsize #-3 \flat', 1: r' \raise #0.7 \fontsize #-3 \sharp'}
        return f'"{self.letter}"' + glyph.get(self.acc, '')

    def ly(self, midi):
        """Nome LilyPond (\\language "english") con ottava assoluta."""
        name = self.letter.lower() + ('f' * -self.acc if self.acc < 0 else 's' * self.acc)
        octave = (midi - self.acc) // 12 - 4
        return name + ("'" * octave if octave > 0 else ',' * -octave)

    def midi_near(self, target):
        base = self.pc + 12 * (target // 12)
        return min((base - 12, base, base + 12), key=lambda p: (abs(p - target), p))


def parse_note(letter, acc):
    return Note(letter, {'': 0, 'b': -1, '#': 1}[acc])


@dataclass(frozen=True)
class Chord:
    symbol: str
    root: Note
    quality: str
    bass: Note

    @classmethod
    def parse(cls, symbol):
        m = CHORD_RE.match(symbol)
        if not m:
            raise ValueError(f'Sigla non riconosciuta: {symbol}')
        root = parse_note(m[1], m[2])
        bass = parse_note(m[4], m[5]) if m[4] else root
        return cls(symbol, root, m[3], bass)

    def tone(self, which):
        third, seventh, fifth = QUALITIES[self.quality]
        steps, semis = {'3': third, '7': seventh, '5': fifth}[which]
        return self.root.up(steps, semis), semis

    def text(self):
        quality = {'m7b5': 'm7♭5', '7#5': '7♯5'}.get(self.quality, self.quality)
        out = self.root.text() + quality
        return out + ('/' + self.bass.text() if self.bass != self.root else '')

    def markup(self):
        quality = {'7#5': r'"7" \raise #0.7 \fontsize #-3 \sharp "5"', 'm7b5': r'"m7" \raise #0.7 \fontsize #-3 \flat "5"'}.get(self.quality, f'"{self.quality}"')
        bass = f' "/" {self.bass.markup()}' if self.bass != self.root else ''
        return rf'\markup {{ \concat {{ {self.root.markup()} {quality}{bass} }} }}'


METERS = {'4/4': 4, '3/4': 3}
# Due accordi in una battuta: metà e metà in 4/4, due movimenti e uno in 3/4.
SPLIT = {4: (2, 2), 3: (2, 1)}


def meter(tune):
    """Movimenti per battuta dal campo ``metro`` (4/4 se assente)."""
    text = tune.get('metro', '4/4')
    if text not in METERS:
        raise ValueError(f"{tune['slug']}: metro non supportato: {text}")
    return METERS[text]


def time_signature(tune):
    return rf"\time {tune.get('metro', '4/4')}"


def bars_of(tune):
    """Elenco delle battute: ogni battuta è una lista di (accordo, movimenti)."""
    out = []
    full = meter(tune)
    for section in tune['sezioni']:
        for i, bar in enumerate(section['battute']):
            symbols = bar.split()
            if not 1 <= len(symbols) <= full or (full == 3 and len(symbols) > 2):
                raise ValueError(f"{tune['slug']}: battuta con {len(symbols)} accordi: {bar}")
            defaults = {1: (full,), 2: SPLIT[full], 3: (2, 1, 1), 4: (1, 1, 1, 1)}
            beats = section.get('movimenti', {}).get(str(i + 1), defaults[len(symbols)])
            if (len(beats) != len(symbols) or any(type(b) is not int or b < 1 for b in beats)
                    or sum(beats) != full):
                raise ValueError(f"{tune['slug']}: durate non valide per {bar}: {beats}")
            out.append(dict(chords=[(Chord.parse(s), b) for s, b in zip(symbols, beats)],
                            section=section['nome'] if i == 0 else None, beats=full))
    return out


def expected_bars(tune):
    m = re.search(r'(\d+)$', tune['forma'])
    return int(m[1]) if m else None


def load_catalogue():
    tunes = [tomllib.loads(p.read_text()) for p in sorted(DATA.glob('*.toml'))]
    for t in tunes:
        if t['famiglia'] not in FAMILIES:
            raise ValueError(f"{t['slug']}: famiglia sconosciuta {t['famiglia']}")
        if len(bars_of(t)) != expected_bars(t):
            raise ValueError(f"{t['slug']}: {len(bars_of(t))} battute, forma {t['forma']}")
        if not has_chord_melody(t) and any('canto' in sec for sec in t['sezioni']):
            raise ValueError(f"{t['slug']}: chord_melody = false ma il catalogo ha il campo canto")
        for key in t:
            if key.lower() in ('melodia', 'melody', 'tema_note'):
                raise ValueError(f"{t['slug']}: campo vietato dall'ADR 0002: {key}")
        canto_of(t)                       # ADR 0005: una nota per accordo, formato valido
    return tunes


# --------------------------------------------------------------------------- voicing

def candidates(chord):
    """Shell possibili: shell 6-4-3 / 5-4-3, oppure 4 note per m7♭5, dim7 e 7♯5."""
    r3, s3 = chord.tone('3')
    r7, s7 = chord.tone('7')
    r5, s5 = chord.tone('5')
    root = chord.root
    out = []
    for low in (6, 5):
        f0 = (root.pc - OPEN[low]) % 12 or 12
        for f in (f0, f0 + 12):
            r = OPEN[low] + f
            if chord.quality in FOUR_NOTE:
                if low == 5:
                    plan = [(5, root, r), (4, r5, r + s5), (3, r7, r + s7), (2, r3, r + 12 + s3)]
                else:
                    plan = [(6, root, r), (4, r7, r + s7), (3, r3, r + 12 + s3), (2, r5, r + 12 + s5)]
            elif low == 6:
                plan = [(6, root, r), (4, r7, r + s7), (3, r3, r + 12 + s3)]
            else:
                plan = [(5, root, r), (4, r3, r + s3), (3, r7, r + s7)]
            frets = [p - OPEN[s] for s, n, p in plan]
            if min(frets) < 1 or max(frets) > 13 or max(frets) - min(frets) > 3:
                continue
            out.append(tuple((s, n, p) for s, n, p in plan))
    if not out:
        raise ValueError(f'Nessun voicing per {chord.symbol}')
    return out


def voice_lead(chords):
    """Sceglie per ogni accordo il voicing più vicino al precedente (moto minimo)."""
    chosen, previous = [], None
    for chord in chords:
        def cost(v):
            frets = [p - OPEN[s] for s, n, p in v]
            if previous is None:
                return abs(sum(frets) / len(frets) - 5)
            return abs(sum(frets) / len(frets) - previous) + 0.01 * frets[0]
        best = min(candidates(chord), key=cost)
        frets = [p - OPEN[s] for s, n, p in best]
        previous = sum(frets) / len(frets)
        chosen.append(best)
    return chosen


def guide_line(chords):
    """Terze e settime (o seste) con il movimento più breve, nel registro Sol3–Re5."""
    line, previous = [], None
    for chord in chords:
        options = []
        for which in ('3', '7'):
            note, _ = chord.tone(which)
            for p in range(55, 75):
                if p % 12 == note.pc:
                    options.append((note, p, which))
        if previous is None:
            pick = min((o for o in options if o[2] == '3'), key=lambda o: abs(o[1] - 64))
        else:
            pick = min(options, key=lambda o: (abs(o[1] - previous), o[1] > previous))
        previous = pick[1]
        line.append(pick)
    return line


# --------------------------------------------------------------------------- chord melody (ADR 0005)

PITCH_RE = re.compile(r'^([A-G])([b#]?)(\d)$')
# Corde per i voicing a quattro voci: drop 2 su corde adiacenti, drop 3 con una corda saltata.
CM_SETS = {(4, 3, 2, 1): 'drop 2', (5, 4, 3, 2): 'drop 2', (6, 4, 3, 2): 'drop 3', (5, 3, 2, 1): 'drop 3'}
def cm_string_sets():
    """Coppie (corde, forma) della prima scelta: drop 2 e drop 3 (il drop 2-4 è escluso dal 2026-12-02)."""
    return list(CM_SETS.items())


def cm_layout(strings):
    """Corde ammesse (2026-12-03): voci superiori su corde contigue; al massimo una corda saltata,
    fra il basso e le altre voci, come nel drop 3."""
    return all(a - b == 1 for a, b in zip(strings[1:], strings[2:])) and strings[0] - strings[1] in (1, 2)


def cm_stretch(frets):
    """Presa stirata (2026-12-02): cinque tasti di estensione, o quattro tasti diversi su quattro."""
    span = max(frets) - min(frets)
    return span >= 4 or (len(set(frets)) == 4 and span >= 3)
CM_MAX_FRET = 15


def parse_pitch(text):
    """Nota con ottava ad altezza reale (E4 = prima corda a vuoto) → (Note, midi)."""
    m = PITCH_RE.match(text)
    if not m:
        raise ValueError(f'Nota al canto non riconosciuta: {text} (formato: G4, Bb4, F#5; - per una pausa; ? da trascrivere)')
    note = parse_note(m[1], m[2])
    return note, NATURAL[m[1]] + note.acc + 12 * (int(m[3]) + 1)


def canto_of(tune):
    """Note al canto, una per accordo nell'ordine delle sigle; None per una pausa ('-') o per una
    nota ancora da trascrivere ('?').

    Restituisce None se il brano non ha il campo ``canto`` in nessuna sezione."""
    sections = tune['sezioni']
    if not any('canto' in sec for sec in sections):
        return None
    out = []
    for sec in sections:
        if 'canto' not in sec or len(sec['canto']) != len(sec['battute']):
            raise ValueError(f"{tune['slug']}: sezione {sec['nome']}: canto assente o con un numero di "
                             'battute diverso da battute')
        for bar, notes in zip(sec['battute'], sec['canto']):
            tokens = notes.split()
            if len(tokens) != len(bar.split()):
                raise ValueError(f"{tune['slug']}: canto {notes!r} non ha una nota per accordo in {bar!r}")
            out += [None if tok in ('-', '?') else parse_pitch(tok) for tok in tokens]
    return out


def canto_complete(tune):
    """Vero se nessuna nota al canto è ancora da trascrivere ('?')."""
    return all('?' not in bar.split() for sec in tune['sezioni'] for bar in sec.get('canto', []))


def has_chord_melody(tune):
    """Falso se il brano esclude la sezione Chord melody (``chord_melody = false``)."""
    return tune.get('chord_melody', True) is not False


def chord_melody_published(tune):
    """Pubblica il canto completo anche prima della verifica a orecchio (ADR 0005)."""
    return has_chord_melody(tune) and canto_of(tune) is not None and canto_complete(tune)


def cm_pitch_classes(chord, top):
    """Classi di altezza disponibili sotto la nota al canto.

    Fondamentale, terza, quinta e settima (o sesta); una tensione al canto sostituisce la fondamentale
    (nona, ♭9, ♯9) oppure la quinta (11, ♯11, 13, ♭13), salvo negli accordi in cui la quinta
    alterata è necessaria (m7♭5, dim7, 7♯5), dove sostituisce la fondamentale."""
    tones = {'R': chord.root.pc, '3': chord.tone('3')[0].pc, '5': chord.tone('5')[0].pc,
             '7': chord.tone('7')[0].pc}
    if top.pc not in tones.values():
        interval = (top.pc - chord.root.pc) % 12
        drop = 'R' if interval in (1, 2, 3) or chord.quality in FOUR_NOTE else '5'
        del tones[drop]
    required = {tones['3'], tones['7']} | ({tones['5']} if chord.quality in FOUR_NOTE and '5' in tones else set())
    return tones, required


def is_drop(pitches, kind):
    """pitches ascendenti; drop 2 / drop 3 / drop 2-4 rispetto a una posizione stretta entro l'ottava."""
    if kind == 'drop 2-4':
        # le due voci più gravi, riportate su di un'ottava, tornano alla quarta e alla seconda dall'alto
        close = sorted([pitches[0] + 12, pitches[1] + 12] + pitches[2:])
        return (close[-1] - close[0] < 12 and close[-1] == pitches[3]
                and close.index(pitches[0] + 12) == 0 and close.index(pitches[1] + 12) == 2)
    low = pitches[0] + 12
    rest = pitches[1:]
    close = sorted(rest + [low])
    if close[-1] - close[0] >= 12:
        return False
    position = close.index(low)          # 0 = più grave; 3 = più acuta
    return position == (2 if kind == 'drop 2' else 1)


def cm_candidates(chord, top_note, top, allow_stretch=False):
    tones, required = cm_pitch_classes(chord, top_note)
    pcs = set(tones.values())
    # Settima minore o maggiore; la sesta degli accordi 6 e la settima diminuita dei dim7 restano ammesse.
    seventh = tones['7'] if (tones['7'] - chord.root.pc) % 12 in (10, 11) else None
    names = {}
    for name, pc in tones.items():
        names[pc] = chord.root if name == 'R' else chord.tone(name)[0]
    out = []
    for strings, kind in cm_string_sets():
        top_fret = top - OPEN[strings[-1]]
        if not 1 <= top_fret <= CM_MAX_FRET:
            continue
        lower = strings[:-1]
        options = [[OPEN[s] + f for f in range(1, CM_MAX_FRET + 1) if (OPEN[s] + f) % 12 in pcs]
                   for s in lower]
        for a in options[0]:
            for b in options[1]:
                for c in options[2]:
                    pitches = [a, b, c, top]
                    if not a < b < c < top:
                        continue
                    below = {a % 12, b % 12, c % 12}
                    if len(below) != 3 or top % 12 in below or not required <= below | {top % 12}:
                        continue
                    if not is_drop(pitches, kind):
                        continue
                    if a % 12 == seventh:          # niente settima al basso (2026-11-18)
                        continue
                    frets = [p - OPEN[s] for s, p in zip(strings, pitches)]
                    if max(frets) - min(frets) > 4 or (cm_stretch(frets) and not allow_stretch):
                        continue
                    voicing = tuple((s, names[p % 12], p) for s, p in zip(strings[:-1], pitches[:-1]))
                    out.append((voicing + ((strings[-1], top_note, top),), kind))
    return out


# Ripiego (2026-11-18): se nessun drop 2/drop 3 evita la settima al basso o lo stiramento, si prova in quest'ordine.
CM_FALLBACK = ('close', 'rootless', 'quarte', 'upper structure', 'spread')
# Tensioni ammesse oltre ai suoni dell'accordo, come (passi di lettera, semitoni) dalla fondamentale.
CM_TENSIONS = {
    '7#5': ((1, 2),),
    'maj7': ((1, 2), (5, 9)), '6': ((1, 2),), '7': ((1, 2), (5, 9)),
    'm7': ((1, 2), (3, 5)), 'm6': ((1, 2), (3, 5)), 'm7b5': ((3, 5), (5, 8)), 'dim7': ((1, 2), (3, 5)),
}
# Triadi maggiori dell'upper structure sugli accordi di dominante: II, ♭III, ♭V, ♭VI, VI.
CM_UPPER = ((1, 2), (2, 3), (4, 6), (5, 8), (5, 9))


def cm_seventh(chord):
    """Classe di altezza della settima (minore o maggiore) da non mettere al basso; None per 6 e dim7."""
    pc = chord.tone('7')[0].pc
    return pc if (pc - chord.root.pc) % 12 in (10, 11) else None


def cm_fallback_candidates(chord, top_note, top, family):
    """Forme a quattro voci su quattro corde qualsiasi, con la nota al canto in cima.

    Regole comuni: tasti 1–15, estensione massima di quattro tasti, terza e settima presenti (anche la
    quinta in m7♭5 e dim7), settima mai al basso."""
    third, seventh, fifth = (chord.tone(k)[0] for k in ('3', '7', '5'))
    names = {chord.root.pc: chord.root, third.pc: third, seventh.pc: seventh, fifth.pc: fifth}
    for steps, semis in CM_TENSIONS[chord.quality]:
        names.setdefault(chord.root.up(steps, semis).pc, chord.root.up(steps, semis))
    names[top_note.pc] = top_note
    required = {third.pc, seventh.pc} | ({fifth.pc} if chord.quality in FOUR_NOTE else set())
    no_bass = cm_seventh(chord)
    if family == 'close':
        tones, _ = cm_pitch_classes(chord, top_note)
        allowed = set(tones.values())
    elif family == 'rootless':
        allowed = set(names) - {chord.root.pc}
    elif family == 'upper structure':
        if chord.quality != '7':
            return []
        triads = []
        for st, se in CM_UPPER:
            base = chord.root.up(st, se)
            notes = (base, base.up(2, 4), base.up(4, 7))
            if top_note.pc in {n.pc for n in notes}:
                triads.append({n.pc for n in notes})
                for n in notes:
                    names.setdefault(n.pc, n)
        allowed = set().union(*triads) | {third.pc} if triads else set()
    else:
        allowed = set(names)
    if top_note.pc not in allowed:
        return []
    out = []
    for strings in itertools.combinations((6, 5, 4, 3, 2, 1), 4):
        if not cm_layout(strings):
            continue
        top_fret = top - OPEN[strings[-1]]
        if not 1 <= top_fret <= CM_MAX_FRET:
            continue
        options = [[OPEN[s] + f for f in range(1, CM_MAX_FRET + 1) if (OPEN[s] + f) % 12 in allowed]
                   for s in strings[:-1]]
        for a, b, c in itertools.product(*options):
            pitches = [a, b, c, top]
            if not a < b < c < top:
                continue
            pcs = [p % 12 for p in pitches]
            if len(set(pcs)) != 4 or not required <= set(pcs) or pcs[0] == no_bass:
                continue
            frets = [p - OPEN[s] for s, p in zip(strings, pitches)]
            if max(frets) - min(frets) > 4 or cm_stretch(frets):
                continue
            if is_drop(pitches, 'drop 2-4'):       # forme drop 2-4 escluse anche nel ripiego (2026-12-02)
                continue
            steps = [y - x for x, y in zip(pitches, pitches[1:])]
            if family == 'close' and top - a >= 12:
                continue
            if family == 'quarte' and steps not in ([5, 5, 5], [5, 5, 4]):
                continue
            if family == 'upper structure' and not (pcs[0] == third.pc and top - b < 12 and any(
                    set(pcs[1:]) == t for t in triads)):
                continue
            if family == 'spread' and pcs[0] != third.pc:
                continue
            out.append((tuple((s, names[pc], p) for s, pc, p in zip(strings[:-1], pcs, pitches))
                        + ((strings[-1], top_note, top),), family))
    return out


def cm_comfortable(chord, note, top):
    """Le forme della prima famiglia che ha soluzioni comode: drop 2/drop 3, poi il ripiego in ordine."""
    options = cm_candidates(chord, note, top)
    for family in CM_FALLBACK:
        if options:
            break
        options = cm_fallback_candidates(chord, note, top, family)
    return options


CM_SIXTH = ', sesta'                # maj7 suonato come accordo di sesta
CM_OCTAVE = ", un'ottava sotto"     # nota del tema un'ottava sotto


def chord_melody_options(chord, note, top):
    """Forme comode (cm_comfortable). Se non ce ne sono (2026-12-03): su un maj7 con la fondamentale
    al canto l'accordo di sesta; poi la nota del tema un'ottava sotto; solo in ultimo il drop 2/drop 3
    stirato."""
    options = cm_comfortable(chord, note, top)
    if not options and chord.quality == 'maj7' and note.pc == chord.root.pc:
        sixth = Chord(chord.symbol, chord.root, '6', chord.bass)
        options = [(v, kind + CM_SIXTH) for v, kind in cm_comfortable(sixth, note, top)]
    if not options:
        options = [(v, kind + CM_OCTAVE) for v, kind in cm_comfortable(chord, note, top - 12)]
    return options or cm_candidates(chord, note, top, allow_stretch=True)


def chord_melody_voicings(tune, chords, with_kind=False):
    """Per ogni accordo, il voicing con la nota al canto in cima più vicino al precedente."""
    chosen, previous = [], None
    for chord, entry in zip(chords, canto_of(tune)):
        if entry is None:
            chosen.append(None)
            continue
        note, top = entry
        options = chord_melody_options(chord, note, top)
        chord_pcs = {chord.root.pc} | {chord.tone(k)[0].pc for k in ('3', '5', '7')}
        if not options:
            raise ValueError(f"{tune['slug']}: nessun voicing per {chord.symbol} con "
                             f'{note.text()} al canto ({top})')
        def cost(option):
            frets = [p - OPEN[s] for s, n, p in option[0]]
            centre = sum(frets) / len(frets)
            span = max(frets) - min(frets)
            # Sotto il canto, a parità di comodità, la nona prima dell'undicesima e della tredicesima.
            other = sum((p - chord.root.pc) % 12 in (5, 8, 9) and p % 12 not in chord_pcs
                        for s, n, p in option[0][:-1])
            return (abs(centre - (previous if previous is not None else 6)) + 0.5 * span
                    + (0.2 if option[1].startswith('drop 3') else 0) + 0.3 * other)
        best = min(options, key=cost)
        frets = [p - OPEN[s] for s, n, p in best[0]]
        previous = sum(frets) / len(frets)
        chosen.append(best if with_kind else best[0])
    return chosen


# --------------------------------------------------------------------------- LilyPond

DURATION = {4: '1', 3: '2.', 2: '2', 1: '4'}


def header(title, subtitle, overlay=False):
    lines = ['% Generato da scripts/generate_standards.py: modificare il catalogo o il generatore.']
    if overlay:
        lines.append('% soundfont-overlay: sf/PracticeRhythm.sf2')
    lines += ['\\version "2.26.0"', '\\language "english"',
              f'\\header {{ title = "{title}" subtitle = "{subtitle}" tagline = ##f }}']
    return '\n'.join(lines)


def paper(systems, per_system):
    height = max(120, 60 + systems * per_system)
    return (f'\\paper {{ page-breaking = #ly:one-page-breaking line-width = 160\\mm '
            f'paper-height = {height}\\mm ragged-right = ##f ragged-last-bottom = ##t }}')


def bar_lines(bars, render):
    """Unisce le battute, quattro per riga, con etichette di sezione e doppie barre."""
    out = []
    for i, bar in enumerate(bars):
        prefix = ''
        if bar['section']:
            prefix = (r'\section ' if i else '') + rf'\sectionLabel "{bar["section"]}" '
        line = prefix + render(i, bar) + ' |'
        if (i + 1) % 4 == 0 and i + 1 < len(bars):
            line += r' \break'
        out.append(line)
    return '\n  '.join(out)


def flat_chords(bars):
    return [c for bar in bars for c in bar['chords']]


def chart_music(bars):
    def render(i, bar):
        tokens = []
        for chord, beats in bar['chords']:
            tokens.append(f"b'4^{chord.markup()}" + " b'4" * (beats - 1))
        return ' '.join(tokens)
    return r'\improvisationOn ' + bar_lines(bars, render) + r' \improvisationOff \bar "|."'


def chart_score(tune, bars):
    systems = math.ceil(len(bars) / 4)
    return rf'''\score {{
 \new Staff \with {{ \remove "Clef_engraver" \override TimeSignature.stencil = ##f }} \absolute {{
  {key_of(tune)} {time_signature(tune)} \omit Accidental
  {chart_music(bars)}
 }}
 \layout {{ indent = 0 system-count = #{systems}
  \context {{ \Voice \override TextScript.staff-padding = #2.5 \override TextScript.font-size = #1.5 }} }}
}}'''


def voicing_token(voicing, duration, chord=None):
    notes = ' '.join(f'{n.ly(p)}\\{s}' for s, n, p in voicing)
    token = f'<{notes}>{duration}'
    return token + (f'^{chord.markup()}' if chord else '')


def comp_music(bars, voicings, labels=True):
    it = iter(voicings)
    def render(i, bar):
        return ' '.join(voicing_token(next(it), DURATION[beats], chord if labels else None)
                        for chord, beats in bar['chords'])
    return bar_lines(bars, render)


def guide_strings(line, voicings):
    """Corda per ogni nota della linea: tasto 1–12, vicino alla posizione dello shell."""
    out = []
    for (note, pitch, _), voicing in zip(line, voicings):
        position = sum(p - OPEN[s] for s, n, p in voicing) / len(voicing)
        options = [(s, pitch - OPEN[s]) for s in (1, 2, 3, 4) if 1 <= pitch - OPEN[s] <= 12]
        out.append(min(options, key=lambda o: (abs(o[1] - position), o[0]))[0])
    return out


def guide_music(bars, line, voicings):
    it = iter(zip(line, guide_strings(line, voicings)))
    def render(i, bar):
        tokens = []
        for chord, beats in bar['chords']:
            (note, pitch, _), string = next(it)
            tokens.append(f'{note.ly(pitch)}{DURATION[beats]}\\{string}^{chord.markup()}')
        return ' '.join(tokens)
    return bar_lines(bars, render)


def key_of(tune):
    tonic, mode = tune['chiave'].split()
    return f'\\key {tonic} \\{mode}'


def staff_tab(tune, music_name, systems):
    return rf'''\score {{
 \new StaffGroup <<
  \new Staff {{ \clef "treble_8" {key_of(tune)} \{music_name} }}
  \new TabStaff {{ \set TabStaff.stringTunings = #guitar-tuning \set TabStaff.restrainOpenStrings = ##t
   \omit TextScript \{music_name} }}
 >>
 \layout {{ indent = 0 system-count = #{systems}
  \context {{ \Voice \override TextScript.staff-padding = #2 }}
  \context {{ \Score \omit StringNumber }} }}
}}'''


def countin_guitar(bpm, beats=4):
    return rf"\tempo 4 = {bpm} c'''4\p" + " c'''" * (beats - 1) + r" \mf"


def shell_source(tune, bars, voicings):
    systems = math.ceil(len(bars) / 4)
    return '\n'.join([
        header(tune['titolo'], 'Accompagnamento con shell'),
        paper(systems, 42),
        f"comp = \\absolute {{ {time_signature(tune)}\n  {comp_music(bars, voicings)} \\bar \"|.\" }}",
        staff_tab(tune, 'comp', systems),
        rf'\score {{ \new Staff {{ \set Staff.midiInstrument = "acoustic grand" {countin_guitar(tune["bpm_studio"], meter(tune))} \comp }} \midi {{ }} }}',
        ''])


# In \cadenzaOn tutto il brano è una sola battuta e le alterazioni restano valide oltre le stanghette:
# a ogni stanghetta la memoria delle alterazioni torna all'armatura, come all'inizio di una battuta.
CM_NEW_BAR = (r"nuovaBattuta = \applyContext #(lambda (ctx) (let ((st (ly:context-find ctx 'Staff))) "
              r"(if st (ly:context-set-property! st 'localAlterations (ly:context-property st 'keyAlterations)))))")


def chord_melody_source(tune, bars, voicings):
    """Un voicing per cambio, tutti della stessa durata grafica: niente ritmo (ADR 0005)."""
    it = iter(voicings)
    def render(i, bar):
        tokens = []
        for chord, _ in bar['chords']:
            v = next(it)
            tokens.append(voicing_token(v, '1', chord) if v else f'r1^{chord.markup()}')
        return ' '.join(tokens)
    out = []
    # Con molti cambi ravvicinati distribuisci ciascuna sezione di otto in 3 + 3 + 2.
    dense = any(len(bar['chords']) == 4 for bar in bars)
    systems = 1
    for i, bar in enumerate(bars):
        prefix = ''
        if bar['section']:
            prefix = (r'\section ' if i else '') + rf'\sectionLabel "{bar["section"]}" '
        line = prefix + render(i, bar) + r' \bar "|" \nuovaBattuta'
        end_line = (i + 1) % 8 in (3, 6, 0) if dense else (i + 1) % 4 == 0
        if end_line and i + 1 < len(bars):
            systems += 1
            line += r' \break'
        out.append(line)
    music = '\n  '.join(out)
    return '\n'.join([
        header(tune['titolo'], 'Chord melody: un voicing per cambio, nota del tema al canto'),
        paper(systems, 42),
        CM_NEW_BAR,
        f"cm = \\absolute {{ \\cadenzaOn \\omit Staff.TimeSignature\n  {music} \\bar \"|.\" }}",
        staff_tab(tune, 'cm', systems),
        ''])


def guide_source(tune, bars, voicings, line):
    systems = math.ceil(len(bars) / 4)
    return '\n'.join([
        header(tune['titolo'], 'Guide tones: terze e settime'),
        paper(systems, 42),
        f"guide = \\absolute {{ {time_signature(tune)}\n  {guide_music(bars, line, voicings)} \\bar \"|.\" }}",
        f"comp = \\absolute {{ {time_signature(tune)}\n  {comp_music(bars, voicings, labels=False)} }}",
        staff_tab(tune, 'guide', systems),
        rf'''\score {{ <<
  \new Staff {{ \set Staff.midiInstrument = "acoustic grand" {countin_guitar(tune['bpm_studio'], meter(tune))} \guide }}
  \new Staff {{ \set Staff.midiInstrument = "acoustic grand" r{DURATION[meter(tune)]} \pp \comp }}
 >> \midi {{ }} }}''',
        ''])


# --------------------------------------------------------------------------- basi

FLAT_NAMES = ['c', 'df', 'd', 'ef', 'e', 'f', 'gf', 'g', 'af', 'a', 'bf', 'b']


def pitch_name(p):
    octave = p // 12 - 4
    return FLAT_NAMES[p % 12] + ("'" * octave if octave > 0 else ',' * -octave)


def bass_root(note):
    """Fondamentale del basso fra La1 (33) e Sol♯2 (44)."""
    return 33 + (note.pc - 9) % 12


LONG_RUN = 4   # battute consecutive sullo stesso accordo oltre le quali il walking varia


def run_positions(chords, full=4):
    """Per ogni accordo: (posizione nella serie di accordi uguali, lunghezza della serie)."""
    out, i = [], 0
    while i < len(chords):
        j = i
        while j < len(chords) and chords[j][0].symbol == chords[i][0].symbol and chords[j][1] == full:
            j += 1
        j = max(j, i + 1)
        out += [(k, j - i) for k in range(j - i)]
        i = j
    return out


def bassline(chords, feel, full=4):
    """Linea di basso come elenco di (altezza, durata LilyPond).

    Swing: walking con fondamentale, note dell'accordo e approccio cromatico; sulle serie
    lunghe dello stesso accordo (brani modali) il disegno cambia a ogni battuta. In 3/4 il
    walking ha tre note per battuta: fondamentale, quinta e approccio.
    Ballad: due movimenti. Bossa: fondamentale e quinta con l'anticipo in levare.
    """
    events = []
    runs = run_positions(chords, full)
    for i, (chord, beats) in enumerate(chords):
        nxt = chords[(i + 1) % len(chords)][0]
        r = bass_root(chord.bass)
        target = bass_root(nxt.bass)
        _, s3 = chord.tone('3')
        _, s5 = chord.tone('5')
        _, s7 = chord.tone('7')
        if feel == 'calypso':
            # Il basso risponde in levare senza prolungare i cambi brevi.
            if beats == 4:
                events += [(r, '4.'), (r + s5, '8'), (r, '4.'), (r + s5, '8')]
            else:
                events.append((r, DURATION[beats]))
            continue
        if feel == 'ballad':
            events += [(r, '2'), (r + s5, '2')] if beats == 4 else [(r, DURATION[beats])]
            continue
        if feel in STRAIGHT:
            fifth = r + s5 - 12 if r + s5 - 12 >= 31 else r + s5
            if beats == 4:
                events += [(r, '4.'), (fifth, '8'), (fifth, '4.'), (target, '8')]
            elif beats == 3:
                events += [(r, '4.'), (fifth, '8'), (target, '4')]
            else:
                events += [(r, '4.'), (target, '8')]
            continue
        approach = target - 1 if target > r + s5 - 6 else target + 1
        position, length = runs[i]
        if beats == full and length >= LONG_RUN:
            last = approach if position == length - 1 else None
            pattern = ([
                [r, r + s3, r + s5, r + s7],
                [r + 12, r + s7, r + s5, r + s3],
                [r, r + s5, r + s7, r + s5],
                [r + 12, r + s7, r + s5, approach],
            ] if full == 4 else [
                [r, r + s3, r + s5],
                [r + 12, r + s7, r + s5],
                [r, r + s5, r + s7],
                [r + 12, r + s7, approach],
            ])[position % 4]
            if last is not None:
                pattern[-1] = last
            events += [(p, '4') for p in pattern]
        elif beats == 4:
            events += [(r, '4'), (r + s3, '4'), (r + s5, '4'), (approach, '4')]
        elif beats == 3:
            events += [(r, '4'), (r + s5, '4'), (approach, '4')]
        elif beats == 2:
            events += [(r, '4'), (approach, '4')]
        else:
            events += [(r, '4')]
    return events


def drum_bar(feel, full=4):
    if feel == 'calypso':
        return '<bd hh>8 hh hh <ss hh> <bd hh> hh <ss hh> hh'
    if full == 3:                       # jazz waltz: ride in tre, charleston sul secondo movimento
        if feel == 'ballad':
            return 'cymr4 <cymr hh>4 cymr4'
        if feel in STRAIGHT:
            return '<hh bd>8 hh hh <hh bd> hh hh'
        return r'cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4'
    if feel == 'ballad':
        return 'cymr4 <cymr hh>4 cymr4 <cymr hh>4'
    if feel in STRAIGHT:
        return '<hh bd>8 hh hh <hh bd> <hh bd> hh hh <hh bd>'
    return r'cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 } cymr4 \tuplet 3/2 { <cymr hh>4 cymr8 }'


def base_source(tune, bars, voicings, choruses, bpm, label):
    feel = tune['feel']
    full = meter(tune)
    whole = DURATION[full]
    chords = flat_chords(bars)
    bass = ' '.join(f'{pitch_name(p)}{d}' for p, d in bassline(chords, feel, full))
    comp = ' '.join(voicing_token(v, DURATION[b]) for v, (c, b) in zip(voicings, chords))
    drums = ' '.join(drum_bar(feel, full) for _ in bars)
    if tune.get('sezioni_pedale'):
        # Il pedale resta sulla tonica anche sotto gli accordi di passaggio.
        bass_parts, drum_parts = [], []
        offset = 0
        for index, section in enumerate(tune['sezioni'], 1):
            end = offset + len(section['battute'])
            group = flat_chords(bars[offset:end])
            pedal = index in tune['sezioni_pedale']
            if pedal:
                tonic = pitch_name(bass_root(group[0][0].bass))
                bass_parts.extend([f'{tonic}4. {tonic}8 {tonic}2'] * (end - offset))
            else:
                next_chord = bars[end % len(bars)]['chords'][0][0]
                walk = bassline(group + [(next_chord, full)], 'swing', full)
                bass_parts.extend(f'{pitch_name(p)}{d}' for p, d in walk[:-full])
            drum_parts.extend([drum_bar('crome dritte' if pedal else 'swing', full)] * (end - offset))
            offset = end
        bass, drums = ' '.join(bass_parts), ' '.join(drum_parts)
    countin = ' '.join(['hh4\\p'] + ['hh'] * (full - 1))
    systems = math.ceil(len(bars) / 4)
    unfold = rf'\repeat unfold {choruses}'
    return '\n'.join([
        header(tune['titolo'], label, overlay=True),
        paper(systems, 18),
        chart_score(tune, bars),
        rf'''\score {{ <<
  \new Staff {{ {time_signature(tune) + ' ' if full != 4 else ''}\tempo 4 = {bpm} s{whole} {unfold} {{ s{whole}*{len(bars)} }} }}
  \new Staff {{ \set Staff.midiInstrument = "acoustic grand" r{whole} \pp {unfold} {{ \absolute {{ {comp} }} }} }}
  \new Staff {{ \set Staff.midiInstrument = "electric bass (finger)" r{whole} \mf {unfold} {{ \absolute {{ {bass} }} }} }}
  \new DrumStaff {{ \drummode {{ {countin} }} {unfold} {{ \drummode {{ {drums} }} }} }}
 >> \midi {{ }} }}''',
        ''])


def write_sources(tune):
    bars = bars_of(tune)
    chords = [c for c, _ in flat_chords(bars)]
    voicings = voice_lead(chords)
    line = guide_line(chords)
    slug = tune['slug']
    files = {
        f'{slug}-griglia': '\n'.join([header(tune['titolo'], 'Forma e sigle'),
                                      paper(math.ceil(len(bars) / 4), 18), chart_score(tune, bars), '']),
        f'{slug}-shell': shell_source(tune, bars, voicings),
        f'{slug}-guide-tones': guide_source(tune, bars, voicings, line),
        f'{slug}-base-studio': base_source(tune, bars, voicings, 1, tune['bpm_studio'],
                                           f"Base, {tune['bpm_studio']} BPM, un chorus"),
        f'{slug}-base': base_source(tune, bars, voicings, 2, tune['bpm_uso'],
                                    f"Base, {tune['bpm_uso']} BPM, due chorus"),
    }
    stale = LILYPOND / f'{slug}-chord-melody.ly'
    if chord_melody_published(tune):
        files[f'{slug}-chord-melody'] = chord_melody_source(tune, bars, chord_melody_voicings(tune, chords))
    else:
        if canto_of(tune) is not None:
            chord_melody_voicings(tune, chords)      # la bozza va comunque risolta, anche se non pubblicata
        if stale.exists():
            stale.unlink()                           # canto assente o incompleto
        for suffix in ('.pdf', '.svg', '.midi', '.mid', '.mp3'):
            artifact = MUSIC / f'{slug}-chord-melody{suffix}'
            if artifact.exists():
                artifact.unlink()                    # output non più pubblicabile
    for stem, text in files.items():
        path = LILYPOND / f'{stem}.ly'
        if not path.exists() or path.read_text() != text:
            path.write_text(text)
    return list(files)


# --------------------------------------------------------------------------- RST

def audio(path, label):
    return f'''.. raw:: html

   <audio controls class="audio-controls" preload="none" aria-label="{label}">
     <source src="{path}.mp3" type="audio/mpeg">
   </audio>'''


def authors(tune):
    return '; '.join(f"{a['nome']} ({a['ruolo']})" for a in tune['autori'])


def block_identita(t):
    rows = [('Autori', authors(t)), ('Anno', str(t['anno'])), ('Origine', t['origine']),
            ('Forma', t['forma']), ('Tonalità', t['tonalita']),
            ('Tempo e feel', f"{t['feel']}{' in ' + t['metro'] if t.get('metro', '4/4') != '4/4' else ''}; "
                             f"base a {t['bpm_studio']} e a {t['bpm_uso']} BPM"),
            ('Livello', str(t['livello'])), ('Famiglia', f":doc:`../{t['famiglia']}`"),
            ('Versione seguita', t['versione'])]
    body = '\n'.join(f'   * - {k}\n     - {v}' for k, v in rows)
    return f'.. list-table::\n   :widths: 25 75\n   :class: scheda-identita\n\n{body}'


ROLES = {'riferimento': 'versione di riferimento', 'chitarra': 'versione per chitarra'}


def block_ascolti(t):
    out = []
    for a in t.get('ascolti', []):
        title = f"**{a['artista']}** — {a['versione']} ({ROLES.get(a['ruolo'], a['ruolo'])})."
        link = f"\n\n  `Ascolta su YouTube <{a['youtube']}>`__" if a.get('youtube') else ''
        out.append(f"- {title}{link}\n\n  **Compito.** {a['compito']}")
    if any(not a.get('youtube') for a in t.get('ascolti', [])):
        out.append('Per le versioni senza collegamento cerca la registrazione nei servizi di ascolto '
                   'o in un\'edizione su disco.')
    if not any(a['ruolo'] == 'chitarra' for a in t.get('ascolti', [])):
        out.append('Una versione per chitarra sarà aggiunta in seguito.')
    return '\n\n'.join(out)


def block_forma(t, bars):
    lines, counts = [], []
    i = 0
    for section in t['sezioni']:
        n = len(section['battute'])
        rows = []
        for k in range(0, n, 4):
            cells = bars[i + k:i + min(k + 4, n)]
            rows.append('    | ' + ' | '.join(' '.join(c.text() for c, _ in b['chords']) for b in cells) + ' |')
        lines.append(f"**{section['nome']}** — {n} battute\n\n" + '\n'.join(rows))
        i += n
    return ('\n\n'.join(lines) +
            f"\n\n.. image:: ../_static/music/{t['slug']}-griglia.*\n   :width: 100%\n"
            f"   :alt: {t['titolo']}: forma e sigle, senza melodia")


def block_media(t, stem, alt, label):
    return (f".. image:: ../_static/music/{t['slug']}-{stem}.*\n   :width: 100%\n   :alt: {t['titolo']}: {alt}\n\n"
            + audio(f"../_static/music/{t['slug']}-{stem}", f"{t['titolo']}, {label}"))


def block_tab_tema(t):
    """TAB a una voce, per battute, con le varianti armoniche degli MP3."""
    tab = t['tab_tema']
    bars = bars_of(t)
    coda = tab.get('coda', [])
    if coda:  # la coda sostituisce le ultime battute della griglia di accompagnamento
        start = len(tab['battute']) - len(coda)
        if not 0 < start <= len(bars):
            raise ValueError(f"{t['slug']}: inizio coda non valido")
        bars = bars[:start]
    if len(tab['battute']) != len(bars) + len(coda):
        raise ValueError(f"{t['slug']}: lunghezza TAB diversa dalla forma")
    if bool(tab.get('levare')) != bool(t.get('tema_levare')):
        raise ValueError(f"{t['slug']}: levare TAB diversa dall'audio")
    overrides = tab.get('sigle', {})
    if set(overrides) - {str(i + 1) for i in range(len(bars))}:
        raise ValueError(f"{t['slug']}: sigla TAB fuori forma")
    html = ['<details class="tema-tab"><summary>Mostra la tablatura della melodia</summary>',
            '<p>Prova prima a orecchio. La prima corda (Mi cantino) è in alto. '
            'I numeri indicano i tasti, la curva ⌒ prolunga la nota precedente e il trattino indica una pausa. '
            'Segui l’audio per il ritmo. Le sigle si riferiscono a questa esecuzione.</p>']
    previous = None
    opened = False

    def section(label):
        nonlocal opened
        if opened:
            html.append('</div>')
        html.append(f'<div class="tema-sezione">{escape(label)}</div><div class="tema-righe">')
        opened = True

    def measure(label, symbols, row):
        nonlocal previous
        marks, spoken = [], []
        tokens = row.split()
        if not tokens:
            raise ValueError(f"{t['slug']}: battuta TAB vuota {label}")
        for i, token in enumerate(tokens):
            if token == '-' and len(tokens) == 1:
                previous = None
                string, mark, desc = 3, '–', 'pausa'
            elif token == '~' and not i and previous:
                string, mark, desc = previous, '⌒', 'prolunga la nota precedente'
            else:
                match = re.fullmatch(r'([1-6]):([0-9]|1[0-9]|2[0-4])', token)
                if not match:
                    raise ValueError(f"{t['slug']}: TAB non valida alla battuta {label}: {token}")
                string, mark = int(match[1]), match[2]
                previous = string
                desc = f'corda {string} tasto {mark}'
            marks.append(f'<span><b style="--corda:{string}">{mark}</b></span>')
            spoken.append(desc)
        title = escape(f"{label} {symbols}. " + ', '.join(spoken))
        html.append(f'<div class="tema-misura" role="img" aria-label="{title}">'
                    f'<div class="tema-sigle"><small>{label}</small>{escape(symbols)}</div>'
                    f'<div class="tema-corde">{"".join(marks)}</div></div>')

    if tab.get('levare'):
        section('Levare')
        measure('↗', '', tab['levare'])
    for i, bar in enumerate(bars):
        if bar['section']:
            section(f"{bar['section']} · battuta {i+1}")
        symbols = overrides.get(str(i+1), ' '.join(ch.text() for ch, _ in bar['chords']))
        measure(str(i+1), symbols, tab['battute'][i])
    if coda:
        section('Coda')
        for i, symbol in enumerate(coda):
            measure(str(i+1), symbol, tab['battute'][len(bars)+i])
    html.append('</div></details>')
    return '.. raw:: html\n\n   ' + '\n   '.join(html)


def block_tema(t):
    """Due MP3 preparati dal lead sheet fornito, separati dalle basi (ADR 0007)."""
    beats = meter(t)
    count = 'Quattro' if beats == 4 else 'Tre'
    intro = f'{count} click danno il tempo. Il primo è accentato.'
    if t.get('tema_levare'):
        intro += ' Nella battuta di levare i click proseguono più piano fino al primo accordo.'
    parts = ['**Melodia e accordi**', intro,
             'Ascolta una frase a velocità di studio. Ferma l’audio e cantala senza chitarra. '
             'Cercala sullo strumento, poi riascolta e confronta gli attacchi, le pause e la durata '
             'dell’ultima nota. Quando riesci a unire due frasi, suonale sulla base senza melodia.']
    for suffix, key, label in [('-studio', 'bpm_studio', 'Studio'), ('', 'bpm_uso', 'A tempo')]:
        name = f"{t['slug']}-tema{suffix}"
        bpm = t[key]
        parts.append(f'**{label}, {bpm} BPM.**')
        parts.append(audio(f'../_static/music/{name}', f"{t['titolo']}, melodia e accordi a {bpm} BPM"))
    parts.append(block_tab_tema(t))
    return '\n\n'.join(parts)


def block_base(t):
    return (f"**Studio, {t['bpm_studio']} BPM, un chorus.**\n\n"
            + audio(f"../_static/music/{t['slug']}-base-studio", f"{t['titolo']}, base a {t['bpm_studio']} BPM")
            + f"\n\n**Uso, {t['bpm_uso']} BPM, due chorus.**\n\n"
            + audio(f"../_static/music/{t['slug']}-base", f"{t['titolo']}, base a {t['bpm_uso']} BPM"))


def block_collegati(t, by_slug):
    items = [f"- :doc:`{by_slug[c['slug']]['titolo']} <{c['slug']}>`: {c['motivo']}."
             for c in t.get('collegati', []) if c['slug'] in by_slug]
    return '\n'.join(items) or '*Nessun brano collegato nel catalogo attuale.*'


PRATICA_ACCORDI = 'https://appunti-pratica-per-chitarra-jazz.readthedocs.io/it/latest/6-accordi.html'
CHORD_MELODY_FEEL = {
    'ballad': 'In una ballad puoi suonare rubato: arpeggia gli accordi sotto le note lunghe e '
              'lascia respirare la fine delle frasi.',
    'bossa': 'In bossa tieni il pollice sui bassi, al primo e al terzo movimento, e la melodia sopra '
             'con le altre dita: è il modo più naturale di suonare il brano da solo.',
    'crome dritte': 'Quando un accordo dura più battute, tieni ferma la forma e muovi solo la voce più '
                    'acuta insieme al tema.',
    'jazz waltz': 'In tre, metti l\'accordo sul primo movimento della battuta e lascia il tema da solo '
                  'sul secondo e sul terzo: il primo movimento deve restare chiaro, perché lì si sente il valzer.',
    'up swing': 'Al tempo d\'uso un chord melody non regge: arrangia il brano lento, quasi come una '
                'ballad, e lascia a note singole i passaggi più veloci.',
}
CHORD_MELODY_SWING = ('Studialo lento ma in tempo: accordi sui tempi forti e sulle note lunghe, '
                      'note singole sulle crome.')


def longest_run(bars):
    """Numero massimo di battute consecutive con lo stesso accordo, da solo nella battuta."""
    best = run = 0
    prev = None
    for b in bars:
        cur = b['chords'][0][0].text() if len(b['chords']) == 1 else None
        run = run + 1 if cur is not None and cur == prev else (1 if cur else 0)
        prev = cur
        best = max(best, run)
    return best


def block_chordmelody(t, bars):
    """Metodo per il chord melody; con note al canto verificate, anche lo spartito dei voicing (ADR 0005)."""
    published = chord_melody_published(t)
    split = sum(len(b['chords']) > 1 for b in bars)
    run = longest_run(bars)
    rhythm = []
    if split:
        where = 'una battuta' if split == 1 else f'{split} battute'
        inside = 'a metà battuta' if all(len(b['chords']) == 1 or [n for _, n in b['chords']] == [2, 2] for b in bars) else 'dentro la battuta'
        rhythm.append(f"In {where} su {len(bars)} gli accordi cambiano {inside}: "
                      'lì scegli forme drop 2 o drop 3 vicine fra loro, per non spostare la mano.')
    if run >= 4:
        rhythm.append(f"Dove un accordo dura fino a {run} battute di fila, cambia voicing sotto le note "
                      'lunghe invece di ripetere la stessa forma.')
    riferimento = t.get('riferimento_tema', f"in {t['tonalita']}")
    steps = [
        f"Trova il tema {riferimento} sulle prime tre corde, all'ottava più acuta che ti è comoda: "
        'la melodia deve restare sempre sopra gli accordi.',
        ('Su ogni cambio di accordo suona il voicing dello spartito qui sotto: ha la nota del tema al '
         'canto ed è scelto per muovere la mano il meno possibile. Se una forma non ti è comoda, cercane '
         'un\'altra drop 2 o drop 3 con la stessa nota in cima, senza la settima al basso, senza '
         'stirare la mano su quattro tasti diversi e senza saltare corde fra le voci: si salta solo, come '
         'nel drop 3, la corda sopra il basso. Dove nessuna lo '
         'permette, lo spartito ripiega, in quest\'ordine, su close position, rootless, voicing per quarte, '
         'upper structure o una forma aperta con la terza al basso. Se nemmeno così c\'è una forma comoda, '
         'su un accordo maj7 con la fondamentale al canto suona la sesta al posto della settima; '
         'altrimenti porta la nota del tema un\'ottava sotto.' if published else
         'Su ogni cambio di accordo cerca un voicing drop 2 o drop 3 che abbia la nota del tema al canto e '
         'non la settima al basso. '
         'Se la nota del tema non è un suono dell\'accordo, è una tensione: la nona (o ♭9, ♯9) prende il '
         'posto della fondamentale, l\'undicesima o la tredicesima (o ♯11, ♭13) quello della quinta.'),
        'Fra un cambio e l\'altro suona le note del tema da sole, o con il solo basso sotto.',
    ]
    if rhythm:
        steps.append(' '.join(rhythm))
    steps.append(CHORD_MELODY_FEEL.get(t['feel'], CHORD_MELODY_SWING))
    first = t['sezioni'][0]
    n = len(first['battute'])
    target, pron = ((f"la prima sezione {first['nome']} ({n} battute)", 'suonala') if len(t['sezioni']) > 1
                    else (f"il primo chorus ({n} battute)", 'suonalo'))
    return (
        ('Il chord melody è il tema suonato da soli, con gli accordi sotto. La scheda propone un voicing '
           'per ogni cambio di accordo, senza ritmo e senza le note fra un cambio e l\'altro: '
           'l\'arrangiamento lo completi tu, partendo dal tema imparato a orecchio.\n\n' if published else
           'Il chord melody è il tema suonato da soli, con gli accordi sotto. La scheda non contiene né la '
           'melodia né un arrangiamento: lo costruisci tu, partendo dal tema imparato a orecchio, e resta '
           'un lavoro tuo.\n\n')
        + ("**Note al canto da verificare a orecchio.** Confronta la voce più acuta della tablatura "
           "con l’ascolto di riferimento.\n\n" if published and t.get('canto_verificato') is not True else '')
        + f"Il vocabolario è in `Voicing per il chord melody <{PRATICA_ACCORDI}#chord-melody-voicings>`__ "
        'negli Appunti di Pratica. L\'esempio '
        f"`Mettere tutto insieme: otto battute <{PRATICA_ACCORDI}#mettere-tutto-insieme-otto-battute>`__ "
        'mostra il procedimento su una progressione originale.\n\n'
        + '\n'.join(f'#. {s}' for s in steps)
        + (f"\n\n.. image:: ../_static/music/{t['slug']}-chord-melody.*\n   :width: 100%\n"
           f"   :alt: {t['titolo']}: un voicing per ogni cambio di accordo, con la nota del tema al canto"
           if published else '')
        + f"\n\n**Compito.** Arrangia {target}, con un accordo su ogni cambio, e {pron} senza base, "
        'lentamente e senza fermarti.'
        '\n\n**Verifica.** La nota più acuta di ogni accordo è sempre quella del tema? Chi ascolta '
        'riconosce il brano senza la base?'
    )


SKELETON = [
    ('identita', None), ('perche', 'Perché studiarlo'), ('storia', 'Storia e contesto'),
    ('ascolti', 'Ascolti guidati'), ('melodia', 'Imparare la melodia a orecchio'),
    ('forma', 'Mappa della forma'), ('armonia', 'Lettura armonica'),
    ('accompagnamento', 'Accompagnamento'), ('chordmelody', 'Chord melody'),
    ('guide', 'Linee per improvvisare'),
    ('base', 'Base per suonare'), ('piano', 'Piano di studio'), ('collegati', 'Brani collegati'),
]
GENERATED_IN_CARD = {'identita', 'ascolti', 'forma', 'accompagnamento', 'chordmelody', 'guide', 'base',
                     'collegati'}


def marker(name, body):
    return (f'.. BEGIN {name}: generato da scripts/generate_standards.py, non modificare a mano\n\n'
            f'{body}\n\n.. END {name}')


def skeleton(t):
    title = t['titolo']
    parts = [f".. _brano-{t['slug']}:\n\n{title}\n{'=' * len(title)}"]
    for key, heading in SKELETON:
        if key == 'chordmelody' and not has_chord_melody(t):
            continue
        section = f'{heading}\n{"-" * len(heading)}\n\n' if heading else ''
        if key in GENERATED_IN_CARD:
            section += marker(key, '')
        else:
            section += '*Da scrivere.*'
        parts.append(section)
    return '\n\n'.join(parts) + '\n'


def replace_block(text, name, body, path):
    pattern = re.compile(rf'(^\.\. BEGIN {name}:[^\n]*\n).*?(^\.\. END {name}$)', re.S | re.M)
    if len(pattern.findall(text)) != 1:
        raise ValueError(f'{path}: marcatori {name} assenti o ripetuti')
    return pattern.sub(lambda m: m[1] + '\n' + body + '\n\n' + m[2], text)


def update(path, blocks, create=None):
    text = path.read_text() if path.exists() else create
    new = text
    if 'tema' in blocks and '.. BEGIN tema:' not in text:
        heading = dict(SKELETON)['melodia']
        anchor = f'{heading}\n{"-" * len(heading)}\n\n'
        new = text.replace(anchor, anchor + marker('tema', '') + '\n\n', 1)
    elif 'tema' not in blocks and '.. BEGIN tema:' in text:
        new = re.sub(r'^\.\. BEGIN tema:.*?^\.\. END tema\n\n', '', text, flags=re.M | re.S)
    for name, body in blocks.items():
        new = replace_block(new, name, body, path)
    if new != text or not path.exists():
        path.write_text(new)


def sort_key(t):
    return t['titolo'].lower()


def family_block(tunes):
    if not tunes:
        return '*Le schede di questa famiglia sono in preparazione.*'
    rows = '\n'.join(f"   * - :doc:`brani/{t['slug']}`\n     - {t['forma']}\n     - {t['tonalita']}\n     - {t['livello']}"
                     for t in tunes)
    toc = '\n'.join(f"   brani/{t['slug']}" for t in tunes)
    return (f'.. list-table::\n   :header-rows: 1\n   :widths: 40 20 25 15\n\n'
            f'   * - Brano\n     - Forma\n     - Tonalità\n     - Livello\n{rows}\n\n'
            f'.. toctree::\n   :hidden:\n\n{toc}')


def grouped(tunes, key, title):
    groups = {}
    for t in sorted(tunes, key=sort_key):
        groups.setdefault(key(t), []).append(t)
    out = [f'{title}\n{"-" * len(title)}']
    for name in sorted(groups):
        out.append(f'**{name}**\n\n' + '\n'.join(f"- :doc:`brani/{t['slug']}`" for t in groups[name]))
    return '\n\n'.join(out)


def indexes_block(tunes):
    return '\n\n'.join([
        grouped(tunes, lambda t: t['forma'], 'Per forma'),
        grouped(tunes, lambda t: t['tonalita'], 'Per tonalità'),
        grouped(tunes, lambda t: t['feel'], 'Per tempo e feel'),
        grouped(tunes, lambda t: LEVELS[t['livello']], 'Per livello'),
    ])


def plans_block(tunes):
    out = []
    for level, title in LEVELS.items():
        chosen = sorted((t for t in tunes if t['livello'] == level), key=sort_key)
        items = '\n'.join(f"- :doc:`brani/{t['slug']}` — {t['forma']}, {t['feel']}" for t in chosen)
        out.append(f'{title}\n{"-" * len(title)}\n\n' + (items or '*Nessun brano ancora.*'))
    return '\n\n'.join(out)


def write_docs(tunes):
    by_slug = {t['slug']: t for t in tunes}
    for t in tunes:
        bars = bars_of(t)
        blocks = {
            'identita': block_identita(t),
            'ascolti': block_ascolti(t),
            'forma': block_forma(t, bars),
            'accompagnamento': block_media(t, 'shell', 'accompagnamento con shell',
                                           f"accompagnamento con shell a {t['bpm_studio']} BPM"),
            'chordmelody': block_chordmelody(t, bars),
            'guide': block_media(t, 'guide-tones', 'guide tones', f"guide tones a {t['bpm_studio']} BPM"),
            'base': block_base(t),
            'collegati': block_collegati(t, by_slug),
        }
        if t.get('tema_audio'):
            blocks['tema'] = block_tema(t)
        if not has_chord_melody(t):
            del blocks['chordmelody']
        update(DOCS / 'brani' / f"{t['slug']}.rst", blocks, create=skeleton(t))
    for family in FAMILIES:
        members = sorted((t for t in tunes if t['famiglia'] == family), key=sort_key)
        update(DOCS / f'{family}.rst', {'brani': family_block(members)})
    update(DOCS / '11-piani-di-studio.rst', {'piani': plans_block(tunes)})
    update(DOCS / '12-indici.rst', {'indici': indexes_block(tunes)})


def main():
    tunes = load_catalogue()
    stems = []
    for t in tunes:
        stems += write_sources(t)
    write_docs(tunes)
    print(f'{len(tunes)} brani, {len(stems)} sorgenti LilyPond.')
    print('Compila con: ./build-lilypond.sh ' + ' '.join(f'--source {s}' for s in stems))


if __name__ == '__main__':
    sys.exit(main())
