using LibPhoneNumber.PWSH.src;
using PhoneNumbers;
using System.Collections.Generic;
using System.Linq;
using System.Management.Automation;

namespace LibPhoneNumber
{
    [Cmdlet("Get", "PhoneNumberTimeZone")]
    public class GetPhoneNumberTimeZoneCommand : TimeZoneMapperCommand
    {
 
        [ValidateNotNullOrEmpty]
        [PhoneNumberTransformation]
        [Parameter(Mandatory = true, Position = 0, ValueFromPipeline = true, ValueFromPipelineByPropertyName = true)]
        public PhoneNumber PhoneNumber { get; set; }

        [Parameter(Position = 1, ValueFromPipelineByPropertyName = true)]
        public SwitchParameter ValidateNumber { get; set; }

        protected override void ProcessRecord()
        { 
            IList<string> timezone;
            if (ValidateNumber.IsPresent)
            {
                timezone = timeZoneMapper.GetTimeZonesForNumber(PhoneNumber);
            }
            else
            {
                timezone = timeZoneMapper.GetTimeZonesForGeographicalNumber(PhoneNumber);
            }
            
            WriteObject(timezone,false);
            
            base.ProcessRecord();
        }
    }
}

