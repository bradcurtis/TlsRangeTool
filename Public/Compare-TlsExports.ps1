function Compare-TlsExports {
    param(
        [string]$FileA,
        [string]$FileB
    )

    $parser = [TlsExportParser]::new()

    $A = $parser.Parse($FileA)
    $B = $parser.Parse($FileB)

    $onlyA = Compare-Object $A $B -Property Lower,Upper -PassThru | Where-Object SideIndicator -eq '<='
    $onlyB = Compare-Object $A $B -Property Lower,Upper -PassThru | Where-Object SideIndicator -eq '=>'

    return [PSCustomObject]@{
        OnlyInA = $onlyA
        OnlyInB = $onlyB
    }
}
