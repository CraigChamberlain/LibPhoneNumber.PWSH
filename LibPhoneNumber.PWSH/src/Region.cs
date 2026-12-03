using PhoneNumbers;
using System.Linq;
using System.Management.Automation;

namespace LibPhoneNumber
{
    public class Region : IValidateSetValuesGenerator
    {
        string[] IValidateSetValuesGenerator.GetValidValues()
        {
            var util = PhoneNumberUtil.GetInstance();
            var regions = util.GetSupportedRegions();
            regions.Add("ZZ"); // Default for E.164
            return regions.ToArray();
           
        }
    }
}
