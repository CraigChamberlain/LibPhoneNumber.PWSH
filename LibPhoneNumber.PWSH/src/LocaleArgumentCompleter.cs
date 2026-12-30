using PhoneNumbers;
using System.Collections;
using System.Collections.Generic;
using System.Linq;
using System.Management.Automation;
using System.Management.Automation.Language;
using System.Reflection;

namespace LibPhoneNumber
{
    public class LocaleArgumentCompleter : IArgumentCompleter
    {

        private IEnumerable<string> GetLocaleNames() {
            return [.. typeof(Locale).GetFields(BindingFlags.Public | BindingFlags.Static)
                             .Where(x => x.FieldType == typeof(Locale))
                             .Select(x => x.Name)];
           
        }

        public IEnumerable<CompletionResult> CompleteArgument(string commandName, string parameterName, string wordToComplete, CommandAst commandAst, IDictionary fakeBoundParameters)
        {
            return GetLocaleNames()
                    .Where(new WildcardPattern(wordToComplete + "*", WildcardOptions.IgnoreCase).IsMatch)
                    .Select(x => new CompletionResult(x));
        }
    }
}
