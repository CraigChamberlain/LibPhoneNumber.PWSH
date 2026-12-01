#Requires -Module Pester

Describe 'ConvertTo-PhoneNumber' {
    $data = @(
        @{Name ="US Number no code"; Number = "2024561111"; Region = "US"; CountryCode = 1 ; NationalNumber = 2024561111},
        @{Name ="UK Number no code"; Number = "0117 496 0123"; Region = "GB"; CountryCode = 44 ; NationalNumber = 1174960123},
        @{Name ="Spanish Number With Spanish Code and + but UK Region"; Number = "+34612 934 213"; Region = "GB"; CountryCode = 34 ; NationalNumber = 612934213},
        @{Name ="Spanish Number With Spanish Code and 00 but UK Region"; Number = "0034612 934 213"; Region = "GB"; CountryCode = 34 ; NationalNumber = 612934213},
        @{Name ="French Number With French Code and + and ZZ Region"; Number = "+33476804255"; Region = "ZZ"; CountryCode = 33 ; NationalNumber = 476804255},
        @{Name ="French Number With French Code and + but UK Region"; Number = "+33476804255"; Region = "GB"; CountryCode = 33 ; NationalNumber = 476804255},
        @{Name ="French Number With French Code and 00 but UK Region"; Number = "0033476804255"; Region = "GB"; CountryCode = 33 ; NationalNumber = 476804255},
        @{Name ="US Number With No Code and 00 but UK Region"; Number = "2024561111"; Region = "GB"; CountryCode = 44 ; NationalNumber = 2024561111} #This is not a valid UK number.
    )
    It '<Name>: <Number>, <Region> Named Parameter' -ForEach $data {

        $phoneNumber = ConvertTo-PhoneNumber -PhoneNumber $Number -DefaultRegion $Region ;
        $phoneNumber.CountryCode | Should -Be $CountryCode
        $phoneNumber.NationalNumber | Should -Be $NationalNumber

    }
    It '<Name>: <Number>, <Region> Possitional Parameter' -ForEach $data {

        $phoneNumber = ConvertTo-PhoneNumber $Number $Region ;
        $phoneNumber.CountryCode | Should -Be $CountryCode
        $phoneNumber.NationalNumber | Should -Be $NationalNumber

    }

    It '<Name>: <Number>, <Region> Pipeline' -ForEach $data {

        $phoneNumber = $Number | ConvertTo-PhoneNumber -DefaultRegion $Region
        $phoneNumber.CountryCode | Should -Be $CountryCode
        $phoneNumber.NationalNumber | Should -Be $NationalNumber

    }

    It '<Name>: <Number>, <Region> Pipeline Array' -ForEach $data {

        $phoneNumbers = @($Number,$Number,$Number) | ConvertTo-PhoneNumber -DefaultRegion $Region
        $phoneNumbers[0].CountryCode | Should -Be $CountryCode
        $phoneNumbers[0].NationalNumber | Should -Be $NationalNumber

    }

    
    It '<Name>: <Number>, <Region> Pipeline By Name' -ForEach $data {

        $phoneNumber = 
            [pscustomobject]@{PhoneNumber = $Number; DefaultRegion = $Region} | 
            ConvertTo-PhoneNumber
        $phoneNumber.CountryCode | Should -Be $CountryCode
        $phoneNumber.NationalNumber | Should -Be $NationalNumber

    }

    It '<Name>: <Number>, <Region> Pipeline By Name Partial(Number)' -ForEach $data {

        $phoneNumber = 
            [pscustomobject]@{PhoneNumber = $Number} | 
            ConvertTo-PhoneNumber  -DefaultRegion $Region
        $phoneNumber.CountryCode | Should -Be $CountryCode
        $phoneNumber.NationalNumber | Should -Be $NationalNumber

    }

    It '<Name>: <Number>, <Region> Pipeline By Name Partial(Region)' -ForEach $data {

        $phoneNumber = 
            [pscustomobject]@{DefaultRegion = [string]$Region} | 
            ConvertTo-PhoneNumber  -PhoneNumber [string]$Number
        $phoneNumber.CountryCode | Should -Be $CountryCode
        $phoneNumber.NationalNumber | Should -Be $NationalNumber

    }


    It '<Name>: <Number>, <Region> Splat' -ForEach $data {

        $splat = @{PhoneNumber = $Number; DefaultRegion = $Region} 
        $phoneNumber = ConvertTo-PhoneNumber @splat
        $phoneNumber.CountryCode | Should -Be $CountryCode
        $phoneNumber.NationalNumber | Should -Be $NationalNumber

    }

    $data2 = @(
        @{Name ="E.164 PhoneNumber"; Number = "+44 117 496 0123"; CountryCode = 44 ; NationalNumber = 1174960123 }    )
    It '<Name>: <Number> Named Parameter' -ForEach $data2 {

        $phoneNumber = ConvertTo-PhoneNumber -PhoneNumber $Number
        $phoneNumber.CountryCode | Should -Be $CountryCode
        $phoneNumber.NationalNumber | Should -Be $NationalNumber

    }
    It '<Name>: <Number> Possitional Parameter' -ForEach $data2 {

        $phoneNumber = ConvertTo-PhoneNumber $Number
        $phoneNumber.CountryCode | Should -Be $CountryCode
        $phoneNumber.NationalNumber | Should -Be $NationalNumber

    }
    It '<Name>: <Number> Pipeline' -ForEach $data2 {

        $phoneNumber = $Number | ConvertTo-PhoneNumber 
        $phoneNumber.CountryCode | Should -Be $CountryCode
        $phoneNumber.NationalNumber | Should -Be $NationalNumber

    }
     It '<Name>: <Number> Pipeline Array' -ForEach $data2 {

        $phoneNumber = @($Number, $Number, $Number)| ConvertTo-PhoneNumber 
        $phoneNumber[1].CountryCode | Should -Be $CountryCode
        $phoneNumber[1].NationalNumber | Should -Be $NationalNumber

    }

    It '<Name>: <Number> Pipeline By Name' -ForEach $data2 {

        $phoneNumber = 
            [pscustomobject]@{PhoneNumber = $Number} | ConvertTo-PhoneNumber
        $phoneNumber.CountryCode | Should -Be $CountryCode
        $phoneNumber.NationalNumber | Should -Be $NationalNumber

    }

    It 'Throw on invalid Region'{
         Should-Throw -FullyQualifiedErrorId 'ParameterArgumentValidationError,LibPhoneNumber.ConvertToPhoneNumberCommand' -ScriptBlock  {
            ConvertTo-PhoneNumber -PhoneNumber 01234453453 -DefaultRegion "XX" 
         }
    }

    It 'Throw on invalid Phone Number'{
         Should-Throw -FullyQualifiedErrorId 'PhoneNumbers.NumberParseException,LibPhoneNumber.ConvertToPhoneNumberCommand' -ScriptBlock  {
            ConvertTo-PhoneNumber -PhoneNumber "sdfsdf" -DefaultRegion "GB" 
         }
    }

    It 'Returned Object should be PhoneNumber'{
         
            $PhoneNumber = ConvertTo-PhoneNumber -PhoneNumber 01234453453 -DefaultRegion "GB" 
            $PhoneNumber | Should-HaveType ([PhoneNumbers.PhoneNumber])
    }


    It 'US Number With 001 or +1 prefix but UK Region and ValidateNumber Switch'{

        Should-Throw -ExceptionType "System.Management.Automation.ValidationMetadataException" -ScriptBlock {
            ConvertTo-PhoneNumber -PhoneNumber "2024561111" -DefaultRegion "GB" -ValidateNumber}

    }

    It 'US Number With 001 prefix but UK Region and ValidateNumber Switch'{

        ConvertTo-PhoneNumber -PhoneNumber "0012024561111" -DefaultRegion "GB" -ValidateNumber

    }
   
}