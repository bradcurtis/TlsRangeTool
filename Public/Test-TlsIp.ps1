function Test-TlsIp {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory=$true)]
        [string]$IP,

        [Parameter(Mandatory=$true)]
        [IpRange[]]$Ranges
    )

    # Convert input IP to UInt32 for easy comparison
    try {
        $ipBytes = [System.Net.IPAddress]::Parse($IP).GetAddressBytes()
        [Array]::Reverse($ipBytes) # convert to little-endian
        $ipInt = [BitConverter]::ToUInt32($ipBytes,0)
    }
    catch {
        throw "Invalid IP address: $IP"
    }

    foreach ($range in $Ranges) {
        # Convert Start and End to UInt32
        try {
            $startBytes = [System.Net.IPAddress]::Parse($range.Start).GetAddressBytes()
            $endBytes   = [System.Net.IPAddress]::Parse($range.End).GetAddressBytes()
            [Array]::Reverse($startBytes)
            [Array]::Reverse($endBytes)
            $startInt = [BitConverter]::ToUInt32($startBytes,0)
            $endInt   = [BitConverter]::ToUInt32($endBytes,0)
        }
        catch {
            continue
        }

        if ($ipInt -ge $startInt -and $ipInt -le $endInt) {
            return $true
        }
    }

    return $false
}
