class IpRange {
    [string]$Start
    [string]$End

    # PS 5.1: both parameters required; cannot have defaults
    IpRange([string]$startIP, [string]$endIP) {
        if (-not $endIP) { $endIP = $startIP }

        if ($startIP -match '^(\d{1,3}(\.\d{1,3}){3})/(\d{1,2})$') {
            $baseIP = $matches[1]
            $prefix = [int]$matches[3]

            # Convert IP to uint32 (little-endian)
            $bytes = [System.Net.IPAddress]::Parse($baseIP).GetAddressBytes()
            [Array]::Reverse($bytes)
            $ipInt = [BitConverter]::ToUInt32($bytes,0)

            # Compute network & broadcast
            $mask = [uint32](0xFFFFFFFF - ([math]::Pow(2,32-$prefix)-1))
            $network = $ipInt -band $mask
            $broadcast = $network + ([uint32]0xFFFFFFFF - $mask)

            # Convert back to IP string
            $startBytes = [BitConverter]::GetBytes($network)
            [Array]::Reverse($startBytes)
            $this.Start = [System.Net.IPAddress]::new($startBytes).ToString()

            $endBytes = [BitConverter]::GetBytes($broadcast)
            [Array]::Reverse($endBytes)
            $this.End = [System.Net.IPAddress]::new($endBytes).ToString()
        } else {
            $this.Start = $startIP
            $this.End = $endIP
        }
    }

    [string] ToString() {
        return "$($this.Start) - $($this.End)"
    }
}
