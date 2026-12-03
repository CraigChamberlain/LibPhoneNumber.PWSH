Measure-PlatyPSMarkdown -Path ./docs/LibPhoneNumber.PWSH/*.md |
    Where-Object Filetype -match 'CommandHelp' |
    Import-MarkdownCommandHelp -Path {$_.FilePath} |
    Update-MarkdownModuleFile -Path ./docs/LibPhoneNumber.PWSH/LibPhoneNumber.PWSH.md