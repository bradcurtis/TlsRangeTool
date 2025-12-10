function Load-TlsRangeToolConfig {
    param([string]$Path = "$PSScriptRoot/../TlsRangeTool.properties")

    $props = @{}
    Get-Content $Path | ForEach-Object {
        $_ = $_.Trim()
        if ($_ -and -not $_.StartsWith("#")) {
            $parts = $_ -split "=", 2
            if ($parts.Count -eq 2) {
                $props[$parts[0].Trim()] = $parts[1].Trim()
            }
        }
    }
    return $props
}
