function Get-TlsRanges {
    param(
        [string]$CsvFilePath,
        [ScriptBlock]$Logger = { Write-Host "[LOG] $_" }
    )

    if (-not (Test-Path $CsvFilePath)) {
        & $Logger "CSV file not found: $CsvFilePath"
        return @()
    }

    $ranges = @()

    # Import CSV assuming it has a column named 'Expression'
    $csv = Import-Csv -Path $CsvFilePath
    foreach ($row in $csv) {
        if (-not $row.Expression) {
            & $Logger "Skipping row with missing Expression column"
            continue
        }

        $expression = $row.Expression.Trim()
        if (-not $expression) { continue }

        try {
            $range = New-IpRange $expression
            $ranges += $range
            & $Logger "Created IP range $($range.ToString())"
        } catch {
            & $Logger "Failed to parse expression '$expression': $_"
        }
    }

    return $ranges
}
