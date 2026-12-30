#Requires -Module Pester

Describe 'Get-PhoneNumberTimeZoneMapper' {
    It 'Returned Object should be PhoneNumberTimeZoneMapper'{
         
            Get-PhoneNumberTimeZoneMapper | Should-HaveType ([PhoneNumbers.PhoneNumberToTimeZonesMapper])
    }
   
}