"""Verifica della TAB facoltativa per lo studio del tema a orecchio."""
import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'scripts'))
import generate_standards as g


class TabTemaTest(unittest.TestCase):
    def test_schede(self):
        for tune in g.load_catalogue():
            slug = tune['slug']
            with self.subTest(slug=slug):
                card = (g.DOCS / 'brani' / f'{slug}.rst').read_text()
                self.assertEqual(card.count('<details class="tema-tab">'), int(tune.get('tema_audio', False)))
                if not tune.get('tema_audio'):
                    continue
                self.assertLess(card.index(f'{slug}-tema.mp3'), card.index('<details class="tema-tab">'))
                self.assertLess(card.index('</details>'), card.index('Mappa della forma'))
                tab = tune['tab_tema']
                self.assertEqual(card.count('class="tema-misura"'),
                                 len(tab['battute']) + int('levare' in tab))
                self.assertEqual(card.count('class="tema-corde"'), card.count('class="tema-misura"'))

    def test_invalid(self):
        t = dict(slug='test', sezioni=[dict(nome='A', battute=['C6'])])
        for row in ('7:4', '0:2', '1:26', '~', '', '2:4 -', '2:3 ~'):
            with self.subTest(row=row), self.assertRaises(ValueError):
                g.block_tab_tema(dict(t, tab_tema=dict(battute=[row])))
        for tab in (dict(battute=[]), dict(battute=['1:2'], levare='1:4'),
                    dict(battute=['1:2'], sigle={'2': 'G7'})):
            with self.assertRaises(ValueError):
                g.block_tab_tema(dict(t, tab_tema=tab))
