class RangeChecker {
    [ScriptBlock]$Logger

    RangeChecker([ScriptBlock]$logger) { $this.Logger = $logger }

    [bool] TestIP([IPAddress]$IP, [IpRange[]]$Ranges) {
        foreach ($r in $Ranges) {
            if ($r.Contains($IP)) { return $true }
        }
        & $this.Logger "$IP not found in any range."
        return $false
    }

    [bool] TestRange([IpRange]$Range, [IpRange[]]$Ranges) {
        foreach ($r in $Ranges) {
            if ($r.Overlaps($Range)) { return $true }
        }
        & $this.Logger "$($Range.ToString()) does not overlap any existing range."
        return $false
    }
}
