# SendMail
Module of helper tools for the MimeKit library replace and extend upon `Send-MailMessage`.

As you may know `Send-MailMessage` is depricated and there is no versitile replacement without having to import nuget packages or dlls and do C# coding in the powershell environment using a library such as [MimeKit](https://mimekit.net/).
https://adamtheautomator.com/powershell-email/

This tool will have support for creating connections to any supported SMTP server with any supported [Authentication prococol](https://mimekit.net/docs/html/N_MailKit_Security.htm).  Initially only the most common authentication will have cmdlet support but I will expose a way of constructing your own MailKit objects without having to add-types which can be frustrating when jumping between machines. MailKit and MimeKit asseblies are both automaically loaded into scope when SendMail is imported.

I have replicated the API of `Send-MailMessage` so that the new module can replace it without re-writing anything other than the command.

## Install

````pwsh
Install-Module SendMail
````

## Examples

### As per Send-MailMessage API
````pwsh
Get-SomeData |
    For-EachObject {
        $name = $_.SomeProperty | Select-Object $SomeTransformation
        $OtherVarialbe = $_.SomeData | ConvertTo-Html
        [pscustomobject]@{
        To = "some.person@example.com"
        Body = Get-EmailBody -Arg1 $Name -Arg2 $OtherVariable
        Attachments = $Filename
        Subject = "Some $Variable1 Subject"
    } |
    Send-Mail `
        -From "some.otherperson@example.com" `
        -SmtpServer "smtp.example.com" `
        -Port $config.Port `
        -Authentication $Cred `
        -UseSsl
````

### With Shared Connection
````pwsh
$Connection = 
    Connect-Smtp `
        -SmtpServer 127.0.0.1 `
        -Port 25 `
        -SecureSocket StartTlsWhenAvailable

Get-SomeData |
    For-EachObject {
        ...
        @{
            To = $_.To
            Cc = @("recp1@example.com","RecipientName <recp2@example.com>")
            Body = $_.Body
        }
    } |
    Send-Mail `
        -Connection $Connection `
        -From "some.otherperson@example.com"

$Connection | Disconnect-Smtp
````


### With MimeMessage, MimeContentType, and embeded media
````pwsh

Get-SomeData |
    For-EachObject {
        ...
        $Message = 
            New-MimeMessage `
                -To $to `
                -From "max@domain.com" `

        $BodyBuilder = New-MimeBodyBuilder

        $AttachementMimeType = 
            New-MimeContentType `
                -MediaType "text" `
                -MediaSubType "calendar"

        $AttachementMimeType.Parameters.Add("method","REQUEST")
        $BodyBuilder.Attachments.Add("Appointment.ics", $IcalStream, $AttachementMimeType) > $null

        $Message.Body = $builder.ToMessageBody();

        $Message
              
    } |
    Send-Mail -Connection $Connection

$Connection | Disconnect-Smtp
````

### Dump to Base64 Encoded String and send with MsGraph
````pwsh
    $Base64String = 
        ... |
        New-MimeMessage |
        ConvertFrom-MimeMessage -AsBase64String

    Invoke-MgGraphRequest `
        -Method POST `
        -Uri "https://graph.microsoft.com/v1.0/users/$($From)/sendMail" `
        -Body $Base64String -ContentType 'text/plain'
````
      
For a more complete set of examples please browse he [tests](https://github.com/CraigChamberlain/SendMail/tree/main/SendMail/tests) directory.