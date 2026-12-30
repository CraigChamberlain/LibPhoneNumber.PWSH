#Requires -Module Pester

Describe 'Format-PhoneNumber' {
    $data = @(
        @{Name ="Valid US Number"; CountryCode = 1 ; NationalNumber = 2024561111; E164 = "+12024561111"},
        @{Name ="Valid UK Number"; CountryCode = 44 ; NationalNumber = 1174960123; E164 = "+441174960123"},
        @{Name ="Valid Spanish Number"; CountryCode = 34 ; NationalNumber = 612934213; E164 = "+34612934213"},
        @{Name ="Valid French Number";  CountryCode = 33 ; NationalNumber = 476804255; E164 = "+33476804255"},
        @{Name ="Invalid Number UK Region but US number"; CountryCode = 44 ; NationalNumber = 2024561111; E164 = "+442024561111" } 

    )
    It '<Name> From Pipe' -ForEach $data {

        $phoneNumberBuilder = [PhoneNumbers.PhoneNumber+Builder]::new()
        $phoneNumberBuilder.CountryCode = $CountryCode
        $phoneNumberBuilder.NationalNumber = $NationalNumber
        $phoneNumber = $phoneNumberBuilder.Build()

        $phoneNumber | Format-PhoneNumber | Should -Be $E164
    }
    It '<Name> From Pipe as Array' -ForEach $data {

        $phoneNumberBuilder = [PhoneNumbers.PhoneNumber+Builder]::new()
        $phoneNumberBuilder.CountryCode = $CountryCode
        $phoneNumberBuilder.NationalNumber = $NationalNumber
        $phoneNumber = $phoneNumberBuilder.Build()

        $format = @($phoneNumber,$phoneNumber,$phoneNumber) | Format-PhoneNumber -NumberFormat E164
        $format[2] | Should -Be $E164
    }
    It '<Name> From Pipe By Name' -ForEach $data {

        $phoneNumberBuilder = [PhoneNumbers.PhoneNumber+Builder]::new()
        $phoneNumberBuilder.CountryCode = $CountryCode
        $phoneNumberBuilder.NationalNumber = $NationalNumber
        $phoneNumber = $phoneNumberBuilder.Build()

        [pscustomobject]@{PhoneNumber = $phoneNumber} | Format-PhoneNumber | Should -Be $E164
    }
    It '<Name> Possition' -ForEach $data {

        $phoneNumberBuilder = [PhoneNumbers.PhoneNumber+Builder]::new()
        $phoneNumberBuilder.CountryCode = $CountryCode
        $phoneNumberBuilder.NationalNumber = $NationalNumber
        $phoneNumber = $phoneNumberBuilder.Build()

        Format-PhoneNumber $phoneNumber | Should -Be $E164
    }
    
    It '<Name> Named Parameter' -ForEach $data {

        $phoneNumberBuilder = [PhoneNumbers.PhoneNumber+Builder]::new()
        $phoneNumberBuilder.CountryCode = $CountryCode
        $phoneNumberBuilder.NationalNumber = $NationalNumber
        $phoneNumber = $phoneNumberBuilder.Build()

        Format-PhoneNumber -PhoneNumber $phoneNumber | Should -Be $E164
    }

   


    It "Transformations" {

         $phoneNumberBuilder = [PhoneNumbers.PhoneNumber+Builder]::new()
            $phoneNumberBuilder.CountryCode = "1"
            $phoneNumberBuilder.NationalNumber = "2024561111"
            $phoneNumber = $phoneNumberBuilder.Build()
        [pscustomobject]@{NumberFormat = "International";  PhoneNumber = $phoneNumber} | Format-PhoneNumber | Should -Be "+1 202-456-1111"
    

        [pscustomobject]@{NumberFormat = "International";  PhoneNumber = "+12024561111"} | Format-PhoneNumber  | Should -Be "+1 202-456-1111"
    
        "+12024561111" | Format-PhoneNumber -NumberFormat "International" | Should -Be "+1 202-456-1111"
    }
   
}