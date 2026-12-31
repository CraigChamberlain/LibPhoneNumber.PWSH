# LibPhoneNumber.PWSH

Exposes [libphonenumber-csharp](https://twcclegg.github.io/libphonenumber-csharp/docs/) C# port of Google's [libphonenumber library](https://github.com/google/libphonenumber). 

Docs are avaialable here @ [project site](https://craigchamberlain.github.io/LibPhoneNumber.PWSH/)

Includes some helper Cmdlets with auto-complete and validation on constrained parameters:
- ConvertTo-PhoneNumber
- Test-PhoneNumber
- Get-PhoneNumberUtil
- Format-PhoneNumber
- Get-PhoneNumberCarrier
- Get-PhoneNumberLocation
- Get-PhoneNumberTimeZone
- Get-PhoneNumberTimeZoneMapper
- Get-PhoneNumberOfflineGeocoder
- Get-PhoneNumberCarrierMapper

## Install

````pwsh
Install-Module LibPhoneNumber.PWSH
````

## Examples

### With Named Parameters
````pwsh
[pscustomobject]@{PhoneNumber = "0117 496 0123"; DefaultRegion = "GB"} | 
            ConvertTo-PhoneNumber | 
            Format-PhoneNumber 

# > "+01174960123"
````

### With Phone number as a value or value array
````pwsh
@("0044 0117 496 0123") | 
            ConvertTo-PhoneNumber -DefaultRegion "GB" | 
            Format-PhoneNumber -NumberFormat INTERNATIONAL

# > "+44 117 496 0123" 
````

### With -ValidateNumber Switch
````pwsh
ConvertTo-PhoneNumber -PhoneNumber "2024561111" -DefaultRegion "GB" -ValidateNumber

# > ValidationMetadataException
# > ConvertTo-PhoneNumber: Comination of PhoneNumber: 2024561111 and DefaultRegion: GB produce an invalid PhoneNumber object.
````


### With No DefaultRegion. E164 Format Assumed 
````pwsh
ConvertTo-PhoneNumber -PhoneNumber "+12024561111" 
````
      
For a more complete set of examples please browse the [tests](https://github.com/CraigChamberlain/LibPhoneNumber.PWSH/tree/master/LibPhoneNumber/tests) directory.