param([Parameter(Mandatory = $true)][string]$AnalysisDirectory)
$ErrorActionPreference = 'Stop'
$ui = Join-Path $AnalysisDirectory 'smali\com\connector\firewall\ui'
$utf8 = [System.Text.UTF8Encoding]::new($false)
$screenPath = Join-Path $ui 'FirewallScreenKt.smali'
$searchPath = Join-Path $ui 'ComposableSingletons$FirewallScreenKt.smali'
$screen = [IO.File]::ReadAllText($screenPath)
$search = [IO.File]::ReadAllText($searchPath)
function Replace-UniqueText([string]$content, [string]$old, [string]$new) {
    $index = $content.IndexOf($old, [StringComparison]::Ordinal)
    if ($index -lt 0 -or $content.IndexOf($old, $index + $old.Length, [StringComparison]::Ordinal) -ge 0) { throw "Testo non univoco: $old" }
    return $content.Substring(0, $index) + $new + $content.Substring($index + $old.Length)
}
$search = Replace-UniqueText $search 'Cerca applicazione o pacchetto...' 'Cerca applicazione...'
$screen = Replace-UniqueText $screen 'Blocco Connessione ATTIVO' 'Blocco attivato'
$screen = Replace-UniqueText $screen 'Blocco Connessione DISATTIVATO' 'Blocco disattivato'
# La descrizione sotto il titolo non deve emettere un elemento di testo.
$descriptionStart = $screen.IndexOf('const-string v1, "Le app selezionate sono isolate da Internet"', [StringComparison]::Ordinal)
if ($descriptionStart -lt 0) { throw 'Descrizione non trovata' }
$textCall = $screen.IndexOf('invoke-static/range {v104 .. v128}, Landroidx/compose/material3/TextKt;', $descriptionStart, [StringComparison]::Ordinal)
if ($textCall -lt 0 -or $textCall - $descriptionStart -gt 10000) { throw 'Chiamata della descrizione non trovata' }
$textEnd = $screen.IndexOf("`n", $textCall)
$screen = $screen.Substring(0, $textCall) + 'nop' + $screen.Substring($textEnd)
# La riga delle informazioni diventa una colonna allineata a sinistra.
$rowStart = $screen.IndexOf('.line 355', [StringComparison]::Ordinal)
if ($rowStart -lt 0) { throw 'Riga delle informazioni non trovata' }
$rowEnd = $screen.IndexOf('.line 391', $rowStart, [StringComparison]::Ordinal)
if ($rowEnd -lt 0) { throw 'Fine della riga non trovata' }
$row = $screen.Substring($rowStart, $rowEnd - $rowStart)
$oldPolicy = 'invoke-static {v4, v5, v6, v9}, Landroidx/compose/foundation/layout/RowKt;->rowMeasurePolicy(Landroidx/compose/foundation/layout/Arrangement$Horizontal;Landroidx/compose/ui/Alignment$Vertical;Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/layout/MeasurePolicy;'
$newPolicy = @'
sget-object v4, Landroidx/compose/foundation/layout/Arrangement;->INSTANCE:Landroidx/compose/foundation/layout/Arrangement;
    invoke-virtual {v4}, Landroidx/compose/foundation/layout/Arrangement;->getTop()Landroidx/compose/foundation/layout/Arrangement$Vertical;
    move-result-object v4
    sget-object v5, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;
    invoke-virtual {v5}, Landroidx/compose/ui/Alignment$Companion;->getStart()Landroidx/compose/ui/Alignment$Horizontal;
    move-result-object v5
    invoke-static {v4, v5, v6, v9}, Landroidx/compose/foundation/layout/ColumnKt;->columnMeasurePolicy(Landroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/ui/Alignment$Horizontal;Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/layout/MeasurePolicy;
'@
$row = Replace-UniqueText $row $oldPolicy $newPolicy.TrimEnd()
$row = Replace-UniqueText $row 'sget-object v2, Landroidx/compose/foundation/layout/RowScopeInstance;->INSTANCE:Landroidx/compose/foundation/layout/RowScopeInstance;' 'sget-object v2, Landroidx/compose/foundation/layout/ColumnScopeInstance;->INSTANCE:Landroidx/compose/foundation/layout/ColumnScopeInstance;'
$row = Replace-UniqueText $row 'check-cast v2, Landroidx/compose/foundation/layout/RowScope;' 'check-cast v2, Landroidx/compose/foundation/layout/ColumnScope;'
$row = Replace-UniqueText $row ' bloccate \u2022 Dati: ' ' bloccate\nDati: '
$screen = $screen.Substring(0, $rowStart) + $row + $screen.Substring($rowEnd)
[IO.File]::WriteAllText($screenPath, $screen, $utf8)
[IO.File]::WriteAllText($searchPath, $search, $utf8)
