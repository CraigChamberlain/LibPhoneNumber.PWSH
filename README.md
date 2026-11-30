# LibPhoneNumber.PWSH

Exposes [libphonenumber-csharp](https://twcclegg.github.io/libphonenumber-csharp/docs/) C# port of Google's [libphonenumber library](https://github.com/google/libphonenumber). 

Includes some helper Cmdlets with auto-complete and validation on constrained parameters:
- ConvertTo-PhoneNumber
- Test-PhoneNumber
- Get-PhoneNumberUtil
- Format-PhoneNumber

## Install

````pwsh
Install-Module LibPhoneNumber.PWSH
````

## Examples

### As per Send-MailMessage API
````pwsh
[pscustomobject]@{PhoneNumber = "0117 496 0123"; DefaultRegion = "GB"} | 
            ConvertTo-PhoneNumber | 
            Format-PhoneNumber 

# > "+01174960123"

"0044 0117 496 0123" | 
            ConvertTo-PhoneNumber  -DefaultRegion "GB" | 
            Format-PhoneNumber -NumberFormat INTERNATIONAL
# > "+44 117 496 0123" 
````
      
For a more complete set of examples please browse he [tests](https://github.com/CraigChamberlain/LibPhoneNumber.PWSH/tree/main/LibPhoneNumber.PWSH/tests) directory.