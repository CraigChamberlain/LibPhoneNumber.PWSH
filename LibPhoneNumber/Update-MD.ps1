
Measure-PlatyPSMarkdown -Path ./helpfiles/LibPhoneNumber.PWSH/*.md
    Where-Object Filetype -match 'CommandHelp' |
    Update-MarkdownCommandHelp -Path {$_.FilePath}