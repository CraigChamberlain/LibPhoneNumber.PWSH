---
document type: cmdlet
external help file: LibPhoneNumber.PWSH.dll-Help.xml
HelpUri: ''
Locale: en-GB
Module Name: LibPhoneNumber.PWSH
ms.date: 12/30/2026
PlatyPS schema version: 2024-05-01
title: Get-PhoneNumberOfflineGeocoder
---

# Get-PhoneNumberOfflineGeocoder

## SYNOPSIS

Convenience Cmdlet for PhoneNumberOfflineGeocoder.GetInstance()

## SYNTAX

### __AllParameterSets

```
Get-PhoneNumberOfflineGeocoder
```

## ALIASES

## DESCRIPTION

Gets a PhoneNumberOfflineGeocoder instance to carry out international phone number geocoding.

The PhoneNumberOfflineGeocoder is implemented as a singleton. Therefore, calling this method multiple times will only result in one instance being created.


### Using singleton instance to perfom methods.

```powershell
PhoneNumberOfflineGeocoder = Get-PhoneNumberOfflineGeocoder
PhoneNumberOfflineGeocoder.GetDescriptionForNumber($number, $locale)
```     

## PARAMETERS

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

### PhoneNumbers.PhoneNumberOfflineGeocoder

Object from the libphonenumber-csharp library.

## NOTES

## RELATED LINKS


- [PhoneNumbers.PhoneNumberOfflineGeocoder](https://twcclegg.github.io/libphonenumber-csharp/docs/api/PhoneNumbers.PhoneNumberOfflineGeocoder.html)
