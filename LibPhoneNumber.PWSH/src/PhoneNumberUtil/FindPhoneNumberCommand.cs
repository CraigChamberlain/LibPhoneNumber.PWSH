using System.Management.Automation;
using static PhoneNumbers.PhoneNumberUtil;

namespace LibPhoneNumber
{
    [Cmdlet(VerbsCommon.Find, "PhoneNumber")]
    public class FindPhoneNumberCommand : PhoneNumberUtilCommand
    {
        private const string defaultRegion = "ZZ";
 
        [ValidateNotNullOrEmpty]
        [Parameter(Mandatory = true, Position = 0, ValueFromPipeline = true, ValueFromPipelineByPropertyName = true)]
        public string Text { get; set; }

        [Parameter(Position = 1, ValueFromPipelineByPropertyName = true)]
        [ValidateSet(typeof(Region))]
        public string DefaultRegion { get; set; } = defaultRegion;

        [Parameter(Position = 2, ValueFromPipelineByPropertyName = true)]
        public Leniency Leniency { get; set; } = Leniency.VALID;


        [Parameter(Position = 3, ValueFromPipelineByPropertyName = true)]
        public long MaxTries { get; set; } = long.MaxValue;

        protected override void ProcessRecord()
        {
            var phoneNumber = phoneNumberUtil.FindNumbers(Text, DefaultRegion, Leniency, MaxTries);

            WriteObject(phoneNumber);
            
            base.ProcessRecord();
        }
    }
}

