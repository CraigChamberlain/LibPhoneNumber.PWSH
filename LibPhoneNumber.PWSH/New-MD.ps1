$newMarkdownCommandHelpSplat = @{
    ModuleInfo = Get-Module -Name 'LibPhoneNumber.PWSH'
    OutputFolder = './helpfiles'
    WithModulePage = $true
}
New-MarkdownCommandHelp @newMarkdownCommandHelpSplat