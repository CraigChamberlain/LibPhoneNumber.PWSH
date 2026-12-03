---
document type: cmdlet
external help file: LibPhoneNumber.PWSH.dll-Help.xml
HelpUri: ''
Locale: en-GB
Module Name: LibPhoneNumber.PWSH
ms.date: 12/01/2026
PlatyPS schema version: 2024-05-01
title: Get-PhoneNumberUtil
---

# Get-PhoneNumberUtil

## SYNOPSIS

Convenience Cmdlet for PhoneNumberUtil.GetInstance()

## SYNTAX

### __AllParameterSets

```
Get-PhoneNumberUtil
```

## ALIASES


## DESCRIPTION

Gets a PhoneNumbers.PhoneNumberUtil instance to carry out international phone
number formatting, parsing, or validation. The instance is loaded with phone
number metadata for a number of most commonly used regions.

The PhoneNumbers.PhoneNumberUtil is implemented as a singleton. Therefore, calling
getInstance multiple times will only result in one instance being created.

## EXAMPLES

```powershell
Get-PhoneNumberUtil
```

## PARAMETERS

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

### PhoneNumbers.PhoneNumberUtil

Utility for international phone numbers. Functionality includes formatting, parsing and validation.

If you use this library, and want to be notified about important changes, please sign up to our mailing list: [http://groups.google.com/group/libphonenumber-discuss/about](http://groups.google.com/group/libphonenumber-discuss/about)

## NOTES

## RELATED LINKS
- [PhoneNumbers.PhoneNumberUtil](https://twcclegg.github.io/libphonenumber-csharp/docs/api/PhoneNumbers.PhoneNumberUtil.html)
- [PhoneNumbers.PhoneNumberUtil.GetInstance()](https://twcclegg.github.io/libphonenumber-csharp/docs/api/PhoneNumbers.PhoneNumberUtil.html#PhoneNumbers_PhoneNumberUtil_GetInstance)
