# ManualTlsChecker.ps1
# Load your IP range class and TLS checker functions
. "C:\Development\TlsRangeTool\classes\IpRange.ps1"
. "C:\Development\TlsRangeTool\TlsChecker.ps1"

# Import the CSV
$IpList = Import-Csv "C:\Development\TlsRangeTool\tests\SampleIPs.csv" | ForEach-Object { $_.Expression }

# Convert all entries into IpRange objects
$Ranges = @()
foreach ($entry in $IpList) {
    if ($entry -match "-") {
        # Dash range
        $parts = $entry -split "-"
        $Ranges += [IpRange]::new($parts[0], $parts[1])
    } elseif ($entry -match "/") {
        # CIDR
        $Ranges += [IpRange]::new($entry, $entry)  # Second parameter optional for CIDR
    } else {
        # Single IP
        $Ranges += [IpRange]::new($entry, $entry)
    }
}

# Test IPs
$TestIPs = @(
    "192.168.1.10",  # single IP
    "192.168.1.22",  # inside range
    "192.168.2.2"    # inside CIDR
)

foreach ($ip in $TestIPs) {
    Write-Host "`nTesting IP: $ip" -ForegroundColor Cyan
    foreach ($range in $Ranges) {
        if ($range.Contains($ip)) {
            Write-Host "$ip is inside range $($range.ToString())" -ForegroundColor Green
        } else {
            Write-Host "$ip is NOT inside range $($range.ToString())" -ForegroundColor Yellow
        }
    }

    # Optionally, run TLS checker
    try {
        Test-TlsRange -Target $ip
    } catch {
        Write-Warning "Failed TLS check for $ip : $_"
    }
}
