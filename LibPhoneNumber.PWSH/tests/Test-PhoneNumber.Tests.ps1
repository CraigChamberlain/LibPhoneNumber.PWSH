#Requires -Module Pester

Describe 'Test-PhoneNumber' {

    $data = @(
        @{Name ="Valid US Number"; CountryCode = 1 ; NationalNumber = 2024561111; Valid = $true},
        @{Name ="Valid UK Number"; CountryCode = 44 ; NationalNumber = 1174960123; Valid = $true},
        @{Name ="Valid Spanish Number"; CountryCode = 34 ; NationalNumber = 612934213; Valid = $true},
        @{Name ="Valid French Number";  CountryCode = 33 ; NationalNumber = 476804255; Valid = $true},
        @{Name ="Invalid Number UK Region but US number"; CountryCode = 44 ; NationalNumber = 2024561111; Valid = $false } 

    )
    It '<Name> From Pipe' -ForEach $data {

        $phoneNumberBuilder = [PhoneNumbers.PhoneNumber+Builder]::new()
        $phoneNumberBuilder.CountryCode = $CountryCode
        $phoneNumberBuilder.NationalNumber = $NationalNumber
        $phoneNumber = $phoneNumberBuilder.Build()

        $phoneNumber | Test-PhoneNumber | Should -Be $Valid

    }
    It '<Name> From Pipe By Name' -ForEach $data {

        $phoneNumberBuilder = [PhoneNumbers.PhoneNumber+Builder]::new()
        $phoneNumberBuilder.CountryCode = $CountryCode
        $phoneNumberBuilder.NationalNumber = $NationalNumber
        $phoneNumber = $phoneNumberBuilder.Build()

        [pscustomobject]@{PhoneNumber = $phoneNumber} | Test-PhoneNumber | Should -Be $Valid
    }
    It '<Name> Possition' -ForEach $data {

        $phoneNumberBuilder = [PhoneNumbers.PhoneNumber+Builder]::new()
        $phoneNumberBuilder.CountryCode = $CountryCode
        $phoneNumberBuilder.NationalNumber = $NationalNumber
        $phoneNumber = $phoneNumberBuilder.Build()

        Test-PhoneNumber $phoneNumber | Should -Be $Valid
    }
    
    It '<Name> Named Parameter' -ForEach $data {

        $phoneNumberBuilder = [PhoneNumbers.PhoneNumber+Builder]::new()
        $phoneNumberBuilder.CountryCode = $CountryCode
        $phoneNumberBuilder.NationalNumber = $NationalNumber
        $phoneNumber = $phoneNumberBuilder.Build()

        Test-PhoneNumber -PhoneNumber $phoneNumber | Should -Be $Valid
    }
    
    
   
}