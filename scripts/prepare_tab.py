"""Ricava la TAB dalla traccia monofonica del tema usata per gli MP3 (MIDI locale)."""
import argparse
from pathlib import Path

import mido
from generate_standards import OPEN, load_catalogue, meter


def fingering(notes):
    """Minimizza gli spostamenti di posizione, con una finestra di quattro tasti."""
    states = {(5, 2): (0, [])}
    for note in notes:
        choices = {}
        for string, base in OPEN.items():
            fret = note - base
            if not 1 <= fret <= 17:
                continue
            for pos in range(max(1, fret - 3), fret + 1):
                def cost(entry):
                    (old_pos, old_string), (total, path) = entry
                    change = abs(old_string - string)
                    shift = abs(pos - old_pos)
                    return (total + shift + (1.5 if shift else 0)
                            + .22 * change + .45 * max(0, change - 1)
                            + .08 * abs(6 - pos) + .1 * max(0, string - 3))
                best = min(states.items(), key=cost)
                choices[pos, string] = cost(best), best[1][1] + [(string, fret)]
        if not choices:
            raise ValueError(f'Nota fuori estensione: {note}')
        states = choices
    return min(states.values())[1]


def read_voice(path):
    midi = mido.MidiFile(path)
    notes = []
    tick = 0
    active = None
    for msg in midi.tracks[0]:
        tick += msg.time
        if msg.type not in ('note_on', 'note_off'):
            continue
        if msg.type == 'note_on' and msg.velocity:
            if active is not None:
                raise ValueError('La prima traccia deve contenere il solo canto')
            active = (tick, msg.note)
        else:
            if active is None or active[1] != msg.note:
                raise ValueError('Fine nota senza attacco corrispondente')
            notes.append((active[0], tick, msg.note))
            active = None
    if not notes or active is not None:
        raise ValueError('Traccia vuota o incompleta')
    return midi.ticks_per_beat, notes


def tab_bars(tune, path, count):
    ticks, events = read_voice(path)
    pickup = tune.get('tema_levare', 0) * ticks
    length = meter(tune) * ticks
    bars = [[] for _ in range(count)]
    lead = []
    positions = fingering([pitch for _, _, pitch in events])
    for (start, end, _), (string, fret) in zip(events, positions):
        bar = (start - pickup) // length
        if not -1 <= bar < count or end > pickup + count * length:
            raise ValueError('Verificare il numero di battute e la levare')
        target = lead if bar < 0 else bars[bar]
        target.append(f'{string}:{fret}')
        for following in range(bar + 1, (end - 1 - pickup) // length + 1):
            bars[following].append('~')
    return ' '.join(lead), [' '.join(b) or '-' for b in bars]


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('slug')
    parser.add_argument('midi', type=Path)
    parser.add_argument('--bars', type=int, help='Numero di battute effettive, inclusa la coda')
    args = parser.parse_args()
    tune = {t['slug']: t for t in load_catalogue()}[args.slug]
    count = args.bars or sum(len(s['battute']) for s in tune['sezioni'])
    lead, bars = tab_bars(tune, args.midi, count)
    print('[tab_tema]')
    if lead:
        print(f'levare = "{lead}"')
    print('battute = [')
    for i in range(0, len(bars), 4):
        print('    ' + ', '.join(f'"{b}"' for b in bars[i:i+4]) + ',')
    print(']')
