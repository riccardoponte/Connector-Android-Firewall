param([Parameter(Mandatory = $true)][string]$AnalysisDirectory)
$ErrorActionPreference = 'Stop'
$ui = Join-Path $AnalysisDirectory 'smali\com\connector\firewall\ui'
$screenPath = Join-Path $ui 'FirewallScreenKt.smali'
$screen = [IO.File]::ReadAllText($screenPath)
function Replace-UniqueText([string]$content, [string]$old, [string]$new) {
    $index = $content.IndexOf($old, [StringComparison]::Ordinal)
    if ($index -lt 0 -or $content.IndexOf($old, $index + $old.Length, [StringComparison]::Ordinal) -ge 0) { throw "Testo non univoco: $old" }
    return $content.Substring(0, $index) + $new + $content.Substring($index + $old.Length)
}
$old = '    new-instance v0, Lcom/connector/firewall/ui/FirewallScreenKt$$ExternalSyntheticLambda0;'
$new = '    new-instance v0, Lcom/connector/firewall/ui/CompactTopBar;'
$screen = Replace-UniqueText $screen $old $new
$old = '    invoke-direct {v0, v1, v9, v10}, Lcom/connector/firewall/ui/FirewallScreenKt$$ExternalSyntheticLambda0;-><init>(Lcom/connector/firewall/ui/FirewallUiState;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V'
$new = '    move-object/from16 v14, p1' + "`n" + '    invoke-direct {v0, v1, v9, v10, v14}, Lcom/connector/firewall/ui/CompactTopBar;-><init>(Lcom/connector/firewall/ui/FirewallUiState;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V'
$screen = Replace-UniqueText $screen $old $new
$old = '    invoke-static/range {v39 .. v45}, Lcom/connector/firewall/ui/FirewallScreenKt;->MasterFirewallCard(ZLcom/connector/firewall/model/NetworkType;IILkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V'
$new = @'
    move-object/from16 v39, v0
    move-object/from16 v40, v44
    invoke-static/range {v39 .. v40}, Lcom/connector/firewall/ui/CompactHeader;->network(Lcom/connector/firewall/ui/FirewallUiState;Landroidx/compose/runtime/Composer;)V
'@
$screen = Replace-UniqueText $screen $old $new
[IO.File]::WriteAllText($screenPath, $screen, [Text.UTF8Encoding]::new($false))
Get-ChildItem (Join-Path $PSScriptRoot 'header') -Filter '*.smali' | Copy-Item -Destination $ui
