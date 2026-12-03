#Requires -Module Pester

Describe 'Get-PhoneNumberUtil' {
    It 'Returned Object should be PhoneNumberUtil'{
         
            $PhoneNumberUtil = Get-PhoneNumberUtil 
            $PhoneNumberUtil | Should-HaveType ([PhoneNumbers.PhoneNumberUtil])
    }
   
}