using System.Management.Automation;
using PhoneNumbers;

namespace LibPhoneNumber
{
    public class CarrierMapperCommand : PSCmdlet
    {
        protected PhoneNumberToCarrierMapper carrierMapper;

        protected override void BeginProcessing()
        {
            this.carrierMapper = PhoneNumberToCarrierMapper.GetInstance();

            base.BeginProcessing();
        }

    }


}

