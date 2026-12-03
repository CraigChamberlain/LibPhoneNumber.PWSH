$helpfilesroot = "helpfiles"
$module = "LibPhoneNumber.PWSH"

function Get-ContentWithoutHeader {
    param(
        $path
    )

    $doc = Get-Content $path -Encoding UTF8
    $start = $end = -1

    # search the first 30 lines for the Yaml header
    # no yaml header in our docset will ever be that long

    for ($x = 0; $x -lt 30; $x++) {
        if ($doc[$x] -eq '---') {
            if ($start -eq -1) {
                $start = $x
            }
            else {
                if ($end -eq -1) {
                    $end = $x + 1
                    break
                }
            }
        }
    }
    if ($end -gt $start) {
        Write-Output ($doc[$end..$($doc.count)] -join ([Environment]::Newline))
    }
    else {
        Write-Output ($doc -join "`r`n")
    }
}

Mkdir ./mdbook -erroraction ignore
rm ./mdbook/src -recurse -erroraction ignore
Mkdir ./mdbook/src -erroraction ignore


$Summary = [system.text.stringbuilder]::new("# Summary")
$Summary.AppendLine() > $null

$helpfilesdir = Join-Path $helpfilesroot $module
$moduleREADME = Join-Path $helpfilesdir "$module.md"

ContentWithoutHeader -Path (Join-Path $module $moduleREADME | Get-Item ).Fullname | 
    Out-File "./mdbook/src/$module-Module.md" -Force

$Summary.AppendLine("[$module Module]($module-Module.md)") > $null
$Summary.AppendLine("# Cmdlets") > $null
$Summary.AppendLine("---") > $null
Get-ChildItem (Join-Path $module $helpfilesdir) | 
    Where-Object {$_.BaseName -ne $module} |
    ForEach-Object {
       ContentWithoutHeader -Path $_.Fullname | Out-File "./mdbook/src/$($_.Name)" -Force
    $Summary.Append("[") > $null
    $Summary.Append($_.Basename) > $null
    $Summary.Append("](") > $null
    $Summary.Append($_.Name) > $null
    $Summary.AppendLine(")") > $null
    }

$Summary.Tostring() | Out-File "./mdbook/src/SUMMARY.md" -Force 

mdbook build mdbook/ --dest-dir ../docs