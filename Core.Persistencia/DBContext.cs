using NPoco;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Core.Persistencia
{
    public class DBContext
    {
        //public static Database GetInstance()
        //{
        //    return new Database("Netlabv2Entities");
        //}

        //Uso de Singleton
        private DBContext() { }
        private static Database _instance;

        // We now have a lock object that will be used to synchronize threads
        // during first access to the Singleton.
        private static readonly object _lock = new object();

        public static Database GetInstance()
        {
            // This conditional is needed to prevent threads stumbling over the
            // lock once the instance is ready.
            if (_instance == null)
            {
                // Now, imagine that the program has just been launched. Since
                // there's no Singleton instance yet, multiple threads can
                // simultaneously pass the previous conditional and reach this
                // point almost at the same time. The first of them will acquire
                // lock and will proceed further, while the rest will wait here.
                lock (_lock)
                {
                    // The first thread to acquire the lock, reaches this
                    // conditional, goes inside and creates the Singleton
                    // instance. Once it leaves the lock block, a thread that
                    // might have been waiting for the lock release may then
                    // enter this section. But since the Singleton field is
                    // already initialized, the thread won't create a new
                    // object.
                    if (_instance == null)
                    {
                        //_instance = new Database("Netlabv2Entities");
                        //_instance = new Database(AppConnections.Netlabv2Entities);//, DatabaseType.SqlServer2012);
                        _instance = new Database(AppConnections.Netlabv2Entities, DatabaseType.SqlServer2012);
                    }
                }
            }
            return _instance;
        }
    }

    public class DBContextValidacion
    {
        //Uso de Singleton
        private DBContextValidacion() { }
        private static Database _instance;

        // We now have a lock object that will be used to synchronize threads
        // during first access to the Singleton.
        private static readonly object _lock = new object();

        public static Database GetInstance()
        {
            // This conditional is needed to prevent threads stumbling over the
            // lock once the instance is ready.
            if (_instance == null)
            {
                // Now, imagine that the program has just been launched. Since
                // there's no Singleton instance yet, multiple threads can
                // simultaneously pass the previous conditional and reach this
                // point almost at the same time. The first of them will acquire
                // lock and will proceed further, while the rest will wait here.
                lock (_lock)
                {
                    // The first thread to acquire the lock, reaches this
                    // conditional, goes inside and creates the Singleton
                    // instance. Once it leaves the lock block, a thread that
                    // might have been waiting for the lock release may then
                    // enter this section. But since the Singleton field is
                    // already initialized, the thread won't create a new
                    // object.
                    if (_instance == null)
                    {                        
                        //_instance = new Database("NetlabvValidacionEntities");
                        _instance = new Database(AppConnections.NetlabvValidacionEntities, DatabaseType.SqlServer2012);
                    }
                }
            }
            return _instance;
        }
    }

    public static class AppConnections
    {
        public static string Netlabv2Entities => CnxEntities();

        public static string NetlabvValidacionEntities => CnxValidacion();

        public static string CnxEntities()
        {
            string _connectionstring = string.Empty;

            if (ConfigurationManager.AppSettings["useConnectionPeedInternacional"] == "true")
            {
                _connectionstring = @"Data Source=192.168.41.31;Initial Catalog=Netlab_Peec; User id=userNetlabPeec; password=26#\X5B8B5b#8Dn*$";
            }
            else if (ConfigurationManager.AppSettings["useConnectionDev"] == "true")
            {
                _connectionstring = "Data Source=192.168.40.31;Initial Catalog=Netlab_Nuevo; User id=userSisNetlab; password=$QA*_xBp_H0m$_963*$";
            }
            else if (ConfigurationManager.AppSettings["useConnectionQA"] == "true")
            {
                _connectionstring = "Data Source=192.168.40.31;Initial Catalog=Netlab_Nuevo; User id=userSisNetlab; password=$QA*_xBp_H0m$_963*$";
            }
            else if (ConfigurationManager.AppSettings["useConnectionProd"] == "true")
            {
                _connectionstring = "Data Source=192.168.70.131;Initial Catalog=Netlab_Nuevo; User id=userSisNetlab; password=#$N*lb*Bp_H@m$_714*$";
            }
            
            return _connectionstring;
        }
        public static string CnxValidacion()
        {
            string _connectionstring = string.Empty;

            if (ConfigurationManager.AppSettings["useConnectionPeedInternacional"] == "true")
            {
                _connectionstring = @"Data Source=192.168.40.31;Initial Catalog=Netlab_Peec; User id=userNetlabPeec; password=26#\X5B8B5b#8Dn*$";
            }
            if (ConfigurationManager.AppSettings["useConnectionDev"] == "true")
            {
                _connectionstring = "Data Source=192.168.40.31;Initial Catalog=NLValidacionResultados; User id=userSisNetlab; password=$QA*_xBp_H0m$_963*$";
            }
            else if (ConfigurationManager.AppSettings["useConnectionQA"] == "true")
            {
                _connectionstring = "Data Source=192.168.40.31;Initial Catalog=NLValidacionResultados; User id=userSisNetlab; password=$QA*_xBp_H0m$_963*$";
            }
            else if (ConfigurationManager.AppSettings["useConnectionProd"] == "true")
            {
                _connectionstring = "Data Source=192.168.70.131;Initial Catalog=NLValidacionResultados; User id=userSisNetlab; password=#$N*lb*Bp_H@m$_714*$";
            }
            return _connectionstring;
        }
    }
}
