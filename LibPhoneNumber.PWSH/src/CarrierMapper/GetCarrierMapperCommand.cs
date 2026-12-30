using System.Management.Automation;

namespace LibPhoneNumber
{
    [Cmdlet("Get", "PhoneNumberCarrierMapper")]
    public class GetPhoneNumberCarrierMapperCommand : CarrierMapperCommand
    {

        protected override void ProcessRecord()
        {
            base.WriteObject(carrierMapper);
            base.ProcessRecord();
        }
    }
}


