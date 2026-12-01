
Measure-PlatyPSMarkdown -Path ./docs/LibPhoneNumber.PWSH/*.md
    Where-Object Filetype -match 'CommandHelp' |
    Update-MarkdownCommandHelp -Path {$_.FilePath}