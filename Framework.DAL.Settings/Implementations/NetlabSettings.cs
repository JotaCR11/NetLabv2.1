
namespace Framework.DAL.Settings.Implementations
{
    public class NetlabSettings : DalSettingsBase, IDalSettings
    {

        private const string CommandTimeoutAttribute = "CommandTimeout";

        private const string ConnectionStringAttributeDev = "useConnectionDev";
        private const string ConnectionStringAttributeQA  = "useConnectionQA";
        private const string ConnectionStringAttributeProd = "useConnectionProd";
        private const string ConnectionStringAttributePeedInternacional = "useConnectionPeedInternacional";

        public NetlabSettings() : base(ConnectionStringAttributeDev, ConnectionStringAttributeQA, ConnectionStringAttributeProd, ConnectionStringAttributePeedInternacional, CommandTimeoutAttribute)
        {
        }
    }
}
