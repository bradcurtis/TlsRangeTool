function New-IpRange {
    param(
        [string]$Expression
    )

    # Single IP
    if ([System.Net.IPAddress]::TryParse($Expression, [ref]$null)) {
        return [IpRange]::new($Expression, $Expression)
    }

    # Range like 10.0.0.1 - 10.0.0.10
    elseif ($Expression -match '^\s*(\d{1,3}(\.\d{1,3}){3})\s*-\s*(\d{1,3}(\.\d{1,3}){3})\s*$') {
        $startIP = $matches[1]
        $endIP   = $matches[3]
        return [IpRange]::new($startIP, $endIP)
    }

    # CIDR like 10.0.0.0/28
    elseif ($Expression -match '^(\d{1,3}(\.\d{1,3}){3})/(\d{1,2})$') {
        $baseIP = $matches[1]
        $prefix = [int]$matches[3]

        # Convert IP to UInt32
        $bytes = [System.Net.IPAddress]::Parse($baseIP).GetAddressBytes()
        [Array]::Reverse($bytes)
        $ipInt = [BitConverter]::ToUInt32($bytes, 0)

        # Compute network and broadcast addresses
        $mask = ([math]::Pow(2,32) - 1) - ([math]::Pow(2,(32-$prefix)) - 1)
        $network = $ipInt -band [uint32]$mask
        $broadcast = $network + [uint32]([math]::Pow(2,(32-$prefix)) - 1)

        # Convert back to IP strings
        $startIP = [System.Net.IPAddress]::new([BitConverter]::GetBytes([uint32]$network)).ToString()
        $endIP   = [System.Net.IPAddress]::new([BitConverter]::GetBytes([uint32]$broadcast)).ToString()

        return [IpRange]::new($startIP, $endIP)
    }

    else {
        throw "Invalid IP expression: $Expression"
    }
}
