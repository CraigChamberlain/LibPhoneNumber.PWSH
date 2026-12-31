---
document type: cmdlet
external help file: LibPhoneNumber.PWSH.dll-Help.xml
HelpUri: ''
Locale: en-GB
Module Name: LibPhoneNumber.PWSH
ms.date: 12/30/2026
PlatyPS schema version: 2024-05-01
title: Get-PhoneNumberLocation
---

# Get-PhoneNumberLocation

## SYNOPSIS

Convenience Cmdlet for PhoneNumberOfflineGeocoder.GetDescriptionForNumber(PhoneNumber, Locale) and
PhoneNumberOfflineGeocoder.GetDescriptionForValidNumber(PhoneNumber, Locale)

## SYNTAX

### __AllParameterSets

```
Get-PhoneNumberLocation [-PhoneNumber] <PhoneNumber> [[-DefaultLocale] <Locale>] [-ValidateNumber]
 [-ErrorsAsEmptyString]
```

## ALIASES

## DESCRIPTION

Returns a text description for the given phone number, in the language provided. The description might consist of the name of the country where the phone number is from, or the name of the geographical area the phone number is from if more detailed information is available.

## EXAMPLES

### With E164 string number

```powershell
 "+440117 496 0123" | Get-PhoneNumberLocation -DefaultLocale English
```     

### With All Named Parameters and PhoneNumber Object

```powershell
$PhoneNumber = ConvertTo-PhoneNumber -PhoneNumber "+440117 496 0123" 
 Get-PhoneNumberLocation $PhoneNumber -PhoneNumber
```     

## PARAMETERS

### -DefaultLocale

The language code in which the name should be written.

```yaml
Type: PhoneNumbers.Locale
DefaultValue: 'English'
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
AcceptedValues: ['English','French','German','Italian','Korean','Language','SimplifiedChinese']
HelpMessage: ''
```

### -ErrorsAsEmptyString

The libphonenumber-csharp methods return an empty string on error.  This behaviour is restored by this switch.  Otherwise, errors will be written to the host and the cmdlet return null.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 3
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -PhoneNumber

The phone number that we want to find the location of.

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

### -ValidateNumber

Causes the uses the PhoneNumberOfflineGeocoder.GetDescriptionForNumber(PhoneNumber, Locale) method.  Otherwise validity is assumed and the
PhoneNumberOfflineGeocoder.GetDescriptionForValidNumber(PhoneNumber, Locale) method is used.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 2
  IsRequired: false
  ValueFromPipeline: false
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

### PhoneNumbers.Locale

Object from the libphonenumber-csharp library.

### System.Management.Automation.SwitchParameter

Cmdlet Flag

## OUTPUTS

### System.String

A text description for the given language code for the given phone number, or an error if the number could come from multiple countries, or the country code is invalid.

## NOTES

## RELATED LINKS

- [PhoneNumbers.PhoneNumberOfflineGeocoder](https://twcclegg.github.io/libphonenumber-csharp/docs/api/PhoneNumbers.PhoneNumberOfflineGeocoder.html)
- [PhoneNumbers.Locale](https://twcclegg.github.io/libphonenumber-csharp/docs/api/PhoneNumbers.Locale.html)



