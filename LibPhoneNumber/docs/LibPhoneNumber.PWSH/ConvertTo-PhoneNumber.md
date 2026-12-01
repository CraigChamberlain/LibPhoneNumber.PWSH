---
document type: cmdlet
external help file: LibPhoneNumber.PWSH.dll-Help.xml
HelpUri: ''
Locale: en-GB
Module Name: LibPhoneNumber.PWSH
ms.date: 12/01/2026
PlatyPS schema version: 2024-05-01
title: ConvertTo-PhoneNumber
---

# ConvertTo-PhoneNumber

## SYNOPSIS

Convenience Cmdlet for PhoneNumberUtil.Parse()

## SYNTAX

### __AllParameterSets

```
ConvertTo-PhoneNumber [-PhoneNumber] <string[]> [[-DefaultRegion] <string>] [-ValidateNumber]
```

## DESCRIPTION

Can take a phone number with a variety of formats with a Default Region or simply in E.164 formatting e.g. +14155552671

Parses a string and returns it in proto buffer format. This method will throw a NumberParseException if the number is not considered to be a possible number. 
Note that validation of whether the number is actually a valid number for a particular region is only performed with the use of the -ValidateNumber switch.
This could also be done separately with Test-PhoneNumber.

## EXAMPLES

### With All Named Parameters
```powershell
ConvertTo-PhoneNumber -DefaultRegion "GB" -PhoneNumber "0117 496 0123" -ValidateNumber
```     

### With Only PhoneNumber in E.164 Format
```powershell
ConvertTo-PhoneNumber -PhoneNumber "+14155552671"
```
### With Named Values by Pipeline
```powershell
[pscustomobject]@{PhoneNumber = "0117 496 0123"; DefaultRegion = "GB"} | ConvertTo-PhoneNumber -DefaultRegion "GB"
```
### PhoneNumber Value(s) by Pipeline
```powershell
@("0044 0117 496 0123") | ConvertTo-PhoneNumber -DefaultRegion "GB"
```
## PARAMETERS

### -DefaultRegion

Region that we are expecting the number to be from. This is only used if the number being parsed is not written in international format. The country_code for the number in this case would be stored as that of the default region supplied. If the number is guaranteed to start with a '+' followed by the country calling code, then "ZZ" can be supplied.

```yaml
Type: System.String
DefaultValue: 'ZZ'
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
AcceptedValues: ['AC','AD','AE','AF','AG','AI','AL','AM','AO','AR','AS','AT','AU','AW','AX','AZ','BA','BB','BD','BE','BF','BG','BH','BI','BJ','BL','BM','BN','BO','BQ','BR','BS','BT','BW','BY','BZ','CA','CC','CD','CF','CG','CH','CI','CK','CL','CM','CN','CO','CR','CU','CV','CW','CX','CY','CZ','DE','DJ','DK','DM','DO','DZ','EC','EE','EG','EH','ER','ES','ET','FI','FJ','FK','FM','FO','FR','GA','GB','GD','GE','GF','GG','GH','GI','GL','GM','GN','GP','GQ','GR','GT','GU','GW','GY','HK','HN','HR','HT','HU','ID','IE','IL','IM','IN','IO','IQ','IR','IS','IT','JE','JM','JO','JP','KE','KG','KH','KI','KM','KN','KP','KR','KW','KY','KZ','LA','LB','LC','LI','LK','LR','LS','LT','LU','LV','LY','MA','MC','MD','ME','MF','MG','MH','MK','ML','MM','MN','MO','MP','MQ','MR','MS','MT','MU','MV','MW','MX','MY','MZ','NA','NC','NE','NF','NG','NI','NL','NO','NP','NR','NU','NZ','OM','PA','PE','PF','PG','PH','PK','PL','PM','PR','PS','PT','PW','PY','QA','RE','RO','RS','RU','RW','SA','SB','SC','SD','SE','SG','SH','SI','SJ','SK','SL','SM','SN','SO','SR','SS','ST','SV','SX','SY','SZ','TA','TC','TD','TG','TH','TJ','TK','TL','TM','TN','TO','TR','TT','TV','TW','TZ','UA','UG','US','UY','UZ','VA','VC','VE','VG','VI','VN','VU','WF','WS','XK','YE','YT','ZA','ZM','ZW','ZZ']
HelpMessage: ''
```

### -PhoneNumber

Number that we are attempting to parse. This can contain formatting such as +, ( and -, as well as a phone number extension. It can also be provided in RFC3966 format.

```yaml
Type: System.String[]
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

Will throw a ValidationMetadataException if parsed PhoneNumber is not valid.  Without this, resulting PhoneNumber objects are not checked.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: Named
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

### System.String


### System.String


### System.Management.Automation.SwitchParameter


## OUTPUTS

### PhoneNumbers.PhoneNumber

Object from the libphonenumber-csharp library.

## NOTES


## RELATED LINKS

- [PhoneNumbers.PhoneNumber](https://twcclegg.github.io/libphonenumber-csharp/docs/api/PhoneNumbers.PhoneNumber.html)
- [PhoneNumbers.PhoneNumberUtil.Parse()](https://twcclegg.github.io/libphonenumber-csharp/docs/api/PhoneNumbers.PhoneNumberUtil.html#PhoneNumbers_PhoneNumberUtil_Parse_System_String_System_String_)

