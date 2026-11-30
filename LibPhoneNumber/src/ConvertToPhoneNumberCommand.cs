using System.Management.Automation;
using PhoneNumbers;

namespace LibPhoneNumber
{
    [Cmdlet("ConvertTo", "PhoneNumber")]
    public class ConvertToPhoneNumberCommand : PhoneNumberCommand
    {
        public const string defaultRegion = "E164";

        [ValidateNotNullOrEmpty]
        [Parameter(Mandatory = true, Position = 0, ValueFromPipeline = true, ValueFromPipelineByPropertyName = true)]
        public string[] PhoneNumber { get; set; }

        [Parameter(Position = 1, ValueFromPipelineByPropertyName = true)]
        [ValidateSet(typeof(Region))]
        public string DefaultRegion { get; set; } = defaultRegion;

        [Parameter(ValueFromPipelineByPropertyName = true)]
        public SwitchParameter ValidateNumber { get; set; }

        protected override void ProcessRecord()
        {
            foreach (var number in PhoneNumber)
            {
                PhoneNumber phoneNumber;
                if (DefaultRegion == defaultRegion)
                {
                    phoneNumber = phoneNumberUtil.Parse(number, null);
                }
                else
                {
                    phoneNumber = phoneNumberUtil.Parse(number, this.DefaultRegion);
                }

                if (ValidateNumber.IsPresent && !phoneNumberUtil.IsValidNumber(phoneNumber)) {
                    throw new ValidationMetadataException($"Comination of PhoneNumber: {number} and DefaultRegion: {DefaultRegion} produce an invalid PhoneNumber object.");
                }

                WriteObject(phoneNumber);
            }
            base.ProcessRecord();
        }
    }
}

