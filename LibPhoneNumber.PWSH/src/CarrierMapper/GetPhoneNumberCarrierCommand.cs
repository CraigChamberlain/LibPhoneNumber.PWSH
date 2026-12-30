using LibPhoneNumber.PWSH.src;
using PhoneNumbers;
using System.Management.Automation;

namespace LibPhoneNumber
{
    [Cmdlet("Get", "PhoneNumberCarrier", DefaultParameterSetName = defaultParameterSet)]
    public class GetPhoneNumberCarrier : CarrierMapperCommand
    {
        private static readonly Locale defaultLocale = Locale.English;

        private const string defaultParameterSet = "Default";
        private const string onlySafeParameterSet = "Safe";

        [ValidateNotNullOrEmpty]
        [PhoneNumberTransformation]
        [Parameter(Mandatory = true, Position = 0, ValueFromPipeline = true, ValueFromPipelineByPropertyName = true)]
        public PhoneNumber PhoneNumber { get; set; }

        [Parameter(Position = 1, ValueFromPipelineByPropertyName = true)]
        [ArgumentCompleter(typeof(LocaleArgumentCompleter))]
        [LocaleTransformation]
        public Locale DefaultLocale { get; set; } = defaultLocale;


        [Parameter(Position = 2, ValueFromPipelineByPropertyName = true, ParameterSetName = defaultParameterSet)]
        public SwitchParameter ValidateNumber { get; set; }

        [Parameter(Position = 3, ValueFromPipelineByPropertyName = true)]
        public SwitchParameter ErrorsAsEmptyString { get; set; }

        [Parameter(ValueFromPipelineByPropertyName = true, ParameterSetName = onlySafeParameterSet)]
        public SwitchParameter OnlySafe { get; set; }

        protected override void ProcessRecord()
        { 
            string name;

            if (ValidateNumber.IsPresent) {
                name = carrierMapper.GetNameForNumber(PhoneNumber, this.DefaultLocale);
            }else if(OnlySafe.IsPresent){
                name = carrierMapper.GetSafeDisplayName(PhoneNumber, this.DefaultLocale);
            }else {
                name = carrierMapper.GetNameForValidNumber(PhoneNumber, this.DefaultLocale);
            }

            if (!ErrorsAsEmptyString.IsPresent && name == string.Empty)
            {
                Util.WriteNumberIsNotValidError(this, $"{PhoneNumber.ToE164()} Carrier cannot be named with {DefaultLocale}.  It may not be a Mobile or Pager, Invalid or Unsafe.", PhoneNumber);
                name = null;
            };

            WriteObject(name);
            
            base.ProcessRecord();
        }
    }
}

