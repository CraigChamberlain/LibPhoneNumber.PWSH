using System.Management.Automation;
using PhoneNumbers;

namespace LibPhoneNumber
{
    public class OfflineGeocoderCommand : PSCmdlet
    {
        protected PhoneNumberOfflineGeocoder offlineGeocoder;

        protected override void BeginProcessing()
        {
            this.offlineGeocoder = PhoneNumberOfflineGeocoder.GetInstance();

            base.BeginProcessing();
        }

    }


}

