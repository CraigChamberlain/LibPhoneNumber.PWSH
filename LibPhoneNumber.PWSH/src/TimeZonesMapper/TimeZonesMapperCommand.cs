using System.Management.Automation;
using PhoneNumbers;

namespace LibPhoneNumber
{
    public class TimeZoneMapperCommand : PSCmdlet
    {
        protected PhoneNumberToTimeZonesMapper timeZoneMapper;

        protected override void BeginProcessing()
        {
            this.timeZoneMapper = PhoneNumberToTimeZonesMapper.GetInstance();

            base.BeginProcessing();
        }

    }


}

