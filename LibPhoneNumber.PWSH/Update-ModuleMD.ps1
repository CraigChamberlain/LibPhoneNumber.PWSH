Measure-PlatyPSMarkdown -Path ./helpfiles/LibPhoneNumber.PWSH/*.md |
    Where-Object Filetype -match 'CommandHelp' |
    Import-MarkdownCommandHelp -Path {$_.FilePath} |
    Update-MarkdownModuleFile -Path ./helpfiles/LibPhoneNumber.PWSH/LibPhoneNumber.PWSH.md