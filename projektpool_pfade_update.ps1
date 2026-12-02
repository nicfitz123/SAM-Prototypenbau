$path = 'Aktuell\Planung\neue Planung\Werkstatt_Projektpool_1_2_Jahrgang.xlsx'
$backup = 'Aktuell\Planung\neue Planung\Sicherung_Werkstatt_Projektpool_1_2_Jahrgang_vor_Ressourcenpruefung.xlsx'
Copy-Item -LiteralPath $path -Destination $backup -Force

$excel = New-Object -ComObject Excel.Application
$excel.Visible = $false
$excel.DisplayAlerts = $false
$book = $excel.Workbooks.Open((Resolve-Path $path).Path)
$matrix = $book.Worksheets.Item('Projektmatrix 1. Jg')

$matrix.Cells.Item(4,43).Value2 = 'Fraese erforderlich'
$matrix.Cells.Item(4,44).Value2 = 'Fraesbedarf (UE)'
$matrix.Cells.Item(4,45).Value2 = 'Ressourcenhinweis'

$resource = @{
    'N6' = @(1, 'Gemeinsame Platinenfraese; kurze Fertigungssession einplanen')
    'N8' = @(1, 'Gemeinsame Platinenfraese; kurze Fertigungssession einplanen')
    'M10' = @(2, 'Gemeinsame Platinenfraese; Shield-Fertigung terminieren')
    'M11' = @(1, 'Gemeinsame Platinenfraese; kurze Fertigungssession einplanen')
    'N5' = @(1, 'Gemeinsame Platinenfraese; saisonalen Termin beachten')
    'M5' = @(2, 'Gemeinsame Platinenfraese; mehrere Platinen moeglich')
    'M8' = @(2, 'Gemeinsame Platinenfraese; Leitprojekt mit Fertigungsfenster')
}

$last = $matrix.Cells($matrix.Rows.Count, 1).End(-4162).Row
for ($r = 5; $r -le $last; $r++) {
    $id = [string]$matrix.Cells.Item($r,1).Value2
    if ($resource.ContainsKey($id)) {
        $matrix.Cells.Item($r,43).Value2 = 'Ja'
        $matrix.Cells.Item($r,44).Value2 = [string]$resource[$id][0]
        $matrix.Cells.Item($r,45).Value2 = [string]$resource[$id][1]
    } else {
        $matrix.Cells.Item($r,43).Value2 = 'Nein'
        $matrix.Cells.Item($r,44).Value2 = 0
        $matrix.Cells.Item($r,45).Value2 = ''
    }
}
$matrix.Range('AQ4:AS4').Font.Bold = $true
$matrix.Range('AQ:AS').WrapText = $true
$matrix.Columns('AQ:AS').ColumnWidth = 28

$paths = $book.Worksheets.Item('Jahrespfade 1. Jg')
$paths.Cells.Item(1,18).Value2 = 'Frasbedarf (UE)'
$sheetRef = [char]39 + 'Projektmatrix 1. Jg' + [char]39
for ($r = 5; $r -le 44; $r++) {
    $paths.Cells.Item($r,18).Formula = '=IF($D' + $r + '="","",IFERROR(INDEX(' + $sheetRef + '!$AR$5:$AR$25,MATCH($D' + $r + ',' + $sheetRef + '!$A$5:$A$25,0)),0))'
}
$paths.Cells.Item(2,19).Value2 = 'Fraesenpruefung'
$paths.Cells.Item(3,19).Value2 = 'Block'
$paths.Cells.Item(3,20).Value2 = 'Pfad A UE'
$paths.Cells.Item(3,21).Value2 = 'Pfad B UE'
$paths.Cells.Item(3,22).Value2 = 'Kapazitaet UE'
$paths.Cells.Item(3,23).Value2 = 'Status'
for ($block = 1; $block -le 6; $block++) {
    $row = 3 + $block
    $paths.Cells.Item($row,19).Value2 = [string]$block
    $paths.Cells.Item($row,20).Formula = '=SUMIFS($R$5:$R$44,$A$5:$A$44,"A",$C$5:$C$44,$S' + $row + ')'
    $paths.Cells.Item($row,21).Formula = '=SUMIFS($R$5:$R$44,$A$5:$A$44,"B",$C$5:$C$44,$S' + $row + ')'
    $paths.Cells.Item($row,22).Value2 = 8
    $paths.Cells.Item($row,23).Formula = '=IF($T' + $row + '+$U' + $row + '<=$V' + $row + ',"ok","zu viel")'
}
$paths.Range('R1:W9').WrapText = $true
$paths.Range('S2:W3').Font.Bold = $true
$paths.Columns('R:W').ColumnWidth = 18

$book.Save()
$book.Close($true)
$excel.Quit()
[Runtime.InteropServices.Marshal]::ReleaseComObject($book) | Out-Null
[Runtime.InteropServices.Marshal]::ReleaseComObject($excel) | Out-Null
