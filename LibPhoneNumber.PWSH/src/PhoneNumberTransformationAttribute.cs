using PhoneNumbers;
using System;
using System.Management.Automation;

namespace LibPhoneNumber
{
    public class PhoneNumberTransformationAttribute : ArgumentTransformationAttribute
    {
        public override object Transform(EngineIntrinsics engineIntrinsics, object inputData)
        {

            if (inputData is PSObject && ((PSObject)inputData).Members["PhoneNumber"] is not null)
            {
                var phoneNumber = ((PSObject)inputData).Members["PhoneNumber"].Value;
                if (phoneNumber is PhoneNumber)
                {
                    return phoneNumber;

                }else if(phoneNumber is string)
                {
                    var phoneNumberString = (string)phoneNumber;
                    return PhoneNumberFromString(phoneNumberString);
                }
                ;
            }

            if (inputData is PSObject)
            {
                inputData = ((PSObject)inputData).BaseObject;
            }

            if (inputData is PhoneNumber)
            {
                return inputData;
            }

            if (inputData is string)
            {
                var phoneNumber = (string)inputData;
                return PhoneNumberFromString(phoneNumber);
            }

            throw new InvalidOperationException($"Unexpected Parameter Type. {inputData.GetType().ToString()}");
        }

        private PhoneNumber PhoneNumberFromString(string phoneNumber)
        {
            var phoneNumberUtil = PhoneNumberUtil.GetInstance();
            return phoneNumberUtil.Parse(phoneNumber, "ZZ");
        }
    }
}
