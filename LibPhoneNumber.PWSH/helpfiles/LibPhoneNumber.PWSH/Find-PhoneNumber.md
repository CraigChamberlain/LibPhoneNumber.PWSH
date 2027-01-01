---
document type: cmdlet
external help file: LibPhoneNumber.PWSH.dll-Help.xml
HelpUri: ''
Locale: en-GB
Module Name: LibPhoneNumber.PWSH
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Find-PhoneNumber
---

# Find-PhoneNumber

## SYNOPSIS

Convenience Cmdlet for PhoneNumberUtil.FindNumbers(Text, DefaultRegion, Leniency, MaxTries)

## SYNTAX

### __AllParameterSets

```
Find-PhoneNumber [-Text] <string> [[-DefaultRegion] <string>]
 [[-Leniency] <PhoneNumberUtil+Leniency>] [[-MaxTries] <long>]
```

## ALIASES

## DESCRIPTION

Returns an iterable over all PhoneNumberMatch PhoneNumberMatches in text.

## EXAMPLES

### Value from Pipeline
```powershell
$text = "+12024561111 some text. +441174960123 more text and other things. +34612934213 more numbers +33476804255. Last NumberFormat


        Some spaces +442024561111"

$text | Find-PhoneNumber)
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


### -Leniency

Leniency when FindNumbers(string, string) finding potential phone numbers in text segments. The levels here are ordered in increasing strictness.

```yaml
Type: PhoneNumbers.PhoneNumberUtil+Leniency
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
AcceptedValues: [EXACT_GROUPING, POSSIBLE, STRICT_GROUPING, VALID]
HelpMessage: ''
```

### -MaxTries

The maximum number of invalid numbers to try before giving up on the text. This is to cover degenerate cases where the text has a lot of false positives in it. Must be >= 0.

```yaml
Type: System.Int64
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

### -Text

The text to search for phone numbers, null for no text.

```yaml
Type: System.String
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

### System.String

### PhoneNumbers.PhoneNumberUtil+Leniency

Object from the libphonenumber-csharp library.

### System.Int64

## OUTPUTS

### IEnumerable of PhoneNumber.PhoneNumberMatch

Returns an iterable over all PhoneNumberMatch PhoneNumberMatches in text.

## NOTES

## RELATED LINKS
-[PhoneNumbers.PhoneNumberMatch](https://twcclegg.github.io/libphonenumber-csharp/docs/api/PhoneNumbers.PhoneNumberMatch.html)
-[PhoneNumbers.PhoneNumberUtil](https://twcclegg.github.io/libphonenumber-csharp/docs/api/PhoneNumbers.PhoneNumberUtil.html)
-[PhoneNumbers.PhoneNumberUtil.FindNumbers](https://twcclegg.github.io/libphonenumber-csharp/docs/api/PhoneNumbers.PhoneNumberUtil.html#PhoneNumbers_PhoneNumberUtil_FindNumbers_System_String_System_String_PhoneNumbers_PhoneNumberUtil_Leniency_System_Int64_)
-[PhoneNumbers.PhoneNumberUtil.ValidationResult](https://twcclegg.github.io/libphonenumber-csharp/docs/api/PhoneNumbers.PhoneNumberUtil.ValidationResult.html)
