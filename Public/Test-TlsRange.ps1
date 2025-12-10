function Test-TlsRange {
    param(
        [Parameter(Mandatory)]
        [IpRange]$Range,

        [Parameter(Mandatory)]
        [IpRange[]]$Ranges,

        [ScriptBlock]$Logger = { param($msg) Write-Host "[LOG] $msg" }
    )

    $checker = [RangeChecker]::new($Logger)
    return $checker.TestRange($Range, $Ranges)
}
