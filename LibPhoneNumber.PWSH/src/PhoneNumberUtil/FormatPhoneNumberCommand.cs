using System.Management.Automation;
using PhoneNumbers;

namespace LibPhoneNumber
{
    [Cmdlet("Format", "PhoneNumber")]
    public class FormatPhoneNumberCommand : PhoneNumberUtilCommand
    {

        [ValidateNotNullOrEmpty]
        [PhoneNumberTransformation]
        [Parameter(Mandatory = true, Position = 0, ValueFromPipeline = true, ValueFromPipelineByPropertyName = true)]
        public PhoneNumber PhoneNumber { get; set; }

        [Parameter(Position = 1, ValueFromPipelineByPropertyName = true)]
        public PhoneNumberFormat NumberFormat { get; set; } = PhoneNumberFormat.E164;

        protected override void ProcessRecord()
        {
            WriteObject(phoneNumberUtil.Format(this.PhoneNumber, NumberFormat));
            base.ProcessRecord();
        }


    }

    
}

