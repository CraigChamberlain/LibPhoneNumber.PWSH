#Requires -Module Pester

Describe 'Get-PhoneNumberOfflineGeocoder' {
    It 'Returned Object should be PhoneNumberOfflineGeocoder'{
         
            Get-PhoneNumberOfflineGeocoder | Should-HaveType ([PhoneNumbers.PhoneNumberOfflineGeocoder])
    }
   
}