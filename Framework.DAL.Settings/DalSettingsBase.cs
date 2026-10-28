using Framework.WebCommon;
using System;
using System.Configuration;

namespace Framework.DAL.Settings
{
    public abstract class DalSettingsBase : WebConfig, IDalSettings
    {
        private readonly string _connectionString;
        private readonly int _commandTimeoutInSeconds;
        private const int DefaultTimeOutInSeconds = 300;

        protected DalSettingsBase(string ConnectionStringAttributeDev, string ConnectionStringAttributeQA, string ConnectionStringAttributeProd,string ConnectionStringAttributePeedInternacional, string commandTimeoutAttributeName)
        {            
            //var section = (ConnectionStringsSection)ConfigurationManager.GetSection("connectionStrings");

            if (GetSetting<string>(ConnectionStringAttributeDev) == "true")
            {
                _connectionString = "Data Source=192.168.41.31;Initial Catalog=Netlab_Nuevo; user=userSisNetlab; password=$QA*_xBp_H0m$_963*$";
            }
            else if (GetSetting<string>(ConnectionStringAttributeQA) == "true")
            {
                _connectionString = "Data Source=192.168.41.31;Initial Catalog=Netlab_Nuevo; user=userSisNetlab; password=$QA*_xBp_H0m$_963*$";
            }
            else if (GetSetting<string>(ConnectionStringAttributeProd) == "true")
            {                
                _connectionString = "Data Source=192.168.70.131;Initial Catalog=Netlab_Nuevo; user=userSisNetlab; password=#$N*lb*Bp_H@m$_714*$";
            }
            if (GetSetting<string>(ConnectionStringAttributePeedInternacional) == "true")
            {
                _connectionString = "Data Source=192.168.41.31;Initial Catalog=Netlab_Peec; user=userSisNetlab; password=$QA*_xBp_H0m$_963*$";
            }

            try
            {
                _commandTimeoutInSeconds = GetSetting<int>(commandTimeoutAttributeName);
            }
            catch (Exception)
            {
                _commandTimeoutInSeconds = DefaultTimeOutInSeconds;
            }

        }

        public string ConnectionString
        {
            get { return _connectionString; }
        }

        public int CommandTimeout
        {
            get { return _commandTimeoutInSeconds; }
        }
    }
}
