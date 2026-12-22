# Abrir em Ultimos jogados / Open in Recently Played
# On fullscreen start, applies a saved filter preset.
# Optional config: %AppData%\Playnite\ExtensionsData\FelipeHornink_AbrirUltimos\filter.txt
# containing the exact preset name on the first line.

function Get-AbrirUltimosPreset
{
    $presets = @($PlayniteApi.Database.FilterPresets)
    if ($presets.Count -eq 0) { return $null }

    $name = 'Ultimos jogados'
    $cfg = Join-Path (Join-Path $PlayniteApi.Paths.ExtensionsDataPath 'FelipeHornink_AbrirUltimos') 'filter.txt'
    if (Test-Path -LiteralPath $cfg) {
        $line = Get-Content -LiteralPath $cfg -TotalCount 1 -Encoding UTF8
        if ($line -and $line.Trim()) { $name = $line.Trim() }
    }

    $fp = $presets | Where-Object { $_.Name -eq $name } | Select-Object -First 1
    if (-not $fp) {
        $fp = $presets | Where-Object { $_.Name -match '[UÚ]ltimos|Recent' } | Sort-Object Name | Select-Object -First 1
    }
    return $fp
}

function OnApplicationStarted()
{
    if ($PlayniteApi.ApplicationInfo.Mode -ne 'Fullscreen') { return }
    $fp = Get-AbrirUltimosPreset
    if ($fp) { $PlayniteApi.MainView.ApplyFilterPreset($fp) }
}
