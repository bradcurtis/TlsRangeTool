# Load Classes
. "$PSScriptRoot\Classes\IpRange.ps1"
. "$PSScriptRoot\Classes\RangeSuggester.ps1"

# Load Public Functions
Get-ChildItem "$PSScriptRoot\Public\*.ps1" | ForEach-Object {
    . $_.FullName
}

Export-ModuleMember -Function * -Alias *
