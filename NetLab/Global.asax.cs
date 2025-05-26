using System;
using System.Globalization;
using System.Threading;
using System.Threading.Tasks;
using System.Web.Mvc;
using System.Web.Optimization;
using System.Web.Routing;
//using Core.DAL;
//using Core.Dominio.Modelos;
using NetLab.App_Code;
using Utilitario;
using EnhancedViewLocations;
namespace NetLab
{
    public class MvcApplication : System.Web.HttpApplication
    {
        protected void Application_Start()
        {
            AreaRegistration.RegisterAllAreas();
            FilterConfig.RegisterGlobalFilters(GlobalFilters.Filters);

            //Mapper.Initialize(m =>
            //{
            //    m.CreateMap<PEED.PEEDEvaluacion,PEEDEvaluacion>();
            //});

            RouteConfig.RegisterRoutes(RouteTable.Routes);
            BundleConfig.RegisterBundles(BundleTable.Bundles);

            Task.Factory.StartNew(() => StaticCache.LoadCache());
            RegisterCustomViewLocations();
        }

        protected void Application_BeginRequest(Object sender, EventArgs e)
        {
            CultureInfo newCulture = (CultureInfo)Thread.CurrentThread.CurrentCulture.Clone();
            newCulture.DateTimeFormat.ShortDatePattern = "dd/MM/yyyy";
            newCulture.DateTimeFormat.DateSeparator = "/";
            Thread.CurrentThread.CurrentCulture = newCulture;
            //var serverVariableLocalAddr = Request.ServerVariables["REMOTE_ADDR"];
            
            ////string hostname = System.Net.Dns.GetHostName();
            ////IPHostEntry ipEntry = System.Net.Dns.GetHostEntry(hostname);
            ////IPAddress[] addr = ipEntry.AddressList;
            ////var addrList = addr.Select(x => x.);
            ////string dnsAddressList = string.Join(",", addrList);
            //string datos = string.Format("Global.asax - Application_BeginRequest - Request.ServerVariables[REMOTE_ADDR]: {0}", serverVariableLocalAddr);
            //new bsPage().LogInfo("LogInfoNetLab", datos, Server.MachineName);
        }

        protected void Application_Error(object sender, EventArgs e)
        {
            Exception exceptionObject = Server.GetLastError();
            string urlpath = Request.Path;
            string obj = string.Format("Global.asax - path: {0}", urlpath);
            new bsPage().LogError(exceptionObject, "LogNetLab", obj, Server.MachineName);
            Response.Redirect("~/Error");
        }
        private static void RegisterCustomViewLocations()
        {
            // We can optionally enable the standard Razor view CS
            // (or VB) locations so we don't always search our
            // extra / custom areas first when searching for a view.
             EnhancedViewLocator.EnableStandardRazorCSLocations();

            // Next, add two extra locations to store / arrange our views.

            // 1. in the templates folder under the standard shared view
            // folder.
            EnhancedViewLocator.AddFolder("views/PEED/RAM");
            EnhancedViewLocator.AddFolder("views/PEED/Covid");
            EnhancedViewLocator.AddFolder("views/PEED/BioquimicaClinica");
            EnhancedViewLocator.AddFolder("views/PEED/Baciloscopia");
            EnhancedViewLocator.AddFolder("views/PEED/GenexpertRIF");
            EnhancedViewLocator.AddFolder("views/PEED/GenexpertXDR");
            EnhancedViewLocator.AddFolder("views/GestionPersonal/Personal");
            EnhancedViewLocator.AddFolder("views/GestionPersonal/Induccion");
            EnhancedViewLocator.AddFolder("views/PEED/Dengue");
            EnhancedViewLocator.AddFolder("views/PEED/CargaViralVih");

            // Finally, have the locator install a custom view
            // engine to manage the lookups.
            EnhancedViewLocator.Install(ControllerBuilder.Current);
        }
    }
}
