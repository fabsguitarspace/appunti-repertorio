"""Verifica della pulsazione e dell'allineamento al primo battere."""
import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "scripts"))
from prepare_tema import RATE, count_in


class CountInTest(unittest.TestCase):
    def test_pulsazione(self):
        for beats, bpm, pickup in [(3, 90, 0), (4, 120, 0), (4, 70, 1), (4, 60, 3), (4, 132, 4)]:
            with self.subTest(beats=beats, bpm=bpm, pickup=pickup):
                signal, start = count_in(beats, bpm, pickup)
                step = RATE * 60 / bpm
                count = beats * (2 if pickup else 1)
                self.assertEqual(len(signal), round(step * count))
                self.assertGreaterEqual(start, round(step * beats))
                self.assertAlmostEqual(start + pickup * step, len(signal), delta=1)
                peaks = []
                for i in range(count):
                    begin = round(i * step)
                    end = round((i+1) * step)
                    peaks.append(max(map(abs, signal[begin:begin+RATE//50])))
                    self.assertGreater(peaks[-1], 2000)
                    self.assertFalse(any(signal[begin+RATE//10:end]))
                self.assertGreater(peaks[0], max(peaks[1:]))
                if pickup:
                    self.assertLess(max(peaks[beats:]), min(peaks[:beats]))

    def test_levare_fuori_battuta(self):
        for pickup in (-1, 5):
            with self.assertRaises(ValueError):
                count_in(4, 90, pickup)
