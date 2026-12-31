---
document type: cmdlet
external help file: LibPhoneNumber.PWSH.dll-Help.xml
HelpUri: ''
Locale: en-GB
Module Name: LibPhoneNumber.PWSH
ms.date: 12/30/2026
PlatyPS schema version: 2024-05-01
title: Get-PhoneNumberTimeZone
---

# Get-PhoneNumberTimeZone

## SYNOPSIS

Convenience Cmdlet for PhoneNumberToTimeZonesMapper.GetTimeZonesForGeographicalNumber(PhoneNumber) and
PhoneNumberToTimeZonesMapper.GetTimeZonesForNumber(PhoneNumber).

## SYNTAX

### __AllParameterSets

```
Get-PhoneNumberTimeZone [-PhoneNumber] <PhoneNumber> [-ValidateNumber]
```

## ALIASES

## DESCRIPTION

Returns a list of time zones to which a phone number belongs. This method assumes that the number is geo-localizable. We consider fixed-line and mobile numbers possible candidates for geo-localization.

param number a valid phone number for which we want to get the time zones to which it belongs return a list of the corresponding time zones or a single element list with the default unknown time zone if no other time zone was found or if the number was invalid

## EXAMPLES

### With E164 string number

```powershell
 "+440117 496 0123" | Get-PhoneNumberTimeZone -Validate
```     

### With All Named Parameters and PhoneNumber Object

```powershell
$PhoneNumber = ConvertTo-PhoneNumber -PhoneNumber "+440117 496 0123" 
 Get-PhoneNumberTimeZone $PhoneNumber -PhoneNumber
```     
## PARAMETERS

### -PhoneNumber

The phone number that we want to find the TimeZones of.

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

Causes use of the PhoneNumberToTimeZonesMapper.GetTimeZonesForNumber(PhoneNumber) method.  Otherwise validity is assumed and the
 PhoneNumberToTimeZonesMapper.GetTimeZonesForGeographicalNumber(PhoneNumber) method is used.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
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

### System.Management.Automation.SwitchParameter

Cmdlet Flag

## OUTPUTS

### List of System.String

A list of the corresponding time zones or a single element list with the default unknown time zone if no other time zone was found or if the number was invalid

## NOTES

## RELATED LINKS

- [PhoneNumbers.PhoneNumberToTimeZonesMapper](https://twcclegg.github.io/libphonenumber-csharp/docs/api/PhoneNumbers.PhoneNumberToTimeZonesMapper.html)

