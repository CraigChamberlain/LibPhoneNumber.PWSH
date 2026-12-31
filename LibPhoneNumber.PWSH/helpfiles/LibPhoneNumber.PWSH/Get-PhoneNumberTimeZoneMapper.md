---
document type: cmdlet
external help file: LibPhoneNumber.PWSH.dll-Help.xml
HelpUri: ''
Locale: en-GB
Module Name: LibPhoneNumber.PWSH
ms.date: 12/30/2026
PlatyPS schema version: 2024-05-01
title: Get-PhoneNumberTimeZoneMapper
---

# Get-PhoneNumberTimeZoneMapper

## SYNOPSIS

Convenience Cmdlet for PhoneNumberToTimeZonesMapper.GetInstance()

## SYNTAX

### __AllParameterSets

```
Get-PhoneNumberTimeZoneMapper
```

## ALIASES

## DESCRIPTION

Gets a PhoneNumberToTimeZonesMapper instance to use in the discovery of a number's Time Zones.

The PhoneNumberToTimeZonesMapper is implemented as a singleton. Therefore, calling this method multiple times will only result in one instance being created.

## EXAMPLES

### Using singleton instance to perfom methods.

```powershell
PhoneNumberTimeZoneMapper = Get-PhoneNumberTimeZoneMapper
PhoneNumberTimeZoneMapper.GetTimeZonesForGeographicalNumber($number)
```     

## PARAMETERS

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

### PhoneNumbers.PhoneNumberToTimeZonesMapper

Object from the libphonenumber-csharp library.

## NOTES


## RELATED LINKS

- [PhoneNumbers.PhoneNumberToTimeZonesMapper](https://twcclegg.github.io/libphonenumber-csharp/docs/api/PhoneNumbers.PhoneNumberToTimeZonesMapper.html)

