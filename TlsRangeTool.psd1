@{
    # Script module or binary module file associated with this manifest.
    RootModule = 'TlsRangeTool.psm1'

    # Version number of this module.
    ModuleVersion = '1.0.0'

    # ID used to uniquely identify this module
    GUID = 'b2d1a3f8-4c7e-4c52-9c9e-2f5f9d6e7e01'

    # Author of this module
    Author = 'Your Name'

    # Company or vendor of this module
    CompanyName = 'Your Company'

    # Copyright statement for this module
    Copyright = '(c) 2025 Your Company. All rights reserved.'

    # Description of the functionality provided by this module
    Description = 'TLS Range Tool for Exchange Server exports: parse, check IPs and ranges, suggest free ranges, compare exports, with OO design and logging.'

    # Minimum version of PowerShell required
    PowerShellVersion = '5.1'

    # Modules required by this module
    RequiredModules = @()

    # Assemblies required by this module
    RequiredAssemblies = @()

    # Functions to export from this module
    FunctionsToExport = @(
        'Get-TlsRanges',
        'Test-TlsIp',
        'Test-TlsRange',
        'Get-TlsFreeRange',
        'Compare-TlsExports'
    )

    # Cmdlets to export from this module
    CmdletsToExport = @()

    # Variables to export from this module
    VariablesToExport = @()

    # Aliases to export from this module
    AliasesToExport = @()

    # Private data for internal use
    PrivateData = @{
        PSData = @{
            Tags = @('Exchange','TLS','IP','IPRange','PowerShell','Network')
            ProjectUri = 'https://yourcompany.com/TlsRangeTool'
            LicenseUri = 'https://yourcompany.com/license'
            ReleaseNotes = @('1.0.0 - Initial release with full OO design, logging, and unit tests.')
        }
    }
}
