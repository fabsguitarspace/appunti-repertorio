"""Durate dei cambi ravvicinati nelle griglie in quattro."""
import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'scripts'))
import generate_standards as g


class MovimentiTest(unittest.TestCase):
    def test_esposizione(self):
        song = next(t for t in g.load_catalogue() if t['slug'] == 'the-christmas-song')
        bars = g.bars_of(song)
        lengths = [[beats for _, beats in bar['chords']] for bar in bars]
        self.assertEqual(list(map(sum, lengths)), [4] * 32)
        self.assertEqual(lengths[1], [2, 1, 1])
        self.assertEqual(lengths[3], [1, 1, 2])
        for i in (14, 30):
            self.assertEqual(lengths[i], [1] * 4)
        self.assertEqual(len(g.canto_of(song)), len(g.flat_chords(bars)))

    def test_durate_errate(self):
        for beats in ([2, 2], [1, 1, 1], [0, 2, 2], [1.5, 1.5, 1]):
            section = dict(nome='A', battute=['Am7 Gm7 C7'], movimenti={'1': beats})
            with self.subTest(beats=beats), self.assertRaises(ValueError):
                g.bars_of(dict(slug='test', sezioni=[section]))
