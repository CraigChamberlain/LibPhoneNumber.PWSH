---
document type: module
Help Version: 1.0.0.0
HelpInfoUri: ''
Locale: en-GB
Module Guid: 410dc852-ae60-3fb9-ab98-44d0a8a39cfb
Module Name: LibPhoneNumber.PWSH
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: LibPhoneNumber.PWSH Module
---

# LibPhoneNumber.PWSH Module

## Description

Exposes libphonenumber-csharp package itself ported from google's libphonenumber java package. Includes some helper Cmdlets

## LibPhoneNumber.PWSH Cmdlets

### [ConvertTo-PhoneNumber](ConvertTo-PhoneNumber.md)

Convenience Cmdlet for PhoneNumberUtil.Parse()

### [Find-PhoneNumber](Find-PhoneNumber.md)

Convenience Cmdlet for PhoneNumberUtil.FindNumbers(Text, DefaultRegion, Leniency, MaxTries)

### [Format-PhoneNumber](Format-PhoneNumber.md)

Convenience Cmdlet for PhoneNumberUtil.Format()

### [Get-PhoneNumberCarrier](Get-PhoneNumberCarrier.md)

Convenience Cmdlet for PhoneNumberToCarrierMapper.GetNameForNumber(PhoneNumber, Locale),
PhoneNumberToCarrierMapper.GetSafeDisplayName(PhoneNumber, Locale) and
PhoneNumberToCarrierMapper.GetNameForValidNumber(PhoneNumber, Locale)

### [Get-PhoneNumberCarrierMapper](Get-PhoneNumberCarrierMapper.md)

Convenience Cmdlet for PhoneNumberToCarrierMapper.GetInstance()

### [Get-PhoneNumberLocation](Get-PhoneNumberLocation.md)

Convenience Cmdlet for PhoneNumberOfflineGeocoder.GetDescriptionForNumber(PhoneNumber, Locale) and
PhoneNumberOfflineGeocoder.GetDescriptionForValidNumber(PhoneNumber, Locale)

### [Get-PhoneNumberOfflineGeocoder](Get-PhoneNumberOfflineGeocoder.md)

Convenience Cmdlet for PhoneNumberOfflineGeocoder.GetInstance()

### [Get-PhoneNumberTimeZone](Get-PhoneNumberTimeZone.md)

Convenience Cmdlet for PhoneNumberToTimeZonesMapper.GetTimeZonesForGeographicalNumber(PhoneNumber) and
PhoneNumberToTimeZonesMapper.GetTimeZonesForNumber(PhoneNumber).

### [Get-PhoneNumberTimeZoneMapper](Get-PhoneNumberTimeZoneMapper.md)

Convenience Cmdlet for PhoneNumberToTimeZonesMapper.GetInstance()

### [Get-PhoneNumberUtil](Get-PhoneNumberUtil.md)

Convenience Cmdlet for PhoneNumberUtil.GetInstance()

### [Test-PhoneNumber](Test-PhoneNumber.md)

Convenience Cmdlet for PhoneNumberUtil.IsValidNumber()

