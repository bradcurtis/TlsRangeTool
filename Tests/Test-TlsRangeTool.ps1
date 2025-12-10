# Load Config
. "..\Public\Load-Config.ps1"
$config = Load-TlsRangeToolConfig -Path "..\TlsRangeTool.properties"

# Init Logger
. "..\Public\Init-Logger.ps1"
$logger = Init-Logger -Config $config

# Load classes
. "..\Classes\IpRange.ps1"
. "..\Classes\RangeSuggester.ps1"

# Load CSV ranges
. "..\Public\Get-TlsRanges.ps1"
$ranges = Get-TlsRanges -Path "..\tls-export.csv" -Logger $logger

# Initialize suggester
$suggester = [RangeSuggester]::new($logger)

# Test free range suggestion
$freeRange = $suggester.GetFreeRange($ranges, 3)
$logger.Invoke("Suggested free range: $($freeRange.Start) - $($freeRange.End)", "INFO")
