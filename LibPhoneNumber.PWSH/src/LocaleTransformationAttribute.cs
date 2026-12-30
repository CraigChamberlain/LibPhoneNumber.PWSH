using PhoneNumbers;
using System;
using System.Management.Automation;

namespace LibPhoneNumber
{
    public class LocaleTransformationAttribute : ArgumentTransformationAttribute
    {
        public override object Transform(EngineIntrinsics engineIntrinsics, object inputData)
        {

            if (inputData is PSObject)
            {
                inputData = ((PSObject)inputData).BaseObject;
            }

            if (inputData is Locale)
            {
                return inputData;
            }

            if (inputData is string)
            {
                var localeName = (string)inputData;

                var locale = (Locale)typeof(Locale).GetField(localeName).GetValue(null);

                return locale;
            }

            throw new InvalidOperationException($"Unexpected Parameter Type. {inputData.GetType().ToString()}");
        }
    }
}
