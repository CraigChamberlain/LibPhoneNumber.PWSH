using LibPhoneNumber.PWSH.src;
using PhoneNumbers;
using System.Management.Automation;

namespace LibPhoneNumber
{
    [Cmdlet("Get", "PhoneNumberLocation")]
    public class GetPhoneNumberLocationCommand : OfflineGeocoderCommand
    {
        private static  readonly Locale defaultLocale = Locale.English;
 
        [ValidateNotNullOrEmpty]
        [PhoneNumberTransformation]
        [Parameter(Mandatory = true, Position = 0, ValueFromPipeline = true, ValueFromPipelineByPropertyName = true)]
        public PhoneNumber PhoneNumber { get; set; }

        [Parameter(Position = 1, ValueFromPipelineByPropertyName = true)]
        [LocaleTransformation] 
        public Locale DefaultLocale { get; set; } = defaultLocale;


        [Parameter(Position = 2, ValueFromPipelineByPropertyName = true)]
        public SwitchParameter ValidateNumber { get; set; }


        [Parameter(Position = 3, ValueFromPipelineByPropertyName = true)]
        public SwitchParameter ErrorsAsEmptyString { get; set; }

        protected override void ProcessRecord()
        { 
            string description;
            if (ValidateNumber.IsPresent) {
                description = offlineGeocoder.GetDescriptionForNumber(PhoneNumber, this.DefaultLocale);
            }else
            {
                description = offlineGeocoder.GetDescriptionForValidNumber(PhoneNumber, this.DefaultLocale);
            }


            if (!ErrorsAsEmptyString.IsPresent && description == string.Empty)
            {
                Util.WriteNumberIsNotValidError(this, $"{PhoneNumber.ToE164()}'s Location cannot be Described with {DefaultLocale}.  It may not be Invalid.", PhoneNumber);
                description = null;
            }
            ;

            WriteObject(description);
            
            base.ProcessRecord();
        }
    }
}

