---
document type: cmdlet
external help file: LibPhoneNumber.PWSH.dll-Help.xml
HelpUri: ''
Locale: en-GB
Module Name: LibPhoneNumber.PWSH
ms.date: 12/30/2026
PlatyPS schema version: 2024-05-01
title: Get-PhoneNumberCarrier
---

# Get-PhoneNumberCarrier

## SYNOPSIS

Convenience Cmdlet for PhoneNumberToCarrierMapper.GetNameForNumber(PhoneNumber, Locale),
PhoneNumberToCarrierMapper.GetSafeDisplayName(PhoneNumber, Locale) and
PhoneNumberToCarrierMapper.GetNameForValidNumber(PhoneNumber, Locale)

## SYNTAX

### Default (Default)

```
Get-PhoneNumberCarrier [-PhoneNumber] <PhoneNumber> [[-DefaultLocale] <Locale>] [-ValidateNumber]
 [-ErrorsAsEmptyString]
```

### Safe

```
Get-PhoneNumberCarrier [-PhoneNumber] <PhoneNumber> [[-DefaultLocale] <Locale>]
 [-ErrorsAsEmptyString] [-OnlySafe]
```

## ALIASES

## DESCRIPTION

Gets the name of the carrier for the given mobile/pager number, in the language provided.

## EXAMPLES

### With E164 string number

```powershell
 "+440117 496 0123" | Test-PhoneNumberCarrier -DefaultLocale English
```     

### With All Named Parameters and PhoneNumber Object

```powershell
$PhoneNumber = ConvertTo-PhoneNumber -PhoneNumber "+440117 496 0123" 
Test-PhoneNumberCarrier $PhoneNumber -PhoneNumber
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

### -OnlySafe

Causes the use of the PhoneNumberToCarrierMapper.GetSafeDisplayName(PhoneNumber, Locale) method.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: Safe
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -PhoneNumber

The phone number that we want to find the carrier of.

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

Uses the PhoneNumberToCarrierMapper.GetNameForNumber(PhoneNumber, Locale) method, otherwise PhoneNumberToCarrierMapper.GetNameForValidNumber(PhoneNumber, Locale)
 is used and pre-validation is assumed.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: Default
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

A carrier name for the given phone number.

## NOTES

## RELATED LINKS

- [PhoneNumbers.PhoneNumberToCarrierMapper](https://twcclegg.github.io/libphonenumber-csharp/docs/api/PhoneNumbers.PhoneNumberToCarrierMapper.html)
- [PhoneNumbers.Locale](https://twcclegg.github.io/libphonenumber-csharp/docs/api/PhoneNumbers.Locale.html)

