using System.Management.Automation;
using PhoneNumbers;

namespace LibPhoneNumber
{
    [Cmdlet("Test", "PhoneNumber")]
    public class TestPhoneNumberCommand : PhoneNumberUtilCommand
    {

        [ValidateNotNullOrEmpty]
        [PhoneNumberTransformation]
        [Parameter(Mandatory = true, Position = 0, ValueFromPipeline = true, ValueFromPipelineByPropertyName = true)]
        public PhoneNumber PhoneNumber { get; set; }

        protected override void ProcessRecord()
        {
            WriteObject(phoneNumberUtil.IsValidNumber(this.PhoneNumber));
            base.ProcessRecord();
        }


    }

    
}

