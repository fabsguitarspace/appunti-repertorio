"""Completezza e stabilità del controllo editoriale, senza voto qualitativo."""
import json
import sys
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts"))
import audit_repertorio  # noqa: E402
import generate_standards  # noqa: E402


class AuditEditorialeTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.report = audit_repertorio.audit(ROOT)

    def test_tutte_le_schede_del_catalogo_sono_in_matrice(self):
        slugs = {p.stem for p in (ROOT / "data/brani").glob("*.toml")}
        self.assertEqual({row["slug"] for row in self.report["matrix"]}, slugs)
        self.assertEqual(self.report["summary"]["catalog_entries"], len(slugs))
        self.assertEqual(self.report["summary"]["sheets_found"], len(slugs))

    def test_rubrica_copre_i_requisiti_editoriali(self):
        expected = {
            "struttura", "contenuti_narrativi", "fonti_storia", "ascolti", "rimando_teoria", "rimando_pratica",
            "chord_melody", "risorse", "brani_collegati",
        }
        for row in self.report["matrix"]:
            self.assertTrue(expected <= set(row["criteria"]), row["slug"])

    def test_lacune_hanno_evidenza_azione_e_priorita(self):
        for finding in self.report["findings"]:
            self.assertIn(finding["priority"], {"P1", "P2", "P3"})
            self.assertTrue(finding["file"])
            self.assertGreaterEqual(finding["line"], 1)
            self.assertTrue(finding["evidence"])
            self.assertTrue(finding["action"])

    def test_report_deterministico_e_senza_punteggi(self):
        again = audit_repertorio.audit(ROOT)
        self.assertEqual(json.dumps(self.report, sort_keys=True), json.dumps(again, sort_keys=True))
        self.assertNotIn("score", json.dumps(self.report, ensure_ascii=False).lower())
        self.assertNotIn("voto", json.dumps(self.report, ensure_ascii=False).lower())

    def test_intestazioni_coerenti_con_il_generatore(self):
        expected = [heading for _, heading in generate_standards.SKELETON if heading]
        for row in self.report["matrix"]:
            text = (ROOT / "src/docs/brani" / f"{row['slug']}.rst").read_text(encoding="utf-8")
            _, headings = audit_repertorio.rst_sections(text)
            titles = [title for title, _ in headings]
            tune = next(t for t in generate_standards.load_catalogue() if t["slug"] == row["slug"])
            current_expected = expected if generate_standards.has_chord_melody(tune) else [h for h in expected if h != "Chord melody"]
            self.assertEqual(titles, current_expected, row["slug"])

    def test_prosa_rileva_vuoti_e_segnaposto_senza_valutare_la_qualita(self):
        self.assertFalse(audit_repertorio.meaningful_prose("\n   \n"))
        self.assertFalse(audit_repertorio.meaningful_prose("*Da scrivere.*"))
        self.assertFalse(audit_repertorio.meaningful_prose("TODO"))
        self.assertTrue(audit_repertorio.meaningful_prose("Canta la frase, poi ripetila senza registrazione."))

    def test_report_versionati_corrispondono_alle_fonti(self):
        md = audit_repertorio.render_markdown(self.report)
        json_text = json.dumps(self.report, ensure_ascii=False, indent=2) + "\n"
        self.assertEqual(audit_repertorio.REPORT_MD.read_text(encoding="utf-8"), md)
        self.assertEqual(audit_repertorio.REPORT_JSON.read_text(encoding="utf-8"), json_text)


if __name__ == "__main__":
    unittest.main()
