---
document type: cmdlet
external help file: LibPhoneNumber.PWSH.dll-Help.xml
HelpUri: ''
Locale: en-GB
Module Name: LibPhoneNumber.PWSH
ms.date: 12/01/2026
PlatyPS schema version: 2024-05-01
title: Format-PhoneNumber
---

# Format-PhoneNumber

## SYNOPSIS

Convenience Cmdlet for PhoneNumberUtil.Format()

## SYNTAX

### __AllParameterSets

```
Format-PhoneNumber [-PhoneNumber] <PhoneNumber> [[-NumberFormat] <PhoneNumberFormat>]
```

## ALIASES

## DESCRIPTION

Formats a phone number in the specified format using default rules. Note that this does not promise to produce a phone number that the user can dial from where they are - although we do format in either 'national' or 'international' format depending on what the client asks for, we do not currently support a more abbreviated format, such as for users in the same "area" who could potentially dial the number without area code. Note that if the phone number has a country calling code of 0 or an otherwise invalid country calling code, we cannot work out which formatting rules to apply so we return the national significant number with no formatting applied.

## EXAMPLES


### With All Named Parameters
```powershell
$PhoneNumber = ConvertTo-PhoneNumber -PhoneNumber "+440117 496 0123" 
Format-PhoneNumber $PhoneNumber -PhoneNumber -NumberFormat INTERNATIONAL
```     

### Value from Pipeline with Default Formatting
```powershell
ConvertTo-PhoneNumber -PhoneNumber "+440117 496 0123" | Format-PhoneNumber
```     
## PARAMETERS

### -NumberFormat

The format the phone number should be formatted into.

```yaml
Type: PhoneNumbers.PhoneNumberFormat
DefaultValue: 'E164'
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 1
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: ['E164', 'INTERNATIONAL', 'NATIONAL', 'RFC3966']
HelpMessage: ''
```

### -PhoneNumber

The phone number to be formatted.

```yaml
Type: PhoneNumbers.PhoneNumber
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: true
  ValueFromPipeline: true
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

### PhoneNumbers.PhoneNumber

Object from the libphonenumber-csharp library.

### PhoneNumbers.PhoneNumberFormat

INTERNATIONAL and NATIONAL formats are consistent with the definition in ITU-T Recommendation E123. For example, the number of the Google Switzerland office will be written as "+41 44 668 1800" in INTERNATIONAL format, and as "044 668 1800" in NATIONAL format. E164 format is as per INTERNATIONAL format but with no formatting applied, e.g. "+41446681800". RFC3966 is as per INTERNATIONAL format, but with all spaces and other separating symbols replaced with a hyphen, and with any phone number extension appended with ";ext=". It also will have a prefix of "tel:" added, e.g. "tel:+41-44-668-1800".

Note: If you are considering storing the number in a neutral format, you are highly advised to use the PhoneNumber class.

## OUTPUTS

### System.String

## NOTES

## RELATED LINKS

- [PhoneNumbers.PhoneNumberUtil](https://twcclegg.github.io/libphonenumber-csharp/docs/api/PhoneNumbers.PhoneNumberUtil.html)
- [PhoneNumbers.PhoneNumberUtil.Format()](
https://twcclegg.github.io/libphonenumber-csharp/docs/api/PhoneNumbers.PhoneNumberUtil.html#PhoneNumbers_PhoneNumberUtil_Format_PhoneNumbers_PhoneNumber_PhoneNumbers_PhoneNumberFormat_)

