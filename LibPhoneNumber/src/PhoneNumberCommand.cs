using System.Management.Automation;
using PhoneNumbers;

namespace LibPhoneNumber
{
    public class PhoneNumberCommand : PSCmdlet
    {
        protected PhoneNumberUtil phoneNumberUtil;

        protected override void BeginProcessing()
        {
            this.phoneNumberUtil = PhoneNumberUtil.GetInstance();

            base.BeginProcessing();
        }

    }


}

