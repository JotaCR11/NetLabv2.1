using System.Web.Mvc;
using System.Web.Routing;

namespace NetLab
{
    public class RouteConfig
    {
        public static void RegisterRoutes(RouteCollection routes)
        {
            routes.IgnoreRoute("{resource}.axd/{*pathInfo}");

            routes.MapRoute(
                "ochis",                                 // Route name
                "ogis/{id}",                           // URL with parameters
                new { controller = "Comun", action = "DescargaResultados", id = "id" });

            routes.MapRoute(
                name: "Default",
                url: "{controller}/{action}/{id}",
                defaults: new { controller = "Home", action = "Index", id = UrlParameter.Optional }
            );

            //routes.Add(new CustomRoute());
        }
    }
}
