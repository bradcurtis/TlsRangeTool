class TlsRangeToolParams {
    [string]$CsvFilePath
    [int]$FreeCount
    [ScriptBlock]$Logger

    TlsRangeToolParams([string]$csvFilePath, [int]$freeCount, [ScriptBlock]$logger) {
        $this.CsvFilePath = $csvFilePath
        $this.FreeCount   = $freeCount
        $this.Logger      = $logger
    }
}
