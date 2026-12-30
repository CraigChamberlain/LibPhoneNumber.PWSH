using System.Management.Automation;

namespace LibPhoneNumber
{
    [Cmdlet("Get", "PhoneNumberTimeZoneMapper")]
    public class PhoneNumberTimeZoneMapperCommand : TimeZoneMapperCommand
    {
        protected override void ProcessRecord()
        {
            base.WriteObject(timeZoneMapper);
            base.ProcessRecord();
        }
    }


}

