function OnApplicationStarted()
{
    if ($PlayniteApi.ApplicationInfo.Mode -ne 'Fullscreen') { return }
    $fp = $PlayniteApi.Database.FilterPresets | Where-Object { $_.Name -eq '00 Ultimos jogados' } | Select-Object -First 1
    if ($fp) { $PlayniteApi.MainView.ApplyFilterPreset($fp) }
}