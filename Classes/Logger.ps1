function Init-Logger {
    param(
        [Hashtable]$Config
    )

    # Map log levels to numbers for easy comparison
    $levelMap = @{
        "DEBUG" = 1
        "INFO"  = 2
        "WARN"  = 3
        "ERROR" = 4
    }

    $currentLevel = $levelMap[$Config["LogLevel"].ToUpper()]
    $outputType   = $Config["LogOutput"]
    $logFile      = $Config["LogFile"]

    return {
        param(
            [string]$Message,
            [string]$Level = "INFO"
        )

        $levelNum = $levelMap[$Level.ToUpper()]
        if ($levelNum -lt $currentLevel) {
            return
        }

        $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
        $line = "[$timestamp][$Level] $Message"

        switch ($outputType.ToUpper()) {
            "CONSOLE" { Write-Host $line }
            "FILE"    { Add-Content -Path $logFile -Value $line }
            "BOTH"    { Write-Host $line; Add-Content -Path $logFile -Value $line }
        }
    }
}
