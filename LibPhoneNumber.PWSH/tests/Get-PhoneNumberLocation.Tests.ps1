#Requires -Module Pester

Describe 'Get-PhoneNumberLocation' {
    $data = @(
        @{Name ="Valid Swiss Mobile Number"; CountryCode = 41 ; NationalNumber = 798765432; Location = "Switzerland"},
        @{Name ="Valid Spanish Mobile Number"; CountryCode = 34 ; NationalNumber = 612934213; Location = "Spain"},
        @{Name ="Valid French Landline Number";  CountryCode = 33 ; NationalNumber = 476804255; Location = "France"},
        @{Name ="Valid UK Landline Number"; CountryCode = 44 ; NationalNumber = 1174960123;Location = "Bristol"}

    )
    It '<Name> From Pipe' -ForEach $data {

        $phoneNumberBuilder = [PhoneNumbers.PhoneNumber+Builder]::new()
        $phoneNumberBuilder.CountryCode = $CountryCode
        $phoneNumberBuilder.NationalNumber = $NationalNumber
        $phoneNumber = $phoneNumberBuilder.Build()

       $phoneNumber | Get-PhoneNumberLocation | Should -Be $Location
    }
    It '<Name> As Named Param' -ForEach $data {

        $phoneNumberBuilder = [PhoneNumbers.PhoneNumber+Builder]::new()
        $phoneNumberBuilder.CountryCode = $CountryCode
        $phoneNumberBuilder.NationalNumber = $NationalNumber
        $phoneNumber = $phoneNumberBuilder.Build()

        Get-PhoneNumberLocation -PhoneNumber $phoneNumber | Should -Be $Location
    } 
     It '<Name> As Named Param -Validate' -ForEach $data {

        $phoneNumberBuilder = [PhoneNumbers.PhoneNumber+Builder]::new()
        $phoneNumberBuilder.CountryCode = $CountryCode
        $phoneNumberBuilder.NationalNumber = $NationalNumber
        $phoneNumber = $phoneNumberBuilder.Build()

        Get-PhoneNumberLocation -PhoneNumber $phoneNumber  -Validate | Should -Be $Location
    } 

$data2 = @(
        
        @{Name ="Valid US Number with UK Region"; CountryCode = 44 ; NationalNumber = 9024561111;}

)



    It '<Name> As Named Param' -ForEach $data2 {

        $phoneNumberBuilder = [PhoneNumbers.PhoneNumber+Builder]::new()
        $phoneNumberBuilder.CountryCode = $CountryCode
        $phoneNumberBuilder.NationalNumber = $NationalNumber
        $phoneNumber = $phoneNumberBuilder.Build()

        Should-Throw -ScriptBlock {Get-PhoneNumberLocation -PhoneNumber $phoneNumber -Validate}
    }

    It '<Name>' -ForEach $data2 {

        $phoneNumberBuilder = [PhoneNumbers.PhoneNumber+Builder]::new()
        $phoneNumberBuilder.CountryCode = $CountryCode
        $phoneNumberBuilder.NationalNumber = $NationalNumber
        $phoneNumber = $phoneNumberBuilder.Build()

        Get-PhoneNumberLocation -PhoneNumber $phoneNumber  -ErrorAction Ignore | Should -Be $null
    }
    
    It '<Name>  -Validate' -ForEach $data2 {

        $phoneNumberBuilder = [PhoneNumbers.PhoneNumber+Builder]::new()
        $phoneNumberBuilder.CountryCode = $CountryCode
        $phoneNumberBuilder.NationalNumber = $NationalNumber
        $phoneNumber = $phoneNumberBuilder.Build()

        Get-PhoneNumberLocation -PhoneNumber $phoneNumber  -Validate -ErrorAction Ignore | Should -Be $null
    }

    It '<Name>  -ErrorsAsEmptyString' -ForEach $data2 {

        $phoneNumberBuilder = [PhoneNumbers.PhoneNumber+Builder]::new()
        $phoneNumberBuilder.CountryCode = $CountryCode
        $phoneNumberBuilder.NationalNumber = $NationalNumber
        $phoneNumber = $phoneNumberBuilder.Build()

        Get-PhoneNumberLocation -PhoneNumber $phoneNumber   -ErrorsAsEmptyString | Should -Be ""
    }

    
    It '<Name>  -ErrorsAsEmptyString -Validate' -ForEach $data2 {

        $phoneNumberBuilder = [PhoneNumbers.PhoneNumber+Builder]::new()
        $phoneNumberBuilder.CountryCode = $CountryCode
        $phoneNumberBuilder.NationalNumber = $NationalNumber
        $phoneNumber = $phoneNumberBuilder.Build()

        Get-PhoneNumberLocation -PhoneNumber $phoneNumber -Validate -ErrorsAsEmptyString | Should -Be ""
    }

#TODO find a invalid number that I can differntiate on 
<#
    
$data3 = @(
        
        @{Name ="Valid US Number with UK Region"; CountryCode = 44 ; NationalNumber = 9024561111;}

)



    It '<Name> -Validate' -ForEach $data3 {

        $phoneNumberBuilder = [PhoneNumbers.PhoneNumber+Builder]::new()
        $phoneNumberBuilder.CountryCode = $CountryCode
        $phoneNumberBuilder.NationalNumber = $NationalNumber
        $phoneNumber = $phoneNumberBuilder.Build()

        Should-Throw -ScriptBlock {Get-PhoneNumberLocation -PhoneNumber $phoneNumber -Validate}
    }

    
    It '<Name> Invalid without validate switch' -ForEach $data3 {

        $phoneNumberBuilder = [PhoneNumbers.PhoneNumber+Builder]::new()
        $phoneNumberBuilder.CountryCode = $CountryCode
        $phoneNumberBuilder.NationalNumber = $NationalNumber
        $phoneNumber = $phoneNumberBuilder.Build()

        Get-PhoneNumberLocation -PhoneNumber $phoneNumber | Should -Be
    }
    #>
   
}