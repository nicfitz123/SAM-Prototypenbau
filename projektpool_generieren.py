"""Generate the alternative project-pool documentation from the Excel workbook."""

from __future__ import annotations

import argparse
import html
import re
import zipfile
from pathlib import Path
from xml.etree import ElementTree as ET


NS = {
    "main": "http://schemas.openxmlformats.org/spreadsheetml/2006/main",
    "rel": "http://schemas.openxmlformats.org/officeDocument/2006/relationships",
    "pkgrel": "http://schemas.openxmlformats.org/package/2006/relationships",
}


def clean(value: object) -> str:
    return "" if value is None else str(value).strip()


def column_number(reference: str) -> int:
    letters = re.match(r"[A-Z]+", reference.upper()).group(0)
    number = 0
    for letter in letters:
        number = number * 26 + ord(letter) - ord("A") + 1
    return number


def read_workbook(path: Path) -> dict[str, list[dict[str, str]]]:
    with zipfile.ZipFile(path) as archive:
        shared: list[str] = []
        if "xl/sharedStrings.xml" in archive.namelist():
            root = ET.fromstring(archive.read("xl/sharedStrings.xml"))
            for item in root.findall("main:si", NS):
                shared.append("".join(t.text or "" for t in item.findall(".//main:t", NS)))

        workbook = ET.fromstring(archive.read("xl/workbook.xml"))
        relationships = ET.fromstring(archive.read("xl/_rels/workbook.xml.rels"))
        targets = {
            item.attrib["Id"]: item.attrib["Target"]
            for item in relationships.findall("pkgrel:Relationship", NS)
        }
        sheets: dict[str, list[dict[str, str]]] = {}
        for sheet in workbook.findall(".//main:sheets/main:sheet", NS):
            name = sheet.attrib["name"]
            target = targets[sheet.attrib[f"{{{NS['rel']}}}id"]]
            target = target.lstrip("/")
            if not target.startswith("xl/"):
                target = f"xl/{target}"
            root = ET.fromstring(archive.read(target))
            rows: list[dict[str, str]] = []
            header: dict[int, str] = {}
            for row in root.findall(".//main:sheetData/main:row", NS):
                values: dict[int, str] = {}
                for cell in row.findall("main:c", NS):
                    index = column_number(cell.attrib["r"])
                    inline = cell.find("main:is/main:t", NS)
                    value = cell.find("main:v", NS)
                    text = inline.text if inline is not None else (value.text if value is not None else "")
                    if cell.attrib.get("t") == "s" and text:
                        text = shared[int(text)]
                    values[index] = clean(text)
                if row.attrib.get("r") == "1":
                    header = values
                    continue
                if not values or not header:
                    continue
                item = {header[index]: value for index, value in values.items() if index in header}
                if item.get("Projekt") and not item["Projekt"].lower().startswith("summe"):
                    rows.append(item)
            sheets[name] = rows
        return sheets


def md(value: str) -> str:
    return value.replace("|", "\\|").replace("\n", " ").strip()


def project_block(project: dict[str, str]) -> str:
    fields = [
        ("Jahrgang", project.get("Jahrgang", "")),
        ("Status", project.get("Status", "")),
        ("Auswahl", project.get("Auswahl", "")),
        ("Sozialform", project.get("Sozialform", "")),
        ("Dauer", f"{project.get('Dauer (UE)', '')} UE / {project.get('Dauer (Wochen)', '')} Wochen"),
        ("Zielprodukt", project.get("Zielprodukt", "")),
        ("Kurzbeschreibung", project.get("Kurzbeschreibung", "")),
        ("Lernziele", project.get("Lernziele", "")),
        ("Technische Inhalte", project.get("Technische Inhalte", "")),
        ("Lehrplanbereich", project.get("Lehrplanbereich", "")),
        ("Theoriebezug", project.get("Theoriebezug", "")),
        ("Voraussetzungen", project.get("Voraussetzungen", "")),
        ("Moegliche Erweiterungen", project.get("Moegliche Erweiterungen", "")),
        ("Leistungsnachweis", project.get("Leistungsnachweis", "")),
        ("Schwierigkeitsgrad", project.get("Schwierigkeitsgrad", "")),
        ("Geraete", project.get("Geraete", "")),
        ("Materialkosten", f"{project.get('Materialkosten (MDL)', '')} MDL"),
        ("Hinweise", project.get("Hinweis", "")),
        ("Sicherheit und Organisation", project.get("Sicherheits- und Organisationshinweise", "")),
    ]
    lines = [f"### {md(project.get('ID', ''))} {md(project.get('Projekt', ''))}", ""]
    lines.extend(f"**{label}:** {md(value)}  " for label, value in fields if value)
    return "\n".join(lines) + "\n"


def lead_subject(project: dict[str, str]) -> str:
    theory = project.get("Theoriebezug", "")
    area = project.get("Lehrplanbereich", "")
    subjects = []
    if "HWE" in theory or "Baugruppe" in area or "Leiterplatte" in area or "SMD" in area:
        subjects.append("Hardwareentwicklung")
    if "MTR" in theory or any(word in project.get("Projekt", "").lower() for word in ("mess", "monitor", "waage", "ampel")):
        subjects.append("Messtechnik")
    if "FST" in theory or any(word in project.get("Projekt", "").lower() for word in ("raspberry", "datenbank", "rfid", "netzwerk")):
        subjects.append("Fachspezifische Softwaretechnik")
    if "Digital" in area or "Logik" in project.get("Projekt", ""):
        subjects.append("Digitale Systeme")
    return "Prototypenbau" if not subjects else "Prototypenbau + " + " + ".join(dict.fromkeys(subjects))


def competence_row(project: dict[str, str]) -> str:
    name = project.get("Projekt", "")
    product = project.get("Zielprodukt", "")
    technical = project.get("Technische Inhalte", "")
    theory = project.get("Theoriebezug", "")
    area = project.get("Lehrplanbereich", "")
    prototype = f"{product}; Aufbau, Inbetriebnahme und Dokumentation"
    hardware = technical if any(word in area for word in ("Baugruppe", "Leiterplatte", "Mechanik", "Kunststoff", "SMD", "Verbindung")) else "fachliche Grundlagen anwenden"
    measurement = technical if "MTR" in theory or any(word in name.lower() for word in ("mess", "monitor", "waage", "ampel")) else "-"
    software = technical if "FST" in theory or any(word in name.lower() for word in ("raspberry", "datenbank", "rfid", "netzwerk")) else "-"
    digital = technical if "Digital" in area or "Logik" in name else "-"
    return f"| {md(project.get('ID', ''))} | {md(prototype)} | {md(hardware)} | {md(measurement)} | {md(digital)} | {md(software)} |"


def year_intro(year: str) -> list[str]:
    if year == "1":
        return [
            "Im 1. Jahrgang stehen Grundfertigkeiten, Werkzeuge, Werkstoffe, einfache Schaltungen und sichtbare Kleinprodukte im Mittelpunkt.",
            "Der Projektpool ersetzt keine Jahresplanung. Er bietet mehrere passende Produkte, aus denen je nach Lerngruppe, Materiallage und Zeit ausgewählt werden kann.",
        ]
    return [
        "Im 2. Jahrgang bleiben Hardwareentwicklung und praktische Baugruppenfertigung wichtige Bezugspunkte. Messtechnik, digitale Inhalte und Fachspezifische Softwaretechnik gewinnen deutlich an Bedeutung.",
        "Der Projektpool ersetzt keine verbindliche Jahresplanung. Er bietet Pflicht-, Wahl- und Reserveprojekte, die nach Voraussetzungen, Materiallage und Fachteamabstimmung kombiniert werden können.",
    ]


def year_page(year: str, projects: list[dict[str, str]]) -> str:
    lines = [
        "---", f"title: Projektpool {year}. Jahrgang", "---", "",
        f"# Projektpool {year}. Jahrgang", "",
        "## Leitidee", "",
        *year_intro(year), "",
        "## Empfohlene Projektstruktur", "",
        "Jedes ausgewaehlte Projekt sollte dieselben Bausteine enthalten:",
        "1. Auftrag und Zielprodukt",
        "2. Vorwissen und Theoriebezug",
        "3. Planung und Materialauswahl",
        "4. praktische Umsetzung",
        "5. Inbetriebnahme und Messung",
        "6. Fehlersuche oder Optimierung",
        "7. Kurzprotokoll und Reflexion", "",
        "## Projektuebersicht", "",
        "Die Dauer ist eine Empfehlung aus dem Projektpool und keine feste Jahreszuordnung.", "",
        "| Projekt | Wochen | Titel | Leitfach | Produkt | Status | Auswahl |",
        "|---|---:|---|---|---|---|---|",
    ]
    for project in projects:
        lines.append(
            f"| {md(project.get('ID',''))} | {md(project.get('Dauer (Wochen)',''))} | "
            f"{md(project.get('Projekt',''))} | {md(lead_subject(project))} | "
            f"{md(project.get('Zielprodukt',''))} | {md(project.get('Status',''))} | {md(project.get('Auswahl',''))} |"
        )
    lines.extend(["", "## Detaillierte Projektliste", ""])
    for project in projects:
        lines.append(project_block(project))
    lines.extend([
        "## Kompetenzmatrix", "",
        "| Projekt | Prototypenbau | Hardwareentwicklung | Messtechnik | Digitale Inhalte | Softwaretechnik |",
        "|---|---|---|---|---|---|",
    ])
    lines.extend(competence_row(project) for project in projects)
    lines.extend([
        "", "## Jahreslogik", "",
        "Die Projekte bilden die Jahresplanung ab, ersetzen sie aber nicht. Ein geeigneter Jahresblock besteht aus:",
        "- kurzer Einfuehrung und Theoriebezug",
        "- praktischer Fertigung oder Programmierung",
        "- Inbetriebnahme, Messung und Fehlersuche",
        "- Dokumentation, Reflexion und Materialpflege", "",
        "## Bewertungslogik", "",
        "Als gemeinsame Orientierung kann gelten:",
        "- 40 % Produktqualitaet",
        "- 20 % Arbeitsprozess und Selbststaendigkeit",
        "- 20 % Messung, Test und Fehlersuche",
        "- 20 % Dokumentation und Reflexion", "",
        "Die konkrete Auswahl von Pflicht-, Wahl- und Reserveprojekten wird ueber die Spalten `Status` und `Auswahl` in der Excel-Datei gesteuert.",
    ])
    return "\n".join(lines) + "\n"


def write_pages(sheets: dict[str, list[dict[str, str]]], output: Path) -> None:
    output.mkdir(parents=True, exist_ok=True)
    year1 = sheets.get("1. Jahrgang", [])
    year2 = sheets.get("2. Jahrgang", [])
    all_projects = year1 + year2

    overview = [
        "---", "title: Projektpool", "---", "", "# Projektpool", "",
        "Diese alternative Planung wird aus der Excel-Datei `Werkstatt_Projektpool_1_2_Jahrgang_Einkaufsliste.xlsx` erzeugt.",
        "Die bisherige Jahresplanung bleibt davon unberuehrt.", "",
        "## Nutzung", "",
        "Die Projektliste zeigt alle Projekte aus den Tabellenblaettern `1. Jahrgang` und `2. Jahrgang`.",
        "`Status` und `Auswahl` bleiben sichtbar, damit der Pool auch als Arbeits- und Auswahlgrundlage dienen kann.", "",
        "| ID | Projekt | Jahrgang | Status | Auswahl | Dauer | Sozialform | Lehrplanbereich |",
        "|---|---|---:|---|---|---|---|---|",
    ]
    for project in all_projects:
        overview.append(
            f"| {md(project.get('ID',''))} | {md(project.get('Projekt',''))} | "
            f"{md(project.get('Jahrgang',''))} | {md(project.get('Status',''))} | "
            f"{md(project.get('Auswahl',''))} | {md(project.get('Dauer (Wochen)',''))} Wochen | "
            f"{md(project.get('Sozialform',''))} | {md(project.get('Lehrplanbereich',''))} |"
        )
    overview.extend([
        "", "## Dokumentationsprinzip", "",
        "Jedes Projekt wird mit Zielprodukt, Kurzbeschreibung, Lernzielen, technischen Inhalten, Voraussetzungen, Erweiterungen, Leistungsnachweis und Lehrplanbezug dargestellt.",
        "Die Excel-Datei ist die zentrale Arbeitsgrundlage; diese Seiten sind daraus abgeleitet.", "",
        "- [Projektpool 1. Jahrgang](projektpool-1-jahrgang.md)",
        "- [Projektpool 2. Jahrgang](projektpool-2-jahrgang.md)",
        "- [Lehrplanbezug und Kompetenzlogik](projektpool-lehrplanbezug.md)",
    ])
    (output / "projektpool.md").write_text("\n".join(overview) + "\n", encoding="utf-8")

    for year, projects in (("1", year1), ("2", year2)):
        (output / f"projektpool-{year}-jahrgang.md").write_text(year_page(year, projects), encoding="utf-8")

    areas: dict[str, list[str]] = {}
    for project in all_projects:
        for area in re.split(r",\s*", project.get("Lehrplanbereich", "")):
            if area:
                areas.setdefault(area, []).append(project.get("Projekt", ""))
    lines = [
        "---", "title: Projektpool - Lehrplanbezug", "---", "",
        "# Projektpool - Lehrplanbezug", "",
        "Die Projekte werden nicht als Ersatz fuer den Lehrplan verstanden, sondern als unterschiedliche Produkte, mit denen dieselben Kompetenzbereiche praktisch umgesetzt werden koennen.", "",
        "## Lehrplanbereiche im Pool", "",
    ]
    for area, projects in sorted(areas.items()):
        lines.append(f"### {area}")
        lines.append("")
        lines.append("- " + "\n- ".join(sorted(set(projects))))
        lines.append("")
    lines.extend([
        "## Fachliche Verzahnung", "",
        "- **Hardwareentwicklung:** Bauelemente, Schaltungen, Sensoren, Aktoren, Baugruppen und Dimensionierung.",
        "- **Messtechnik und Regelungssysteme:** elektrische und nichtelektrische Messgroessen, Signale, Auswertung und einfache Regelaufgaben.",
        "- **Fachspezifische Softwaretechnik:** Dokumentation, Mikrocontrollerprogramme, Datenstrukturen, Dateiverwaltung und einfache Webseiten.",
        "- **Digitale Systeme und Computersysteme:** digitale Logik, Computertechnik und vorbereitende Systemintegration.",
        "",
        "Die konkrete Wahl von Pflicht-, Wahl- und Reserveprojekten kann im Fachteam ueber die Spalten `Status` und `Auswahl` gesteuert werden.",
    ])
    (output / "projektpool-lehrplanbezug.md").write_text("\n".join(lines) + "\n", encoding="utf-8")


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--workbook", default="Aktuell/Planung/neue Planung/Werkstatt_Projektpool_1_2_Jahrgang_Einkaufsliste.xlsx")
    parser.add_argument("--output", default="docs")
    args = parser.parse_args()
    write_pages(read_workbook(Path(args.workbook)), Path(args.output))


if __name__ == "__main__":
    main()
