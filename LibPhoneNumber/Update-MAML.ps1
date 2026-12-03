Measure-PlatyPSMarkdown -Path .\helpfiles\LibPhoneNumber.PWSH\*.md |
    Where-Object Filetype -match 'CommandHelp' |
    Import-MarkdownCommandHelp -Path {$_.FilePath} |
    Export-MamlCommandHelp -OutputFolder .\MAML -Force |
    Move-Item -Destination ".\en-GB\" -Force
