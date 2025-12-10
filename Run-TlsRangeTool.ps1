# Test-IPRange.Tests.ps1
# Pester 3.4 compatible tests for IpRange class

# Load the class
. "C:\Development\TlsRangeTool\classes\IpRange.ps1"

Describe "IpRange Class Tests" {

    Context "Single IP" {
        It "Parses single IP correctly" {
            $r1 = New-Object IpRange -ArgumentList @("10.0.0.1","10.0.0.1")
            $r1.Start | Should -Be "10.0.0.1"
            $r1.End   | Should -Be "10.0.0.1"
            $r1.ToString() | Should -Be "10.0.0.1 - 10.0.0.1"
        }
    }

    Context "IP Range" {
        It "Parses start and end IP correctly" {
            $r2 = New-Object IpRange -ArgumentList @("10.0.0.1","10.0.0.5")
            $r2.Start | Should -Be "10.0.0.1"
            $r2.End   | Should -Be "10.0.0.5"
            $r2.ToString() | Should -Be "10.0.0.1 - 10.0.0.5"
        }
    }

    Context "CIDR Range" {
        It "Parses /30 CIDR correctly" {
            $r3 = New-Object IpRange -ArgumentList @("10.0.0.0","10.0.0.0/30")
            $r3.Start | Should -Be "10.0.0.0"
            $r3.End   | Should -Be "10.0.0.3"
            $r3.ToString() | Should -Be "10.0.0.0 - 10.0.0.3"
        }
    }

    Context "IP Range Detection" {
        # Example: check if an IP is inside a range
        It "Detects IP inside range" {
            $range = New-Object IpRange -ArgumentList @("10.0.0.1","10.0.0.5")
            $ip = [System.Net.IPAddress]::Parse("10.0.0.3")
            $start = [System.Net.IPAddress]::Parse($range.Start)
            $end   = [System.Net.IPAddress]::Parse($range.End)
            
            ($ip.Address -ge $start.Address -and $ip.Address -le $end.Address) | Should -Be $true
        }

        It "Detects IP outside range" {
            $range = New-Object IpRange -ArgumentList @("10.0.0.1","10.0.0.5")
            $ip = [System.Net.IPAddress]::Parse("10.0.0.10")
            $start = [System.Net.IPAddress]::Parse($range.Start)
            $end   = [System.Net.IPAddress]::Parse($range.End)
            
            ($ip.Address -ge $start.Address -and $ip.Address -le $end.Address) | Should -Be $false
        }
    }
}
