function Get-TlsFreeRange {
    param(
        [Parameter(Mandatory)]
        [IpRange[]]$Ranges,

        [Parameter(Mandatory)]
        [int]$Size,

        [ScriptBlock]$Logger = { param($msg) Write-Host "[LOG] $msg" }
    )

    $suggester = [RangeSuggester]::new($Logger)
    return $suggester.GetFreeRange($Ranges, $Size)
}
