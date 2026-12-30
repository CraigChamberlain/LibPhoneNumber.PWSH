#Requires -Module Pester

Describe 'Get-PhoneNumberCarrierMapper' {
    It 'Returned Object should be PhoneNumberCarrierMapper'{
         
            Get-PhoneNumberCarrierMapper | Should-HaveType ([PhoneNumbers.PhoneNumberToCarrierMapper])
    }
   
}