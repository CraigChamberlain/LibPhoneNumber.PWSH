#Requires -Module Pester

Describe 'Get-PhoneNumberTimezone' {
    $data = @(
        @{Name ="Valid Swiss Mobile Number"; CountryCode = 41 ; NationalNumber = 798765432; TimeZones = "Europe/Zurich"},
        @{Name ="Valid French Landline Number";  CountryCode = 33 ; NationalNumber = 476804255; TimeZones = "Europe/Paris"},
        @{Name ="Valid UK Landline Number"; CountryCode = 44 ; NationalNumber = 1174960123;TimeZones = 'Europe/London'}

    )

     #@('Atlantic/Canary', 'Europe/Madrid')
    It '<Name> From Pipe' -ForEach $data {

        $phoneNumberBuilder = [PhoneNumbers.PhoneNumber+Builder]::new()
        $phoneNumberBuilder.CountryCode = $CountryCode
        $phoneNumberBuilder.NationalNumber = $NationalNumber
        $phoneNumber = $phoneNumberBuilder.Build()

       $phoneNumber | Get-PhoneNumberTimezone | Should -Be $TimeZones
    }
    It '<Name> As Named Param' -ForEach $data {

        $phoneNumberBuilder = [PhoneNumbers.PhoneNumber+Builder]::new()
        $phoneNumberBuilder.CountryCode = $CountryCode
        $phoneNumberBuilder.NationalNumber = $NationalNumber
        $phoneNumber = $phoneNumberBuilder.Build()

        Get-PhoneNumberTimezone -PhoneNumber $phoneNumber | Should -Be $TimeZones
    } 
     It '<Name> As Named Param -Validate' -ForEach $data {

        $phoneNumberBuilder = [PhoneNumbers.PhoneNumber+Builder]::new()
        $phoneNumberBuilder.CountryCode = $CountryCode
        $phoneNumberBuilder.NationalNumber = $NationalNumber
        $phoneNumber = $phoneNumberBuilder.Build()

        Get-PhoneNumberTimezone -PhoneNumber $phoneNumber  -Validate | Should -Be $TimeZones
    } 

$data2 = @(
        
        @{Name ="Invalid UK Number"; CountryCode = 44 ; NationalNumber = 1024561111;}

)

    It 'Pre-requirement' -ForEach $data2 {

        $phoneNumberBuilder = [PhoneNumbers.PhoneNumber+Builder]::new()
        $phoneNumberBuilder.CountryCode = $CountryCode
        $phoneNumberBuilder.NationalNumber = $NationalNumber
        $phoneNumber = $phoneNumberBuilder.Build()

        Test-PhoneNumber -PhoneNumber $phoneNumber | Should -Be $false
    }

    It '<Name>' -ForEach $data2 {

        $phoneNumberBuilder = [PhoneNumbers.PhoneNumber+Builder]::new()
        $phoneNumberBuilder.CountryCode = $CountryCode
        $phoneNumberBuilder.NationalNumber = $NationalNumber
        $phoneNumber = $phoneNumberBuilder.Build()

        Get-PhoneNumberTimezone -PhoneNumber $phoneNumber | Should -Be 'Europe/London'
    }
    
    It '<Name>  -Validate' -ForEach $data2 {

        $phoneNumberBuilder = [PhoneNumbers.PhoneNumber+Builder]::new()
        $phoneNumberBuilder.CountryCode = $CountryCode
        $phoneNumberBuilder.NationalNumber = $NationalNumber
        $phoneNumber = $phoneNumberBuilder.Build()

        Get-PhoneNumberTimezone -PhoneNumber $phoneNumber  -Validate  | Should -Be "Etc/Unknown"
    }
    
}