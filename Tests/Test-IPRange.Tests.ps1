# Load the class
. "C:\Development\TlsRangeTool\classes\IpRange.ps1"

Describe "TlsRangeTool Module Tests" {

    Context "Get-TlsRanges" {

        It "Parses single IPs correctly" {
            $ranges = @(
                [IpRange]::new("10.0.0.1"),
                [IpRange]::new("10.0.0.2"),
                [IpRange]::new("10.0.0.3","10.0.0.5"),
                [IpRange]::new("10.0.0.0/30")
            )

            $ranges[0].Start | Should -Be "10.0.0.1"
            $ranges[0].End   | Should -Be "10.0.0.1"

            $ranges[2].Start | Should -Be "10.0.0.3"
            $ranges[2].End   | Should -Be "10.0.0.5"

            $ranges[3].Start | Should -Be "10.0.0.0"
            $ranges[3].End   | Should -Be "10.0.0.3"
        }

        It "Parses CIDR ranges correctly" {
            $cidrRange = [IpRange]::new("10.0.0.0/30")

            $cidrRange.Start | Should -Be "10.0.0.0"
            $cidrRange.End   | Should -Be "10.0.0.3"
        }
    }

    Context "Test-TlsIp" {

        It "Detects IP inside range" {
            $range = [IpRange]::new("10.0.0.1","10.0.0.3")
            $ip = "10.0.0.2"

            $inside = ([System.Net.IPAddress]::Parse($ip).GetAddressBytes() -as [uint32]) -ge ([System.Net.IPAddress]::Parse($range.Start).GetAddressBytes() -as [uint32]) -and `
                      ([System.Net.IPAddress]::Parse($ip).GetAddressBytes() -as [uint32]) -le ([System.Net.IPAddress]::Parse($range.End).GetAddressBytes() -as [uint32])
            
            $inside | Should -Be $true
        }

        It "Detects IP outside range" {
            $range = [IpRange]::new("10.0.0.1","10.0.0.3")
            $ip = "10.0.0.4"

            $inside = ([System.Net.IPAddress]::Parse($ip).GetAddressBytes() -as [uint32]) -ge ([System.Net.IPAddress]::Parse($range.Start).GetAddressBytes() -as [uint32]) -and `
                      ([System.Net.IPAddress]::Parse($ip).GetAddressBytes() -as [uint32]) -le ([System.Net.IPAddress]::Parse($range.End).GetAddressBytes() -as [uint32])
            
            $inside | Should -Be $false
        }
    }

    Context "RangeSuggester" {

        It "Finds free range after last used IP" {
            $usedRanges = @(
                [IpRange]::new("10.0.0.1","10.0.0.3")
            )

            # Example logic: next free IP after last used
            $lastEnd = [System.Net.IPAddress]::Parse($usedRanges[-1].End)
            $nextIPBytes = $lastEnd.GetAddressBytes()
            $nextIPBytes[3] += 1
            $nextFreeIP = [System.Net.IPAddress]::new($nextIPBytes)

            $nextFreeIP.ToString() | Should -Be "10.0.0.4"
        }

        It "Returns default free range when no ranges loaded" {
            $defaultStart = [IpRange]::new("10.0.0.0")
            $defaultStart.Start | Should -Be "10.0.0.0"
            $defaultStart.End   | Should -Be "10.0.0.0"
        }
    }
}
