$path = 'Aktuell\Planung\neue Planung\Werkstatt_Projektpool_1_2_Jahrgang_Einkaufsliste.xlsx'

$headers = @(
    'Zielprodukt',
    'Kurzbeschreibung',
    'Lernziele',
    'Technische Inhalte',
    'Voraussetzungen',
    'Moegliche Erweiterungen',
    'Leistungsnachweis',
    'Schwierigkeitsgrad',
    'Sicherheits- und Organisationshinweise'
)

function Get-ProjectData($name, $area, $theory) {
    $data = @{
        Product = "$name - funktionsfaehiger Aufbau"
        Description = "Aufbau und Inbetriebnahme des Projekts '$name' mit anschliessender Funktionspruefung und Dokumentation."
        Learning = 'Arbeitsauftrag verstehen, sicher aufbauen, pruefen und Ergebnisse dokumentieren.'
        Technical = $area
        Prerequisites = 'Grundkenntnisse aus dem bisherigen Unterricht und sicherer Umgang mit Werkzeugen.'
        Extensions = 'Gehause, 3D-Druck, Messwerterfassung oder Bedienung erweitern'
        Assessment = 'Funktionspruefung, Kurzprotokoll und Projektdokumentation'
        Difficulty = 'mittel'
        Safety = 'Werkstattordnung, elektrische Sicherheit und gemeinsame Materialausgabe beachten.'
    }

    switch -Regex ($name) {
        'Projektmanagement' { $data.Product = 'Projektmappe mit Lastenheft, Pflichtenheft und Terminplan'; $data.Description = 'Methodischer Einstieg am Beispiel eines spaeteren technischen Projekts.'; $data.Learning = 'Problem abgrenzen, Anforderungen formulieren, Arbeitspakete und Termine planen.'; $data.Technical = 'Lastenheft, Pflichtenheft, Arbeitspakete, Terminplan, Dokumentation'; $data.Prerequisites = 'Keine technische Vorerfahrung erforderlich; Bereitschaft zur Teamarbeit.'; $data.Extensions = 'Digitale Projektablage oder Zwischenpraesentationen'; $data.Assessment = 'Projektmappe, Terminplan, Kurzpraesentation und Reflexion'; $data.Difficulty = 'leicht' }
        'Halloween Escape' { $data.Product = 'Escape-Box mit elektronischer Verriegelung'; $data.Description = 'Teamprojekt mit Gehaeuse, Verriegelung und mehreren Loesungs- oder Bedienelementen.'; $data.Learning = 'Mechanik, Kunststoffbearbeitung, Baugruppenaufbau und Teamplanung verbinden.'; $data.Technical = 'Sensoren, Taster, LEDs, Verriegelung, 3D-Druck und Lasercutter'; $data.Extensions = 'Weitere Raetsel, Zeitmessung, Sound oder RFID'; $data.Difficulty = 'mittel-hoch' }
        'LED-Tischleuchte' { $data.Product = 'funktionsfaehige LED-Tischleuchte'; $data.Description = 'Leitprojekt, das Mechanik, Kunststoff, Verdrahtung, Leiterplatte und Baugruppe verbindet.'; $data.Learning = 'Teilprodukte planen, fertigen, integrieren und als Gesamtsystem pruefen.'; $data.Technical = 'LED-Schaltung, Dimmer, Gehaeuse, USB, Crimpen und Montage'; $data.Extensions = 'Sensorik, Touchbedienung oder Lichtmodi'; $data.Difficulty = 'hoch' }
        'Solartracker' { $data.Product = 'zweiachsiger Solartracker'; $data.Description = 'Teamprojekt zur Ausrichtung eines kleinen Solarmoduls mit Sensoren und Servos.'; $data.Learning = 'Sensorwerte auswerten, Aktoren ansteuern und Mechanik stabil aufbauen.'; $data.Technical = 'Lichtsensoren, Servos, Mikrocontroller und 3D-Druck'; $data.Extensions = 'Datenspeicherung oder Energievergleich'; $data.Difficulty = 'hoch' }
        'Verkehrsampel' { $data.Product = 'Verkehrsampel mit Fussgaengertaster'; $data.Description = 'Aufbau einer Ampelfunktion mit Bedienung und definierter Zustandsfolge.'; $data.Learning = 'Zustaende planen, Ein- und Ausgaenge zuordnen und Ablauf testen.'; $data.Technical = 'LEDs, Taster, Mikrocontroller und Gehaeuse'; $data.Extensions = 'Buzzer, Countdown oder Fussgaengerampel' }
        'Reaktionsspiel' { $data.Product = 'einfaches elektronisches Reaktionsspiel'; $data.Description = 'Vorstufe zu Falling Sticks mit Anzeige und zeitlicher Reaktionsauswertung.'; $data.Learning = 'Eingaben erfassen, Zeit messen und robuste Bedienung entwickeln.'; $data.Technical = 'Taster, LEDs, Mikrocontroller und Zeitmessung'; $data.Extensions = 'Highscore oder mehrere Spielmodi' }
        'Mood Badge' { $data.Product = 'tragbares Mood Badge mit LED-Anzeige'; $data.Description = 'Kompaktes tragbares Elektronikprodukt mit Anzeige und Bedienung.'; $data.Learning = 'Kleine Baugruppe sicher aufbauen und Bedienlogik dokumentieren.'; $data.Technical = 'LED-Matrix, Taster oder Touchdisplay, Mikrocontroller und Gehaeuse'; $data.Extensions = 'Akku, Animationen oder eigene Frontplatte' }
        'Steckbrett|LED bis Licht' { $data.Product = 'Steckbrett-Schaltung vom LED-Test bis zum Licht-Alarm'; $data.Description = 'Geleitete Einstiegsuebung zum Aufbau und Messen einfacher Schaltungen.'; $data.Learning = 'Schaltplaene lesen, Bauteile richtig einsetzen und Grundmessungen durchfuehren.'; $data.Technical = 'LEDs, Widerstaende, Taster, Summer und Logik'; $data.Extensions = 'Sensoralarm oder Zustandsanzeige'; $data.Difficulty = 'leicht' }
        'Falling Sticks' { $data.Product = 'elektronisches Reaktionsspiel'; $data.Description = 'Teamprojekt mit fallenden Staeben, Sensorik, Zeitmessung und Anzeige.'; $data.Learning = 'Sensoren und Aktoren integrieren, Messzeiten erfassen und Spielsystem testen.'; $data.Technical = 'Servo oder Elektromagnet, Sensor, Mikrocontroller, Display und Logic Analyzer'; $data.Extensions = 'Highscore, mehrere Staebe oder Gehaeuse'; $data.Prerequisites = 'Projektmanagement-Grundlagen und einfache Mikrocontroller- bzw. Messkenntnisse.'; $data.Assessment = 'Funktionspruefung, Messprotokoll, Fehleranalyse und Teamdokumentation'; $data.Difficulty = 'hoch' }
        'Astabiler Multivibrator' { $data.Product = 'SMD-Schaltung mit messbarem Rechtecksignal'; $data.Description = 'Erste SMD-Uebung mit einer einfachen astabilen Schaltung.'; $data.Learning = 'SMD-Bauteile erkennen, sauber loeten und Signale mit dem Oszilloskop pruefen.'; $data.Technical = 'SMD, Kapazitaeten, Transistoren, Taktung und Oszilloskop'; $data.Extensions = 'Frequenzmessung oder eigene Platinenvariante' }
        'SMD-Reparatur' { $data.Product = 'repariertes und geprueftes SMD-Board'; $data.Description = 'Gezielte Reparaturuebung an defekten oder vorbereiteten SMD-Baugruppen.'; $data.Learning = 'Fehlerbilder erkennen, Reparatur planen und elektrische Funktion nachweisen.'; $data.Technical = 'Heissluft, Loetkolben, Lupe/Mikroskop und Funktionspruefung'; $data.Extensions = 'Reparatur-Cafe oder Fehlerdatenbank' }
        'LED Cube' { $data.Product = 'LED Cube 4x4x4 mit Logik- und Anzeigeansteuerung'; $data.Description = 'Teamprojekt mit dreidimensionaler LED-Anzeige und messbaren Steuersignalen.'; $data.Learning = 'Sequenzielle Logik, Ansteuerung, Fehlersuche und Messung digitaler Signale anwenden.'; $data.Technical = '74HC595, LED-Matrix, Transistoren, Logic Analyzer, Oszilloskop und SMD'; $data.Extensions = 'Animationen, eigene Platine oder Gehaeuse'; $data.Difficulty = 'hoch' }
        'Würfel|Binäruhr|Mărțișor|Mărțișor' { $data.Product = "$name - fertige Elektronikbaugruppe"; $data.Description = "Kompaktes Elektronikprojekt '$name' mit sichtbarer Funktion und dokumentierter Inbetriebnahme."; $data.Learning = 'Baugruppe nach Plan aufbauen, Signale messen und die Funktion nachvollziehbar dokumentieren.'; $data.Technical = "$area; $theory"; $data.Extensions = 'Eigene Platine, Gehaeuse oder zusaetzliche Anzeige' }
        'Smart Greenhouse' { $data.Product = 'Gewaechshaus mit Umweltmessung'; $data.Description = 'Teamprojekt zur Erfassung von Temperatur, Luftfeuchte, Licht und Bodenfeuchte.'; $data.Learning = 'Nichtelektrische Groessen messen, Werte darstellen und Schwellenwertfunktionen umsetzen.'; $data.Technical = 'Sensoren, Pegelwandler, Mikrocontroller, Display, Bewaesserung oder Luefter'; $data.Extensions = 'Logging, automatische Bewaesserung oder Belueftung'; $data.Difficulty = 'hoch' }
        'Netzwerk-Monitor' { $data.Product = 'Raspberry-Pi-Netzwerkmonitor'; $data.Description = 'Teamprojekt zur Anzeige und Dokumentation von Netzwerkzustaenden.'; $data.Learning = 'Computertechnik praktisch nutzen, systemnahe Befehle anwenden und Ergebnisse dokumentieren.'; $data.Technical = 'Raspberry Pi, Linux, Netzwerk, einfache Webseite und Anzeige'; $data.Extensions = 'Datenbank, Alarmfunktion oder Dashboard'; $data.Difficulty = 'mittel-hoch' }
        'RFID' { $data.Product = 'RFID-Zeiterfassung oder Zugangssystem'; $data.Description = 'Teamprojekt mit RFID-Leser, Nutzererkennung und protokollierter Aktion.'; $data.Learning = 'Datenstrukturen, Ein-/Ausgabe und technische Benutzerverwaltung verstehen.'; $data.Technical = 'RFID, Mikrocontroller, Speicher, Anzeige und Gehaeuse'; $data.Extensions = 'Weboberflaeche, Zeitstempel oder Relaissteuerung'; $data.Difficulty = 'mittel-hoch' }
        'Automatisches Parksystem' { $data.Product = 'automatisches Parksystem mit Anzeige'; $data.Description = 'Teamprojekt zur Erkennung freier Plaetze und Anzeige des Zustands.'; $data.Learning = 'Sensoren auswerten, Zustandslogik planen und Anzeige bauen.'; $data.Technical = 'Abstandssensoren, LEDs, Mikrocontroller und Mechanik'; $data.Extensions = 'Schranke, Parkgebuehr oder Webanzeige'; $data.Difficulty = 'hoch' }
        'Kameraplattform' { $data.Product = 'motorisierte Kameraplattform'; $data.Description = 'Teamprojekt mit motorischer Ausrichtung und optionaler WLAN-Fernsteuerung.'; $data.Learning = 'Motoren, Mechanik und Steuerung als Gesamtsystem integrieren.'; $data.Technical = 'Servos oder Motoren, Mechanik, Mikrocontroller und WLAN'; $data.Extensions = 'Tracking, Zeitraffer oder Sensorregelung'; $data.Difficulty = 'hoch' }
        'Briefkasten' { $data.Product = 'intelligenter Briefkasten mit Zustandsmeldung'; $data.Description = 'Teamprojekt zur Erkennung eingegangener Post und Meldung des Zustands.'; $data.Learning = 'Sensorik, einfache Webseiten und Zustandsanzeigen verbinden.'; $data.Technical = 'Endschalter oder Abstandssensor, Mikrocontroller, WLAN und Webseite'; $data.Extensions = 'Benachrichtigung, RFID oder Energiesparmodus'; $data.Difficulty = 'mittel-hoch' }
        'Trefferanalyse|Airhockey' { $data.Product = 'Trefferanalyse fuer ein Spiel oder elektronischer Airhockey-Tisch'; $data.Description = 'Teamprojekt zur Erkennung, Zaehlung und Auswertung von Spieltreffern.'; $data.Learning = 'Spielereignisse messen, Daten anzeigen und Gesamtsystem testen.'; $data.Technical = 'Treffersensoren, Mikrocontroller, Anzeige, Geblaese und Mechanik'; $data.Extensions = 'Geschwindigkeit, Position, Sound oder Bestenliste'; $data.Difficulty = 'hoch' }
        'LED-Lichtorgel' { $data.Product = 'LED-Lichtorgel mit drei Frequenzbaendern'; $data.Description = 'Elektronische Anzeige, die Audiosignale in mehrere Lichtkanaele umsetzt.'; $data.Learning = 'OPV-Grundschaltungen, Signale und Messungen an analogen Baugruppen anwenden.'; $data.Technical = 'Filter, OPV, LEDs, Oszilloskop und Platine'; $data.Extensions = 'Mikrofon, RGB-Ausgabe oder Gehaeuse'; $data.Difficulty = 'mittel-hoch' }
        'Energie-Monitoring' { $data.Product = 'Kleinspannungs-Energiemonitor'; $data.Description = 'Teamprojekt zur Messung von Strom, Spannung und Leistung bei Kleinspannungsquellen.'; $data.Learning = 'Messgroessen sicher erfassen, Ergebnisse vergleichen und Grenzen beachten.'; $data.Technical = 'Strom- und Spannungssensoren, Kleinspannung, Anzeige und Auswertung'; $data.Extensions = 'Solarmodul, Datenlogging oder Verbrauchsvergleich'; $data.Difficulty = 'mittel-hoch' }
        'RC-Messaufbauten' { $data.Product = 'RC-Messaufbau mit dokumentierten Signalverlaeufen'; $data.Description = 'Kurze Messaufgabe zum Verhalten von Widerstands-Kondensator-Schaltungen.'; $data.Learning = 'Lade- und Entladevorgaenge messen, Diagramme erstellen und Ergebnisse erklaeren.'; $data.Technical = 'RC-Glied, Labornetzteil, Oszilloskop und Steckbrett'; $data.Extensions = 'Zeitkonstante bestimmen oder mit SMD kombinieren'; $data.Difficulty = 'leicht-mittel' }
        'Widerstandsmessbruecke' { $data.Product = 'Widerstandsmessbruecke'; $data.Description = 'Messaufbau zur Bestimmung unbekannter Widerstaende und Genauigkeitsbewertung.'; $data.Learning = 'Messverfahren aufbauen, kalibrieren und Messunsicherheiten reflektieren.'; $data.Technical = 'Wheatstone-Bruecke, Potentiometer, Multimeter und Labornetzteil'; $data.Extensions = 'Kraftsensor oder Temperaturmessung' }
        'LCR-Messgeraet|Bauteiltester' { $data.Product = 'LCR- oder Bauteiltester als Bausatz'; $data.Description = 'Aufbau und Inbetriebnahme eines Messgeraets fuer elektronische Bauteile.'; $data.Learning = 'Bausatz nach Anleitung aufbauen, pruefen und Messwerte interpretieren.'; $data.Technical = 'SMD/THT, Messschaltung, Display und Gehaeuse'; $data.Extensions = 'Eigene Platine oder Vergleichsmessungen' }
        'Second Shield' { $data.Product = 'eigenes Arduino-Shield'; $data.Description = 'Einzelprojekt mit eigener KiCad-Platine und definierter Mikrocontrollerfunktion.'; $data.Learning = 'PCB-Layout, Fertigungsdaten, Bestueckung und Programmierung verbinden.'; $data.Technical = 'KiCad, Arduino Uno, Sensoren, Stiftleisten und Firmware'; $data.Extensions = 'Eigene Sensor- oder Spielanwendung'; $data.Difficulty = 'mittel-hoch' }
        'Wuerfel mit Logik|Bin.*ruhr|Bin.*ruhr' { $data.Product = 'digitale Anzeige mit Logik-ICs'; $data.Description = 'Einzelprojekt mit kombinatorischer bzw. sequenzieller Logik und sichtbarer Anzeige.'; $data.Learning = 'Logikschaltungen planen, Signale messen und Wahrheitstabellen verifizieren.'; $data.Technical = '74HC-Logik, Zaehler, 74HC595, LEDs und Logic Analyzer'; $data.Extensions = 'Gehaeuse, Taster oder eigene Platine'; $data.Difficulty = 'mittel-hoch' }
        'Wasserrakete' { $data.Product = 'Wasserrakete mit Hoehenmessung'; $data.Description = 'Teamprojekt mit sicherem Start, Hoehenmessung und Auswertung mehrerer Versuche.'; $data.Learning = 'Versuche sicher planen, nichtelektrische Groessen messen und Parameter vergleichen.'; $data.Technical = 'Barometer oder Winkelmessung, Sensorik, Raketenmechanik und Datenauswertung'; $data.Extensions = 'Telemetrie, unterschiedliche Wassermengen oder Druckvergleiche'; $data.Difficulty = 'hoch'; $data.Safety = 'Sicherheitskonzept, geeigneter Startplatz und Aufsicht zwingend erforderlich.' }
        'Pick & Place' { $data.Product = 'Pick-and-Place-Station'; $data.Description = 'Teamprojekt zur automatisierten Aufnahme und Ablage von Objekten.'; $data.Learning = 'Sensoren, Aktoren und Schrittkette zu einem Ablauf verbinden.'; $data.Technical = 'Greifer, Endschalter, Motoren, Mikrocontroller oder SPS und Mechanik'; $data.Extensions = 'SPS-Variante, Sortierung oder Taktzeitmessung'; $data.Difficulty = 'hoch' }
        'Vergleichs-Datenbank' { $data.Product = 'Vergleichs-Datenbank fuer Messwerte und Scores'; $data.Description = 'Teamprojekt zur strukturierten Speicherung und Auswertung von Messdaten.'; $data.Learning = 'Datenmodell erstellen, Werte speichern und Vergleiche ausgeben.'; $data.Technical = 'Datenstrukturen, Dateiverwaltung, Raspberry Pi und einfache Abfragen'; $data.Extensions = 'Weboberflaeche, Diagramme oder automatische Datenuebernahme'; $data.Difficulty = 'mittel' }
        'Abschlussprojekt' { $data.Product = 'eigenes funktionsfaehiges Gesamtprojekt'; $data.Description = 'Selbststaendiges Teamprojekt mit freier Wahl eines geeigneten technischen Produkts.'; $data.Learning = 'Problem definieren, planen, umsetzen, testen, dokumentieren und praesentieren.'; $data.Technical = 'Je nach Projektwahl; Integration mehrerer Fachbereiche'; $data.Extensions = 'Frei waehlbare Systemerweiterung'; $data.Prerequisites = 'Projektmanagement und abgesprochene technische Grundlagen.'; $data.Assessment = 'Lasten-/Pflichtenheft, Prototyp, Testprotokoll, Praesentation und Reflexion'; $data.Difficulty = 'hoch' }
    }
    return $data
}

$excel = New-Object -ComObject Excel.Application
$excel.Visible = $false
$excel.DisplayAlerts = $false
$book = $excel.Workbooks.Open((Resolve-Path $path).Path)
foreach ($sheetName in @('1. Jahrgang','2. Jahrgang')) {
    $ws = $book.Worksheets.Item($sheetName)
    for ($i = 0; $i -lt $headers.Count; $i++) { $ws.Cells.Item(1, 17 + $i).Value2 = $headers[$i] }
    $last = $ws.Cells($ws.Rows.Count, 2).End(-4162).Row
    for ($r = 2; $r -le $last; $r++) {
        $name = [string]$ws.Cells.Item($r, 2).Value2
        if ([string]::IsNullOrWhiteSpace($name)) { continue }
        $data = Get-ProjectData $name ([string]$ws.Cells.Item($r, 7).Value2) ([string]$ws.Cells.Item($r, 8).Value2)
        $values = @($data.Product,$data.Description,$data.Learning,$data.Technical,$data.Prerequisites,$data.Extensions,$data.Assessment,$data.Difficulty,$data.Safety)
        for ($i = 0; $i -lt $values.Count; $i++) { $ws.Cells.Item($r, 17 + $i).Value2 = $values[$i] }
    }
    $ws.Range('Q1:Y1').Font.Bold = $true
    $ws.Range('Q:Y').WrapText = $true
    $ws.Columns('Q:Y').ColumnWidth = 28
}
$book.Save()
$book.Close($true)
$excel.Quit()
[Runtime.InteropServices.Marshal]::ReleaseComObject($book) | Out-Null
[Runtime.InteropServices.Marshal]::ReleaseComObject($excel) | Out-Null
