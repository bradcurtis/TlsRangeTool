class TlsExportParser {
    [ScriptBlock]$Logger

    TlsExportParser([ScriptBlock]$logger) {
        $this.Logger = $logger
    }

    [IpRange[]] Parse([string]$Path) {
        & $this.Logger "Parsing TLS export CSV: $Path"
        $raw = Import-Csv -Path $Path
        $list = @()

        foreach ($row in $raw) {
            if ($row.LowerBound -and $row.LowerBound -notlike "#TYPE*") {
                try {
                    $lower = [IPAddress]::Parse($row.LowerBound.Trim())
                    $upper = [IPAddress]::Parse($row.UpperBound.Trim())
                    $range = [IpRange]::new($lower, $upper, $this.Logger)
                    $list += $range
                    & $this.Logger "Added range: $($range.ToString())"
                }
                catch {
                    & $this.Logger "Failed to parse row: LowerBound='$($row.LowerBound)', UpperBound='$($row.UpperBound)'. Error: $_"
                }
            }
        }

        return $list | Sort-Object {
            $bytes = $_.Lower.GetAddressBytes()
            [Array]::Reverse($bytes)
            [BitConverter]::ToUInt32($bytes,0)
        }
    }
}
