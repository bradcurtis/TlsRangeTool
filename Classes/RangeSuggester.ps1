class RangeSuggester {
    [IpRange[]]$Ranges

    RangeSuggester([IpRange[]]$ranges) {
        # Sort ranges by start IP numeric value
        $this.Ranges = $ranges | Sort-Object { 
            [BitConverter]::ToUInt32(
                ([System.Net.IPAddress]::Parse($_.Start).GetAddressBytes() | ForEach-Object {$_}) ,0
            ) 
        }
    }

    [IpRange] GetFreeRange([int]$size = 1) {
        if (-not $this.Ranges -or $this.Ranges.Count -eq 0) {
            # Default free range if no ranges loaded
            return [IpRange]::new("10.0.0.0", "10.0.0.$($size - 1)")
        }

        # Iterate through ranges to find gap
        for ($i = 0; $i -lt $this.Ranges.Count - 1; $i++) {
            $currentEnd = [BitConverter]::ToUInt32(
                ([System.Net.IPAddress]::Parse($this.Ranges[$i].End).GetAddressBytes() | ForEach-Object {$_}) ,0
            )
            $nextStart = [BitConverter]::ToUInt32(
                ([System.Net.IPAddress]::Parse($this.Ranges[$i+1].Start).GetAddressBytes() | ForEach-Object {$_}) ,0
            )

            $gap = $nextStart - $currentEnd - 1
            if ($gap -ge $size) {
                $startIP = [System.Net.IPAddress]::new([BitConverter]::GetBytes($currentEnd + 1)).ToString()
                $endIP   = [System.Net.IPAddress]::new([BitConverter]::GetBytes($currentEnd + $size)).ToString()
                return [IpRange]::new($startIP, $endIP)
            }
        }

        # If no gap found, suggest after last range
        $lastEnd = [BitConverter]::ToUInt32(
            ([System.Net.IPAddress]::Parse($this.Ranges[-1].End).GetAddressBytes() | ForEach-Object {$_}) ,0
        )
        $startIP = [System.Net.IPAddress]::new([BitConverter]::GetBytes($lastEnd + 1)).ToString()
        $endIP   = [System.Net.IPAddress]::new([BitConverter]::GetBytes($lastEnd + $size)).ToString()
        return [IpRange]::new($startIP, $endIP)
    }
}
