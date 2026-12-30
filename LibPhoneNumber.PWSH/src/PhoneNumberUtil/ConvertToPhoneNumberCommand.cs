using System.Management.Automation;
using PhoneNumbers;

namespace LibPhoneNumber
{
    [Cmdlet("ConvertTo", "PhoneNumber")]
    public class ConvertToPhoneNumberCommand : PhoneNumberUtilCommand
    {
        private const string defaultRegion = "ZZ";
 
        [ValidateNotNullOrEmpty]
        [Parameter(Mandatory = true, Position = 0, ValueFromPipeline = true, ValueFromPipelineByPropertyName = true)]
        public string PhoneNumber { get; set; }

        [Parameter(Position = 1, ValueFromPipelineByPropertyName = true)]
        [ValidateSet(typeof(Region))]
        public string DefaultRegion { get; set; } = defaultRegion;

        [Parameter(Position = 2, ValueFromPipelineByPropertyName = true)]
        public SwitchParameter ValidateNumber { get; set; }

        protected override void ProcessRecord()
        {
  
            var phoneNumber = phoneNumberUtil.Parse(PhoneNumber, this.DefaultRegion);

            if (ValidateNumber.IsPresent && !phoneNumberUtil.IsValidNumber(phoneNumber))
            {
                var e = new ValidationMetadataException($"Comination of PhoneNumber: {PhoneNumber} and DefaultRegion: {DefaultRegion} produce an invalid PhoneNumber object.");
                WriteError(new ErrorRecord(e, "Number is not Valid", ErrorCategory.InvalidArgument, PhoneNumber));

            }
            else
            {
                WriteObject(phoneNumber);
            }
            base.ProcessRecord();
        }
    }
}

