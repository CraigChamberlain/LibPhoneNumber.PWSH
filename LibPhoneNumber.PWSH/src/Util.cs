using System.Management.Automation;
using PhoneNumbers;

namespace LibPhoneNumber.PWSH.src
{
    internal static class Util
    {
        public static void WriteNumberIsNotValidError(Cmdlet cmdlet, string message, object PhoneNumber )
        {
            cmdlet.WriteError(new ErrorRecord(new ValidationMetadataException(message), "Number is not Valid", ErrorCategory.InvalidArgument, PhoneNumber));
        }
        public static string ToE164(this PhoneNumber number)
        {
            var util = PhoneNumberUtil.GetInstance();

            return util.Format(number, PhoneNumberFormat.E164);
        }
    }
}
