#Requires -Module Pester

Describe 'Get-PhoneNumberCarrier' {
    $data = @(
        @{Name ="Valid UnSafe Swiss Mobile Number"; CountryCode = 41 ; NationalNumber = 798765432; CarrierName = "Swisscom"},
        @{Name ="Valid UnSafe Spanish Mobile Number"; CountryCode = 34 ; NationalNumber = 612934213; CarrierName = "Syma"}
    )
    It '<Name> From Pipe' -ForEach $data {

        $phoneNumberBuilder = [PhoneNumbers.PhoneNumber+Builder]::new()
        $phoneNumberBuilder.CountryCode = $CountryCode
        $phoneNumberBuilder.NationalNumber = $NationalNumber
        $phoneNumber = $phoneNumberBuilder.Build()

       $phoneNumber | Get-PhoneNumberCarrier | Should -Be $CarrierName
    }
    It '<Name> As Named Param' -ForEach $data {

        $phoneNumberBuilder = [PhoneNumbers.PhoneNumber+Builder]::new()
        $phoneNumberBuilder.CountryCode = $CountryCode
        $phoneNumberBuilder.NationalNumber = $NationalNumber
        $phoneNumber = $phoneNumberBuilder.Build()

        Get-PhoneNumberCarrier -PhoneNumber $phoneNumber | Should -Be $CarrierName
    } 
     It '<Name> As Named Param -Validate' -ForEach $data {

        $phoneNumberBuilder = [PhoneNumbers.PhoneNumber+Builder]::new()
        $phoneNumberBuilder.CountryCode = $CountryCode
        $phoneNumberBuilder.NationalNumber = $NationalNumber
        $phoneNumber = $phoneNumberBuilder.Build()

        Get-PhoneNumberCarrier -PhoneNumber $phoneNumber  -Validate | Should -Be $CarrierName
    } 
    It '<Name> -SafeOnly' -ForEach $data {

        $phoneNumberBuilder = [PhoneNumbers.PhoneNumber+Builder]::new()
        $phoneNumberBuilder.CountryCode = $CountryCode
        $phoneNumberBuilder.NationalNumber = $NationalNumber
        $phoneNumber = $phoneNumberBuilder.Build()

        Get-PhoneNumberCarrier -OnlySafe -PhoneNumber $phoneNumber -ErrorAction Ignore | Should -Be $null
    }

$data2 = @(
        @{Name ="Valid French Landline Number";  CountryCode = 33 ; NationalNumber = 476804255;},
        @{Name ="Invalid Landline Number UK Region but US number"; CountryCode = 44 ; NationalNumber = 2024561111;},
        @{Name ="Valid UK Landline Number"; CountryCode = 44 ; NationalNumber = 1174960123;}

)

It '<Name> As Named Param' -ForEach $data2 {

        $phoneNumberBuilder = [PhoneNumbers.PhoneNumber+Builder]::new()
        $phoneNumberBuilder.CountryCode = $CountryCode
        $phoneNumberBuilder.NationalNumber = $NationalNumber
        $phoneNumber = $phoneNumberBuilder.Build()

        Should-Throw -ScriptBlock {Get-PhoneNumberCarrier -PhoneNumber $phoneNumber}
        Should-Throw -ScriptBlock {Get-PhoneNumberCarrier -PhoneNumber $phoneNumber -Validate}
        Should-Throw -ScriptBlock {Get-PhoneNumberCarrier -PhoneNumber $phoneNumber -SafeOnly}
    }

    
    It '<Name> -Validate' -ForEach $data2 {

        $phoneNumberBuilder = [PhoneNumbers.PhoneNumber+Builder]::new()
        $phoneNumberBuilder.CountryCode = $CountryCode
        $phoneNumberBuilder.NationalNumber = $NationalNumber
        $phoneNumber = $phoneNumberBuilder.Build()

        Get-PhoneNumberCarrier -PhoneNumber $phoneNumber -Validate  -ErrorAction Ignore | Should -Be $null
    }

    It '<Name>' -ForEach $data2 {

        $phoneNumberBuilder = [PhoneNumbers.PhoneNumber+Builder]::new()
        $phoneNumberBuilder.CountryCode = $CountryCode
        $phoneNumberBuilder.NationalNumber = $NationalNumber
        $phoneNumber = $phoneNumberBuilder.Build()

        Get-PhoneNumberCarrier -PhoneNumber $phoneNumber  -ErrorAction Ignore | Should -Be $null
    }
    
    It '<Name> -SafeOnly' -ForEach $data2 {

        $phoneNumberBuilder = [PhoneNumbers.PhoneNumber+Builder]::new()
        $phoneNumberBuilder.CountryCode = $CountryCode
        $phoneNumberBuilder.NationalNumber = $NationalNumber
        $phoneNumber = $phoneNumberBuilder.Build()

        Get-PhoneNumberCarrier -OnlySafe -PhoneNumber $phoneNumber -ErrorAction Ignore | Should -Be $null
    }



      
    It '<Name> -Validate -ErrorsAsEmptyString' -ForEach $data2 {

        $phoneNumberBuilder = [PhoneNumbers.PhoneNumber+Builder]::new()
        $phoneNumberBuilder.CountryCode = $CountryCode
        $phoneNumberBuilder.NationalNumber = $NationalNumber
        $phoneNumber = $phoneNumberBuilder.Build()

        Get-PhoneNumberCarrier -PhoneNumber $phoneNumber -Validate -ErrorsAsEmptyString  | Should -Be ""
    }

    It '<Name> -ErrorsAsEmptyString' -ForEach $data2 {

        $phoneNumberBuilder = [PhoneNumbers.PhoneNumber+Builder]::new()
        $phoneNumberBuilder.CountryCode = $CountryCode
        $phoneNumberBuilder.NationalNumber = $NationalNumber
        $phoneNumber = $phoneNumberBuilder.Build()

        Get-PhoneNumberCarrier -PhoneNumber $phoneNumber -ErrorsAsEmptyString| Should -Be ""
    }
    
    It '<Name> -SafeOnly -ErrorsAsEmptyString' -ForEach $data2 {

        $phoneNumberBuilder = [PhoneNumbers.PhoneNumber+Builder]::new()
        $phoneNumberBuilder.CountryCode = $CountryCode
        $phoneNumberBuilder.NationalNumber = $NationalNumber
        $phoneNumber = $phoneNumberBuilder.Build()

        Get-PhoneNumberCarrier -OnlySafe -PhoneNumber $phoneNumber -ErrorsAsEmptyString | Should -Be ""
    }
    
    It '<Name> -SafeOnly for Algera mobile MNP is not available' -ForEach $data2 {

        #https://telqtele.com/mnp-map
        $phoneNumberBuilder = [PhoneNumbers.PhoneNumber+Builder]::new()
        $phoneNumberBuilder.CountryCode = 213
        $phoneNumberBuilder.NationalNumber = 560004348
        $phoneNumber = $phoneNumberBuilder.Build()

        Get-PhoneNumberCarrier -OnlySafe -PhoneNumber $phoneNumber | Should -Be "Ooredoo"
    }

    
 }
