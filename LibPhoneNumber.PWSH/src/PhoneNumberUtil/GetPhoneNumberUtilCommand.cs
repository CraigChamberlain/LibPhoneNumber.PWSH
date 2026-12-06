using System.Management.Automation;

namespace LibPhoneNumber
{
    [Cmdlet("Get", "PhoneNumberUtil")]
    public class GetPhoneNumberUtilCommand : PhoneNumberUtilCommand
    {
        protected override void ProcessRecord()
        {
            WriteObject(phoneNumberUtil);
            base.ProcessRecord();
        }
    }
}

