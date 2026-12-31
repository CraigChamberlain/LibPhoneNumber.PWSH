---
document type: cmdlet
external help file: LibPhoneNumber.PWSH.dll-Help.xml
HelpUri: ''
Locale: en-GB
Module Name: LibPhoneNumber.PWSH
ms.date: 12/01/2026
PlatyPS schema version: 2024-05-01
title: Test-PhoneNumber
---

# Test-PhoneNumber


## SYNOPSIS

Convenience Cmdlet for PhoneNumberUtil.IsValidNumber()

## SYNTAX

### __AllParameterSets

```
Test-PhoneNumber [-PhoneNumber] <PhoneNumber>
```

## ALIASES


## DESCRIPTION

Tests whether a phone number matches a valid pattern. Note this doesn't verify the number is actually in use, which is impossible to tell by just looking at a number itself.

## EXAMPLES

### With E164 string number

```powershell
 "+440117 496 0123" | Test-PhoneNumber 
```     

### With All Named Parameters and PhoneNumber Object

```powershell
$PhoneNumber = ConvertTo-PhoneNumber -PhoneNumber "+440117 496 0123" 
Test-PhoneNumber $PhoneNumber -PhoneNumber
```     

## PARAMETERS

### -PhoneNumber

The phone number that we want to validate.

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

## OUTPUTS

### System.Boolean

A bool that indicates whether the number is of a valid pattern.

## NOTES

## RELATED LINKS

- [PhoneNumbers.PhoneNumberUtil](https://twcclegg.github.io/libphonenumber-csharp/docs/api/PhoneNumbers.PhoneNumberUtil.html)
- [PhoneNumbers.PhoneNumberUtil.IsValidNumber()](https://twcclegg.github.io/libphonenumber-csharp/docs/api/PhoneNumbers.PhoneNumberUtil.html#PhoneNumbers_PhoneNumberUtil_IsValidNumber_PhoneNumbers_PhoneNumber_)


