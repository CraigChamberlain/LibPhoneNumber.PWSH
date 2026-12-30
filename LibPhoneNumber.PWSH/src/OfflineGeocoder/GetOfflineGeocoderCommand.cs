using System.Management.Automation;

namespace LibPhoneNumber
{
    [Cmdlet("Get", "PhoneNumberOfflineGeocoder")]
    public class GetPhoneNumberOfflineGeocoderCommand : OfflineGeocoderCommand
    {

        protected override void ProcessRecord()
        {
            base.WriteObject(offlineGeocoder);
            base.ProcessRecord();
        }
    }


}

