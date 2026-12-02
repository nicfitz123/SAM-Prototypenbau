---
title: Projektpool 1. Jahrgang - Blocklogik und Jahrespfade
---

# Projektpool 1. Jahrgang - Blocklogik und Jahrespfade

Diese Seite übernimmt die Block-, Kompetenz- und Pfadlogik aus der Excel-Arbeitsdatei. Die Wahlmenüs sind blockbezogen: Gewählt wird nur aus den Projekten, die im aktuellen Block freigegeben sind.

## Blockstruktur

| Block | Bereich | Wochen | Schwerpunkt |
|---:|---|---:|---|
| 1 | Mechanik | 5 (2-6) | Messen, Anreißen, Sägen, Feilen, Bohren, Maßkontrolle |
| 2 | Kunststoff | 4 (7-10) | Kunststoff bearbeiten, Warmumformen, Kleben, 3D-Druck |
| 3 | Verbindungstechnik | 5 (11-15) | Crimpen, Stecker löten, Kabelsatz, Durchgangsprüfung |
| 4 | Leiterplatte | 8 (16-23) | Schaltplan, Layout, Fertigung, Bestückung |
| 5 | Baugruppe | 8 (24-31) | Datenblatt, Messen, Fehlersuche, Mikrocontroller |
| 6 | Integration | 6 (32-37) | Gesamtprodukt, Prüfung, Präsentation, Bericht |

## Kernkompetenzen

| ID | Block | Kernkompetenz |
|---|---:|---|
| K1.1 | 1 | Technische Zeichnung lesen, Maße anreißen |
| K1.2 | 1 | Sägen und Feilen auf Maß |
| K1.3 | 1 | Bohren an der Ständerbohrmaschine |
| K1.4 | 1 | Maßkontrolle mit Messschieber |
| K2.1 | 2 | Kunststoff zuschneiden (Säge, Lasercutter) |
| K2.2 | 2 | Kunststoff warm umformen (Heißluft, Biegegerät) |
| K2.3 | 2 | Kleben und Fügen |
| K2.4 | 2 | Teil mit dem 3D-Drucker fertigen |
| K3.1 | 3 | Abisolieren, Aderendhülsen und Kontakte crimpen |
| K3.2 | 3 | Leitungen und Stecker löten |
| K3.3 | 3 | Kabelsatz nach Plan herstellen (Farben, Längen) |
| K3.4 | 3 | Sichtprüfung und Durchgangsprüfung mit Multimeter |
| K4.1 | 4 | Schaltplan lesen, Bauteile zuordnen |
| K4.2 | 4 | Layout erstellen oder anpassen (KiCad) |
| K4.3 | 4 | Platine fräsen und bohren |
| K4.4 | 4 | THT-Bauteile bestücken und löten |
| K5.1 | 5 | Bauteile nach Datenblatt auswählen |
| K5.2 | 5 | Spannung und Strom messen |
| K5.3 | 5 | Fehler systematisch suchen |
| K5.4 | 5 | Mikrocontroller-Programm hochladen und anpassen |
| K5.5 | 5 | Messprotokoll schreiben |
| K6.1 | 6 | Teilsysteme zu einem Produkt zusammenbauen |
| K6.2 | 6 | Funktions- und Sicherheitsprüfung |
| K6.3 | 6 | Produkt präsentieren |
| K6.4 | 6 | Technischen Bericht schreiben |

## Projektmatrix und Wahlmenue

| ID | Projekt | Niveau | Fruehester Block | Spaetester Block | Voraussetzung | Ausschluss | Fraese | Fraesbedarf |
|---|---|---:|---:|---:|---|---|---|---:|
| M9 | Briefbeschwerer / Fuß der Leuchte | 1 | 1 | 2 |  |  | Nein | 0 |
| M1 | Heißer Draht | 1 | 1 | 2 |  |  | Nein | 0 |
| N0 | Steckbrett-Übung (LED bis Licht-Alarm) | 1 | 1 | 4 |  |  | Nein | 0 |
| N20 | Schiffe versenken | 1 | 2 | 3 |  |  | Nein | 0 |
| M2 | Halloween Escape Box | 2 | 2 | 3 |  |  | Nein | 0 |
| M27 | Taschenlampe | 2 | 2 | 3 |  | M8 | Nein | 0 |
| N3 | Acryl-Kantenlicht-Schild (Pokale) | 2 | 2 | 3 |  |  | Nein | 0 |
| N2 | Messleitungen konfektionieren | 1 | 3 | 3 |  |  | Nein | 0 |
| N7 | E-Textil | 1 | 3 | 3 |  |  | Nein | 0 |
| N6 | Weihnachtsbaum-Platine | 2 | 3 | 4 |  |  | Ja | 1 |
| N8 | Schmuck-Platinen | 1 | 4 | 4 |  |  | Ja | 1 |
| M10 | Arduino Shield | 2 | 4 | 4 |  |  | Ja | 2 |
| M11 | Lauflicht | 2 | 4 | 4 |  |  | Ja | 1 |
| N5 | Elektronischer Mărțișor (THT) | 2 | 4 | 4 |  |  | Ja | 1 |
| M5 | Elektronischer Würfel (THT) | 2 | 4 | 5 |  |  | Ja | 2 |
| M6 | Verkehrsampel mit Fußgängertaster | 2 | 5 | 5 | M10 |  | Nein | 0 |
| M4 | Reaktionsspiel | 2 | 5 | 5 | M10 |  | Nein | 0 |
| N4 | Quiz-Buzzer-System | 2 | 5 | 5 | M10 |  | Nein | 0 |
| M3a | Mood Badge (einfache Version) | 2 | 5 | 6 | M10 |  | Nein | 0 |
| M8 | LED-Tischleuchte (Leitprojekt) | 3 | 6 | 6 |  | M27 | Ja | 2 |
| N1 | Lötrauchabsaugung | 3 | 6 | 6 |  |  | Nein | 0 |
| Nicht in der Matrix: M12 Solarturm (Beschreibung fehlt) und W1 Werkstatt-Grundbedarf (kein Projekt). |  |  |  |  |  |  | Nein | 0 |
| M8 und M27 sind fast gleich: pro Pfad nur eines davon (Spalte "nicht zusammen mit"). |  |  |  |  |  |  | Nein | 0 |
| M6, M4, N4 und M3a laufen auf dem Arduino Shield M10. Darum zuerst M10. |  |  |  |  |  |  | Nein | 0 |
| Neues Projekt: Zeile einfügen, ID aus dem Blatt 1. Jahrgang, Niveau, Zeitfenster und Kompetenzen (x) eintragen, Formeln von der Zeile darüber kopieren. |  |  |  |  |  |  | Nein | 0 |

## Jahrespfade

| Pfad | Block | Projekt | Wochen | Zeitfenster | Voraussetzung | Ausschluss |
|---|---:|---|---:|---|---|---|
| A | 1 | Briefbeschwerer / Fuß der Leuchte | 3 | ok | ok | ok |
| A | 1 | Steckbrett-Übung (LED bis Licht-Alarm) | 0.5714285714285714 | ok | ok | ok |
| A | 2 | Schiffe versenken | 3 | ok | ok | ok |
| A | 3 | Messleitungen konfektionieren | 1 | ok | ok | ok |
| A | 3 | E-Textil | 2 | ok | ok | ok |
| A | 4 | Schmuck-Platinen | 1 | ok | ok | ok |
| A | 4 | Arduino Shield | 3 | ok | ok | ok |
| A | 4 | Lauflicht | 2 | ok | ok | ok |
| A | 4 | Elektronischer Mărțișor (THT) | 2 | ok | ok | ok |
| A | 5 | Verkehrsampel mit Fußgängertaster | 1 | ok | ok | ok |
| A | 5 | Reaktionsspiel | 1 | ok | ok | ok |
| A | 5 | Quiz-Buzzer-System | 2 | ok | ok | ok |
| A | 5 | Mood Badge (einfache Version) | 2 | ok | ok | ok |
| A | 6 | LED-Tischleuchte (Leitprojekt) | 6 | ok | ok | ok |
| B | 1 | Heißer Draht | 3 | ok | ok | ok |
| B | 1 | Steckbrett-Übung (LED bis Licht-Alarm) | 0.5714285714285714 | ok | ok | ok |
| B | 2 | Taschenlampe | 3 | ok | ok | ok |
| B | 3 | Messleitungen konfektionieren | 1 | ok | ok | ok |
| B | 3 | Acryl-Kantenlicht-Schild (Pokale) | 2 | ok | ok | ok |
| B | 4 | Schmuck-Platinen | 1 | ok | ok | ok |
| B | 4 | Arduino Shield | 3 | ok | ok | ok |
| B | 4 | Elektronischer Mărțișor (THT) | 2 | ok | ok | ok |
| B | 5 | Elektronischer Würfel (THT) | 3 | ok | ok | ok |
| B | 5 | Verkehrsampel mit Fußgängertaster | 1 | ok | ok | ok |
| B | 5 | Reaktionsspiel | 1 | ok | ok | ok |
| B | 5 | Quiz-Buzzer-System | 2 | ok | ok | ok |
| B | 6 | Lötrauchabsaugung | 5 | ok | ok | ok |

## Fräsenprüfung

Die Fräse ist als gemeinsame Ressource modelliert. Die Kapazität in der Excel-Datei ist zunächst ein veränderbarer Planwert von 8 UE pro Block.
Wenn die Summe der Fräsbedarfe von Pfad A und B diesen Wert überschreitet, wird der Status rot bzw. als `zu viel` angezeigt.
Block 4 ist damit bewusst als Prüfpunkt sichtbar und braucht einen konkreten Fräszeitplan.

## Pfadlogik

Pfad A und Pfad B decken alle 25 Kernkompetenzen ab und besitzen Puffer für Feiertage, Fehlstunden, Nacharbeit und Saisonprojekte. Ein Pfad C kann ergänzt werden, sobald eine dritte vollständige Projektfolge festgelegt ist.
