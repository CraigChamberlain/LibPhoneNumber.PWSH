---
document type: cmdlet
external help file: LibPhoneNumber.PWSH.dll-Help.xml
HelpUri: ''
Locale: en-GB
Module Name: LibPhoneNumber.PWSH
ms.date: 12/30/2026
PlatyPS schema version: 2024-05-01
title: Get-PhoneNumberCarrierMapper
---

# Get-PhoneNumberCarrierMapper

## SYNOPSIS

Convenience Cmdlet for PhoneNumberToCarrierMapper.GetInstance()

## SYNTAX

### __AllParameterSets

```
Get-PhoneNumberCarrierMapper
```

## ALIASES

## DESCRIPTION

A phone prefix mapper which provides carrier information related to a phone number.

Carrier data is the one the number was originally allocated to. If the country supports mobile number portability the number might not belong to the returned carrier anymore.

## EXAMPLES   

### Using singleton instance to perfom methods.

```powershell
$PhoneNumberCarrierMapper = Get-PhoneNumberCarrierMapper
$PhoneNumberCarrierMapper.GetSafeDisplayName($number, $locale)
```     

## PARAMETERS

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

### PhoneNumbers.PhoneNumberToCarrierMapper

Object from the libphonenumber-csharp library.

## NOTES

## RELATED LINKS

- [PhoneNumbers.PhoneNumberToCarrierMapper](https://twcclegg.github.io/libphonenumber-csharp/docs/api/PhoneNumbers.PhoneNumberToCarrierMapper.html)
- [PhoneNumbers.Locale](https://twcclegg.github.io/libphonenumber-csharp/docs/api/PhoneNumbers.Locale.html)


