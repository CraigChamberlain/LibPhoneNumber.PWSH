using System.Management.Automation;
using PhoneNumbers;

namespace LibPhoneNumber
{
    public class PhoneNumberUtilCommand : PSCmdlet
    {
        protected PhoneNumberUtil phoneNumberUtil;

        protected override void BeginProcessing()
        {
            this.phoneNumberUtil = PhoneNumberUtil.GetInstance();

            base.BeginProcessing();
        }

    }


}

