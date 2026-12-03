using System.Management.Automation;

namespace LibPhoneNumber
{
    [Cmdlet("Get", "PhoneNumberUtil")]
    public class GetPhoneNumberUtilCommand : PhoneNumberCommand
    {
        protected override void ProcessRecord()
        {
            WriteObject(phoneNumberUtil);
            base.ProcessRecord();
        }
    }
}

