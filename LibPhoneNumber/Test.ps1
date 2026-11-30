param(
	[switch] $JustTest
)

if  (!$JustTest){
dotnet publish "$PSScriptRoot" -c Release
}
Import-Module "$PSScriptRoot/bin/Release/net10.0/publish/LibPhoneNumber.PWSH.psd1"

Invoke-Pester "$PSScriptRoot/tests"
