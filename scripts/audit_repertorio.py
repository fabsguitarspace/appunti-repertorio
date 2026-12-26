#!/usr/bin/env python3
"""Audit editoriale ripetibile delle schede di repertorio.

L'audit controlla solo evidenze osservabili: non assegna punteggi e non giudica
correttezza, utilità o specificità musicale, che richiedono una revisione umana.

Uso:
    python3 scripts/audit_repertorio.py          # aggiorna i report versionati
    python3 scripts/audit_repertorio.py --check  # verifica che siano aggiornati
"""
from __future__ import annotations

import argparse
import json
import re
import sys
import tomllib
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts"))
import generate_standards as generator  # noqa: E402

REPORT_DIR = ROOT / "Docs/editorial"
REPORT_MD = REPORT_DIR / "audit-corrente.md"
REPORT_JSON = REPORT_DIR / "audit-corrente.json"

PRIORITY_ORDER = {"P1": 0, "P2": 1, "P3": 2}
THEORY_HOST = "appunti-di-teoria-e-armonia-per-chitarra-jazz"
PRACTICE_HOST = "appunti-pratica-per-chitarra-jazz"
EXCEPTION_FIELD = "chord_melody_escluso_motivo"
GENERATED_BLOCKS = {"identita", "ascolti", "forma", "accompagnamento", "guide", "base", "collegati"}

RULE_TITLES = {
    "STRUTTURA": "Struttura o risorse obbligatorie non coerenti",
    "CONTENUTO-ASSENTE": "Sezione narrativa vuota o ancora segnaposto",
    "STORIA-FONTI": "Contesto storico senza fonte citata nella sezione",
    "ASCOLTI": "Ascolti guidati sotto il minimo editoriale",
    "RIMANDO-TEORIA": "Manca un rimando esplicito agli Appunti di Teoria",
    "RIMANDO-PRATICA": "Manca un rimando esplicito agli Appunti di Pratica",
    "ECCEZIONE-CHORD-MELODY": "Esclusione del chord melody senza motivazione specifica",
    "COLLEGATI": "Brano collegato senza motivazione musicale",
}


def rst_sections(text: str) -> tuple[list[tuple[str, int, str]], list[tuple[str, int]]]:
    """Return section (heading, one-based line, body) and every hyphen heading."""
    lines = text.splitlines()
    all_headings: list[tuple[str, int]] = []
    for i, (heading, underline) in enumerate(zip(lines, lines[1:])):
        marker = underline.strip()
        if heading.strip() and len(marker) >= 3 and set(marker) == {"-"}:
            all_headings.append((heading.strip(), i))
    sections = []
    for pos, (heading, index) in enumerate(all_headings):
        start = index + 2
        end = all_headings[pos + 1][1] if pos + 1 < len(all_headings) else len(lines)
        sections.append((heading, index + 1, "\n".join(lines[start:end])))
    return sections, all_headings


def line_for(text: str, pattern: str, default: int = 1) -> int:
    for number, line in enumerate(text.splitlines(), 1):
        if re.search(pattern, line, re.I):
            return number
    return default


def snippet(text: str, number: int, limit: int = 180) -> str:
    lines = text.splitlines()
    if not 1 <= number <= len(lines):
        return ""
    return " ".join(lines[number - 1].strip().split())[:limit]


def meaningful_prose(body: str) -> bool:
    """Detect only empty sections and explicit drafting placeholders, not prose quality."""
    body = re.sub(r"(?ms)^\.\. BEGIN [^\n]*\n.*?^\.\. END [^\n]*$", "", body)
    body = re.sub(r"(?m)^[ \t]*\.\..*$", "", body)
    body = re.sub(r"(?i)\*?\s*(?:da scrivere|todo|tbd)\s*\.?\s*\*?", "", body)
    return bool(re.search(r"[A-Za-zÀ-ÿ0-9]", body))


def has_exception(tune: dict, criterion: str) -> str | None:
    exceptions = tune.get("eccezioni_editoriali", [])
    if not isinstance(exceptions, list):
        return None
    for exception in exceptions:
        if not isinstance(exception, dict):
            continue
        if exception.get("criterio") == criterion and str(exception.get("motivo", "")).strip():
            return str(exception["motivo"]).strip()
    return None


def audit(root: Path = ROOT) -> dict:
    data_dir = root / "data/brani"
    docs_dir = root / "src/docs"
    sheet_dir = docs_dir / "brani"
    tunes: dict[str, dict] = {}
    catalog_files = sorted(data_dir.glob("*.toml"))
    for path in catalog_files:
        tune = tomllib.loads(path.read_text(encoding="utf-8"))
        tunes[tune.get("slug", path.stem)] = tune

    catalog_slugs = set(tunes)
    sheet_paths = {path.stem: path for path in sheet_dir.glob("*.rst") if path.is_file()}
    findings: list[dict] = []
    matrix: list[dict] = []

    def add(rule: str, priority: str, slug: str, file: str, line: int, evidence: str, action: str) -> None:
        findings.append({
            "id": f"{rule}:{slug}", "rule": rule, "title": RULE_TITLES[rule],
            "priority": priority, "slug": slug, "file": file, "line": line,
            "evidence": evidence, "action": action,
        })

    # Catalog entries without sheets and orphan sheets are release-blocking.
    for slug in sorted(catalog_slugs - set(sheet_paths)):
        add("STRUTTURA", "P1", slug, f"data/brani/{slug}.toml", 1,
            "Scheda RST non trovata in src/docs/brani/.", "Aggiungere la scheda seguendo il generatore e il modello editoriale.")
    for slug in sorted(set(sheet_paths) - catalog_slugs):
        add("STRUTTURA", "P1", slug, f"src/docs/brani/{slug}.rst", 1,
            "Scheda RST senza corrispondente file in data/brani/.", "Aggiungere la voce al catalogo o rimuovere la scheda orfana.")

    for slug in sorted(catalog_slugs):
        tune = tunes[slug]
        toml_path = data_dir / f"{slug}.toml"
        card_path = sheet_paths.get(slug)
        toml_text = toml_path.read_text(encoding="utf-8")
        if card_path is None:
            matrix.append({"slug": slug, "title": tune.get("titolo", slug), "criteria": {"struttura": "lacuna"}})
            continue
        card = card_path.read_text(encoding="utf-8")
        sections, all_headings = rst_sections(card)
        section_map = {name: (number, body) for name, number, body in sections}
        notes: dict[str, str] = {}
        expected = [heading for _, heading in generator.SKELETON if heading]
        if tune.get("chord_melody", True) is False:
            expected = [heading for heading in expected if heading != "Chord melody"]
        actual = [name for name, _ in all_headings]
        criteria = {
            "struttura": "conforme",
            "contenuti_narrativi": "conforme",
            "fonti_storia": "conforme",
            "ascolti": "conforme",
            "rimando_teoria": "conforme",
            "rimando_pratica": "conforme",
            "chord_melody": "da verificare" if tune.get("chord_melody", True) is not False else "eccezione da motivare",
            "risorse": "conforme",
            "brani_collegati": "conforme",
        }

        if actual != expected:
            criteria["struttura"] = "lacuna"
            line = all_headings[0][1] + 1 if all_headings else 1
            add("STRUTTURA", "P1", slug, f"src/docs/brani/{slug}.rst", line,
                f"Sezioni rilevate: {', '.join(actual) or 'nessuna'}; attese: {', '.join(expected)}.",
                "Ripristinare intestazioni e ordine definiti dal modello e dal generatore.")
        expected_title = tune.get("titolo", slug)
        rst_title = next((line.strip() for line in card.splitlines()[1:4] if line.strip() and not line.startswith("..")), "")
        if rst_title != expected_title:
            criteria["struttura"] = "lacuna"
            add("STRUTTURA", "P1", slug, f"src/docs/brani/{slug}.rst", 1,
                f"Titolo catalogo «{expected_title}»; titolo RST rilevato «{rst_title or 'assente'}».",
                "Allineare l'intestazione RST al titolo del catalogo.")

        # Required source blocks must remain replaceable by scripts/generate_standards.py.
        generated = set(GENERATED_BLOCKS)
        if tune.get("chord_melody", True) is not False:
            generated.add("chordmelody")
        for name in sorted(generated):
            begins = list(re.finditer(rf"(?m)^\.\. BEGIN {re.escape(name)}:", card))
            ends = list(re.finditer(rf"(?m)^\.\. END {re.escape(name)}$", card))
            if len(begins) != 1 or len(ends) != 1 or begins and ends and begins[0].start() >= ends[0].start():
                criteria["struttura"] = "lacuna"
                add("STRUTTURA", "P1", slug, f"src/docs/brani/{slug}.rst", 1,
                    f"Marcatori generati {name}: {len(begins)} BEGIN, {len(ends)} END.",
                    "Ripristinare una sola coppia di marcatori nel blocco generato.")
            elif not card[card.find("\n", begins[0].start()) + 1:ends[0].start()].strip():
                criteria["struttura"] = "lacuna"
                add("STRUTTURA", "P1", slug, f"src/docs/brani/{slug}.rst", card.count("\n", 0, begins[0].start()) + 1,
                    f"Il blocco generato {name} è vuoto.",
                    "Rigenerare il blocco dal catalogo con scripts/generate_standards.py.")

        manual_sections = (
            "Perché studiarlo", "Storia e contesto", "Imparare la melodia a orecchio",
            "Lettura armonica", "Accompagnamento", "Linee per improvvisare", "Base per suonare", "Piano di studio",
        )
        empty_sections = [name for name in manual_sections
                          if name in section_map and not meaningful_prose(section_map[name][1])]
        if empty_sections:
            criteria["contenuti_narrativi"] = "lacuna"
            for name in empty_sections:
                number = section_map[name][0]
                add("CONTENUTO-ASSENTE", "P2", slug, f"src/docs/brani/{slug}.rst", number,
                    f"La sezione «{name}» non contiene prosa redazionale rilevabile o contiene solo un segnaposto.",
                    "Aggiungere contenuto specifico oppure documentare un'eccezione motivata.")

        # Source links belong in the historical/context section, not in listening links elsewhere.
        history = section_map.get("Storia e contesto")
        if not history:
            criteria["fonti_storia"] = "lacuna"
        else:
            history_line, history_body = history
            urls = re.findall(r"https?://[^\s>`]+", history_body)
            source_labels = re.findall(r"(?im)^\s*(?:fonti|fonti consultate|riferimenti)\s*:", history_body)
            if not urls and not source_labels:
                criteria["fonti_storia"] = "lacuna"
                line = history_line + 2
                for offset, text_line in enumerate(history_body.splitlines()):
                    if text_line.strip() and not text_line.lstrip().startswith(".."):
                        line = history_line + 2 + offset
                        break
                add("STORIA-FONTI", "P2", slug, f"src/docs/brani/{slug}.rst", line,
                    f"Storia e contesto: nessun collegamento o blocco Fonti rilevato. Testo: «{snippet(card, line)}».",
                    "Aggiungere una fonte pertinente e verificabile alle affermazioni storiche oppure una nota di eccezione motivata.")

        listens = tune.get("ascolti", [])
        roles = Counter(item.get("ruolo") for item in listens)
        bad_tasks = [item.get("artista", "ascolto senza artista") for item in listens if not str(item.get("compito", "")).strip()]
        missing_roles = [role for role in ("riferimento", "chitarra") if not roles[role]]
        if len(listens) < 2 or missing_roles or bad_tasks:
            criteria["ascolti"] = "lacuna"
            line = line_for(toml_text, r"\[\[ascolti\]\]")
            details = []
            if len(listens) < 2:
                details.append(f"{len(listens)} ascolti; richiesti almeno 2")
            if missing_roles:
                details.append("ruoli mancanti: " + ", ".join(missing_roles))
            if bad_tasks:
                details.append("compito mancante: " + ", ".join(bad_tasks))
            add("ASCOLTI", "P2", slug, f"data/brani/{slug}.toml", line,
                "; ".join(details), "Completare i riferimenti di ascolto e associare a ciascuno un compito concreto.")

        for criterion, host, key in (("RIMANDO-TEORIA", THEORY_HOST, "rimando_teoria"),
                                     ("RIMANDO-PRATICA", PRACTICE_HOST, "rimando_pratica")):
            count = len(re.findall(re.escape(host), card, re.I))
            exception_key = "rimando-teoria" if key == "rimando_teoria" else "rimando-pratica"
            exception = has_exception(tune, exception_key)
            if count == 0:
                if exception:
                    criteria[key] = "eccezione motivata"
                else:
                    criteria[key] = "lacuna"
                    heading = "Lettura armonica" if key == "rimando_teoria" else "Accompagnamento"
                    line = section_map.get(heading, (1, ""))[0]
                    add(criterion, "P2", slug, f"src/docs/brani/{slug}.rst", line,
                        f"Nessun URL al dominio {host} rilevato nella scheda.",
                        "Inserire un rimando puntuale al volume oppure registrare in eccezioni_editoriali una motivazione per l'assenza.")
            notes[key] = exception or (f"{count} rimando/i rilevato/i" if count else "")

        if tune.get("chord_melody", True) is False:
            motive = str(tune.get(EXCEPTION_FIELD, "")).strip()
            if motive:
                criteria["chord_melody"] = "eccezione motivata"
                notes["chord_melody"] = motive
            else:
                criteria["chord_melody"] = "eccezione da motivare"
                line = line_for(toml_text, r"^\s*chord_melody\s*=\s*false\b")
                add("ECCEZIONE-CHORD-MELODY", "P2", slug, f"data/brani/{slug}.toml", line,
                    f"chord_melody = false; manca il campo {EXCEPTION_FIELD}.",
                    "Motivare in modo specifico l'esclusione, senza aggiungere un arrangiamento non verificato.")

        related = tune.get("collegati", [])
        invalid_related = [entry.get("slug", "?") for entry in related if not str(entry.get("motivo", "")).strip()]
        if not related or invalid_related:
            criteria["brani_collegati"] = "lacuna"
            line = line_for(toml_text, r"\[\[collegati\]\]")
            add("COLLEGATI", "P2", slug, f"data/brani/{slug}.toml", line,
                ("nessun brano collegato" if not related else "motivazione mancante per: " + ", ".join(invalid_related)),
                "Collegare solo brani con un rapporto musicale/didattico esplicitato, oppure documentare un'eccezione.")

        required_assets = {
            "griglia": ("griglia.svg",),
            "accompagnamento": ("shell.svg", "shell.mp3"),
            "guide tones": ("guide-tones.svg", "guide-tones.mp3"),
            "base studio": ("base-studio.mp3",),
            "base uso": ("base.mp3",),
        }
        try:
            published_cm = generator.chord_melody_published(tune)
        except (KeyError, ValueError) as error:
            published_cm = False
            add("STRUTTURA", "P1", slug, f"data/brani/{slug}.toml", 1,
                f"Dati chord melody non validabili dal generatore: {error}.",
                "Correggere il catalogo secondo ADR 0005 e il generatore.")
        if tune.get("chord_melody", True) is not False and published_cm:
            criteria["chord_melody"] = "partitura pubblicata"
        elif tune.get("chord_melody", True) is not False:
            criteria["chord_melody"] = "metodo senza partitura"
        if tune.get("tema_audio"):
            required_assets["tema con accordi"] = ("tema-studio.mp3", "tema.mp3")
        if published_cm:
            required_assets["chord melody"] = ("chord-melody.svg",)
        missing_assets = []
        music_dir = docs_dir / "_static/music"
        for label, suffixes in required_assets.items():
            for suffix in suffixes:
                path = music_dir / f"{slug}-{suffix}"
                if not path.is_file() or path.stat().st_size == 0:
                    missing_assets.append(f"{label}: {path.relative_to(root).as_posix()}")
        if missing_assets:
            criteria["risorse"] = "lacuna"
            add("STRUTTURA", "P1", slug, f"src/docs/brani/{slug}.rst", 1,
                "Risorse mancanti o vuote: " + "; ".join(missing_assets),
                "Generare e verificare gli output musicali richiesti dal catalogo.")

        matrix.append({
            "slug": slug,
            "title": tune.get("titolo", slug),
            "family": tune.get("famiglia", ""),
            "difficulty_level": tune.get("livello"),
            "criteria": criteria,
            "evidence": {
                "historical_source_links": len(re.findall(r"https?://[^\s>`]+", history[1])) if history else 0,
                "reference_listenings": roles["riferimento"],
                "guitar_listenings": roles["chitarra"],
                "theory_links": len(re.findall(re.escape(THEORY_HOST), card, re.I)),
                "practice_links": len(re.findall(re.escape(PRACTICE_HOST), card, re.I)),
                "related_titles": len(related),
                "notes": notes,
            },
        })

    findings.sort(key=lambda item: (PRIORITY_ORDER[item["priority"]], item["rule"], item["slug"], item["line"]))
    summary = {
        "catalog_entries": len(catalog_slugs),
        "sheets_found": len(sheet_paths),
        "findings_total": len(findings),
        "findings_by_priority": {priority: sum(f["priority"] == priority for f in findings) for priority in PRIORITY_ORDER},
        "findings_by_rule": dict(sorted(Counter(f["rule"] for f in findings).items())),
    }
    return {"schema_version": 1, "summary": summary, "matrix": matrix, "findings": findings}


def render_markdown(report: dict) -> str:
    summary = report["summary"]
    out = [
        "# Audit editoriale corrente — Appunti di Repertorio", "",
        "Generato in modo deterministico da `scripts/audit_repertorio.py`. Il report registra evidenze osservabili; non assegna punteggi e non certifica la correttezza o la qualità musicale.", "",
        f"Schede nel catalogo: **{summary['catalog_entries']}** · schede RST: **{summary['sheets_found']}** · lacune rilevate: **{summary['findings_total']}**.", "",
        "## Matrice comparativa", "",
        "`OK` = evidenza oggettiva presente · `LACUNA` = requisito osservabile mancante · `ECCEZIONE` = deroga dichiarata con motivazione · `DA MOTIVARE` = deroga dichiarata senza motivazione specifica.", "",
        "| Brano | Struttura | Prosa | Fonti storia | Ascolti | Teoria | Pratica | Chord melody | Risorse | Collegati |",
        "|---|---|---|---|---|---|---|---|---|---|",
    ]
    keys = ["struttura", "contenuti_narrativi", "fonti_storia", "ascolti", "rimando_teoria", "rimando_pratica", "chord_melody", "risorse", "brani_collegati"]
    labels = {
        "conforme": "OK", "partitura pubblicata": "PUBBLICATA",
        "metodo senza partitura": "SOLO METODO",
        "eccezione motivata": "ECCEZIONE", "eccezione da motivare": "DA MOTIVARE", "lacuna": "LACUNA",
    }
    for row in report["matrix"]:
        criteria = row["criteria"]
        cells = [labels.get(criteria.get(key, "lacuna"), criteria.get(key, "—").upper()) for key in keys]
        out.append(f"| {row['title']} | " + " | ".join(cells) + " |")
    out += ["", "## Lacune e priorità", ""]
    if not report["findings"]:
        out.append("Nessuna lacuna deterministica rilevata.")
    else:
        for priority in ("P1", "P2", "P3"):
            group = [finding for finding in report["findings"] if finding["priority"] == priority]
            if not group:
                continue
            title = {"P1": "P1 — blocca struttura o build", "P2": "P2 — da completare per il contratto editoriale", "P3": "P3 — miglioramento raccomandato"}[priority]
            out += [f"### {title}", ""]
            for finding in group:
                out += [
                    f"- **{finding['slug']} · {finding['title']}** — `{finding['file']}:{finding['line']}`.",
                    f"  Evidenza: {finding['evidence']}",
                    f"  Azione: {finding['action']}",
                ]
            out.append("")
    out += [
        "## Limiti dell'audit", "",
        "Il controllo non valuta correttezza armonica o storica, qualità delle fonti, suonabilità, specificità didattica, qualità dell'audio, né se l'esercizio produca davvero l'apprendimento previsto. Le sezioni che passano il controllo strutturale richiedono comunque una revisione musicale indipendente secondo `Docs/editorial/istruzioni-revisore-ai.md`.", "",
        "Le priorità ordinano le lacune secondo il contratto: P1 riguarda struttura, catalogo o risorse necessarie alla build; P2 riguarda requisiti editoriali osservabili. Non sono voti né misure di qualità.", "",
    ]
    return "\n".join(out)


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true", help="fallisce se i report versionati non sono aggiornati")
    args = parser.parse_args(argv)
    report = audit()
    markdown = render_markdown(report)
    json_text = json.dumps(report, ensure_ascii=False, indent=2) + "\n"
    expected = {REPORT_MD: markdown, REPORT_JSON: json_text}
    stale = [path for path, content in expected.items() if not path.is_file() or path.read_text(encoding="utf-8") != content]
    if args.check:
        if stale:
            for path in stale:
                print(f"Report non aggiornato: {path.relative_to(ROOT)}")
            print("Esegui python3 scripts/audit_repertorio.py e includi i report aggiornati.")
            return 1
    else:
        REPORT_DIR.mkdir(parents=True, exist_ok=True)
        for path, content in expected.items():
            path.write_text(content, encoding="utf-8", newline="\n")
    print(f"Audit: {report['summary']['catalog_entries']} schede, {report['summary']['findings_total']} lacune; "
          f"P1 {report['summary']['findings_by_priority']['P1']}, "
          f"P2 {report['summary']['findings_by_priority']['P2']}, "
          f"P3 {report['summary']['findings_by_priority']['P3']}.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
