using System;
using DataLayer;
using System.Collections.Generic;
using System.Web.Routing;
using System.Web.Mvc;
using Framework.WebCommon;
using Model;
using System.Linq;

namespace NetLab.Controllers
{
    [Serializable()]
    public class ParentController : Controller
    {
        /// <summary>
        /// Entornos (dominios) desde los que se accede al sistema.
        /// </summary>
        public enum Entorno
        {
            Desconocido,
            Principal,      // www.netlabv2.ins.gob.pe
            TX,             // www.netlabv2tx.ins.gob.pe
            Laboratorios ,   // www.netlabv2laboratorios.ins.gob.pe
            PeedMalaria       // www.netlabv2PEEDMalaria.ins.gob.pe
        }

        public Usuario Logueado;
        protected Establecimiento EstablecimientoSeleccionado;
        protected Laboratorio LaboratorioSeleccionado;

        protected Establecimiento EstablecimientoUsuario;
        protected List<Establecimiento> EstablecimientosUsuario;
        protected const string PageSize = "pageSize"; //TODO: Move it out of Parent controller
        //Alexander Buchelli - inicio - fecha 7/12/18 - SE AGREGO UN NUEVO VALOR PAGESIZE PARA LAS VENTANAS MODALES CON TABLAS SIN CABECERA
        protected const string PageSize1 = "pageSize1"; //TODO: Move it out of Parent controller
        protected List<Examen> ExamenesByUsuario;

        private const string EnlaceSettingKey = "EnlaceNetLab";


        // ---- Entorno / dominio --------------------------------------------------

        protected string HostActual { get; private set; }
        protected Entorno EntornoActual { get; private set; }

        private static readonly Dictionary<string, Entorno> EntornosPorHost =
            new Dictionary<string, Entorno>(StringComparer.OrdinalIgnoreCase)
            {
                { "www.netlabv2QA.ins.gob.pe",             Entorno.Principal },
                { "www.netlabv2tx.ins.gob.pe",           Entorno.TX },
                { "www.netlabv2laboratorios.ins.gob.pe", Entorno.Laboratorios },
                { "www.netlabv2PEEDMalaria.ins.gob.pe", Entorno.PeedMalaria }
            };
        private static Entorno ResolverEntorno(string host)
        {
            Entorno porHost;
            if (host == null || !EntornosPorHost.TryGetValue(host, out porHost))
                porHost = Entorno.Desconocido;

            // En producción no se permite que una clave del web.config altere el enlace.
            if (LeerBool("useConnectionProd"))
                return porHost;

            string configurado = null;
            try { configurado = GetSetting<string>(EnlaceSettingKey); }
            catch { /* clave inexistente: se usa el host */ }

            switch ((configurado ?? "").Trim().ToLowerInvariant())
            {
                case "tx":
                    return Entorno.TX;
                case "libre":
                    return Entorno.Principal;
                case "laboratorio":
                case "laboratorios":
                    return Entorno.Laboratorios;
                case "PeedMalaria":
                    return Entorno.PeedMalaria;
            }

            return porHost;
        }
        private static bool LeerBool(string clave)
        {
            try
            {
                bool valor;
                return bool.TryParse(GetSetting<string>(clave), out valor) && valor;
            }
            catch
            {
                return false;
            }
        }
        private static string ObtenerHost(System.Web.HttpRequestBase request)
        {
            // Si hay proxy/balanceador, descomentar y confirmar con infraestructura:
            // var forwarded = request.Headers["X-Forwarded-Host"];
            // if (!string.IsNullOrWhiteSpace(forwarded)) return forwarded.Split(',')[0].Trim();

            return request.Url != null ? request.Url.Host : null;
        }
        private const string ControladorPublico = "comun";

        private static readonly HashSet<string> AccionesPublicas =
            new HashSet<string>(StringComparer.OrdinalIgnoreCase)
            {
                "obtenerestadoreniec",
                "desactivarreniec",
                "activarreniec",
                "eliminardatosexamenporusuario",
                "limpiartodosdatosexamenes",
                "tabletypeprueba"
            };
        private static bool EsAccionPublica(RouteData routeData)
        {
            var controller = Convert.ToString(routeData.Values["controller"]);
            var action = Convert.ToString(routeData.Values["action"]);

            return string.Equals(controller, ControladorPublico, StringComparison.OrdinalIgnoreCase)
                   && AccionesPublicas.Contains(action);
        }
        /// <summary>
        /// 1) Deja solo los menús del enlace actual (enlaceTx / enlaceLibre / enlaceLaboratorio = 1).
        /// 2) Oculta los menús PEED Malaria a quien no figure en UsuarioPeedInternacional.
        /// </summary>
        private List<Menu> FiltrarMenus(List<Menu> menus, UsuarioDal dal)
        {
            Func<Menu, bool> perteneceAlEnlace;

            switch (EntornoActual)
            {
                case Entorno.TX:
                    perteneceAlEnlace = m => m.enlaceTx == 1;
                    break;
                case Entorno.Laboratorios:
                    perteneceAlEnlace = m => m.enlaceLaboratorio == 1;
                    break;
                case Entorno.Principal:
                    perteneceAlEnlace = m => m.enlaceLibre == 1;
                    break;
                default:
                    // Entorno no reconocido (localhost, IP, etc.) => se trata como enlace libre.
                    perteneceAlEnlace = m => m.enlaceLibre == 1;
                    break;
            }

            menus = menus.Where(perteneceAlEnlace).ToList();

            // Menús restringidos: todo idMenu que exista en UsuarioPeedInternacional.
            var restringidos = new HashSet<int>(dal.ObtenerMenusPeedInternacionalRestringidos());

            if (restringidos.Count > 0)
            {
                var permitidos = new HashSet<int>(
                    dal.ObtenerMenusPeedInternacionalUsuario(Logueado.idUsuario));

                menus = menus
                    .Where(m => !restringidos.Contains(m.idMenu) || permitidos.Contains(m.idMenu))
                    .ToList();
            }

            return menus;
        }
        /// <summary>
        /// Convierte la URL de un menú en la clave "controlador/accion" en minúsculas.
        /// Acepta formatos como "~/Examen/Index", "/Examen/Index?x=1", "Examen" (=> examen/index).
        /// Devuelve null para URLs vacías, "#", "javascript:", absolutas, etc.
        /// </summary>
        private static string ClaveRuta(string url, string applicationPath)
        {
            if (string.IsNullOrWhiteSpace(url)) return null;

            url = url.Trim();

            var i = url.IndexOfAny(new[] { '?', '#' });
            if (i >= 0) url = url.Substring(0, i);

            url = url.TrimStart('~').Trim('/');

            // Si la URL del menú incluye el nombre de la aplicación virtual (ej. /NetLab/Examen/Index).
            if (!string.IsNullOrEmpty(applicationPath) && applicationPath != "/")
            {
                var prefijo = applicationPath.Trim('/');
                if (url.StartsWith(prefijo + "/", StringComparison.OrdinalIgnoreCase))
                    url = url.Substring(prefijo.Length + 1);
            }

            if (url.Length == 0 || url.Contains(":")) return null;

            var segmentos = url.Split('/');
            var controller = segmentos[0];
            var action = segmentos.Length > 1 && segmentos[1].Length > 0 ? segmentos[1] : "index";

            return (controller + "/" + action).ToLowerInvariant();
        }
        /// <summary>
        /// Rutas de menús que el usuario tiene por rol pero que NO le corresponden en este enlace
        /// (otro enlace o PEED Malaria sin permiso). Se calcula una vez y se guarda en sesión.
        /// </summary>
        private static HashSet<string> CalcularRutasDenegadas(
            List<Menu> todos, List<Menu> permitidos, string applicationPath)
        {
            var idsPermitidos = new HashSet<int>(permitidos.Select(m => m.idMenu));

            var clavesPermitidas = new HashSet<string>(
                permitidos.Select(m => ClaveRuta(m.URL, applicationPath)).Where(k => k != null));

            var denegadas = todos
                .Where(m => !idsPermitidos.Contains(m.idMenu))
                .Select(m => ClaveRuta(m.URL, applicationPath))
                .Where(k => k != null && !clavesPermitidas.Contains(k));

            return new HashSet<string>(denegadas);
        }

        private bool TieneAccesoARuta(RouteData routeData)
        {
            var controller = (Convert.ToString(routeData.Values["controller"]) ?? "").ToLowerInvariant();
            var action = (Convert.ToString(routeData.Values["action"]) ?? "").ToLowerInvariant();

            if (controller == "home" || controller == "login")
                return true;

            var denegadas = Session["menuDenegadoUrls"] as HashSet<string>;

            return denegadas == null
                   || denegadas.Count == 0
                   || !denegadas.Contains(controller + "/" + action);
        }

        /// <summary>
        /// Descripción: Controlador base para validar el usuario y el establecimiento del login
        /// Author: Terceros.
        /// Fecha Creacion: 01/01/2017
        /// Fecha Modificación: 02/02/2017.
        /// Modificación: Se agregaron comentarios.
        /// </summary>
        /// <param name="requestContext"></param>
        protected override void Initialize(RequestContext requestContext)
        {
            base.Initialize(requestContext);

            var request = requestContext.HttpContext.Request;
            HostActual = ObtenerHost(request);
            EntornoActual = ResolverEntorno(HostActual);

            ViewBag.HostActual = HostActual;
            ViewBag.EntornoActual = EntornoActual.ToString();

            if (EsAccionPublica(requestContext.RouteData))
                return;

            Logueado = Session["UsuarioLogin"] as Usuario;
            var isLogin = Logueado != null;

            var permisos = new List<Menu>();
            var nombreLocal = "";

            if (EsAccionPublica(requestContext.RouteData))
                return;

            if (isLogin
                //(
                //requestContext.RouteData.Values["controller"].ToString().ToLower() != "comun"
                //&&
                //(requestContext.RouteData.Values["action"].ToString().ToLower() != "obtenerestadoreniec"
                //|| requestContext.RouteData.Values["action"].ToString().ToLower() != "desactivarreniec"
                //|| requestContext.RouteData.Values["action"].ToString().ToLower() != "activarreniec"
                //|| requestContext.RouteData.Values["action"].ToString().ToLower() != "tabletypeprueba"
                //|| requestContext.RouteData.Values["action"].ToString().ToLower() != "eliminardatosexamenporusuario"
                //|| requestContext.RouteData.Values["action"].ToString().ToLower() != "limpiartodosdatosexamenes"
                //)
                //)
                //||
                //(
                //requestContext.RouteData.Values["controller"].ToString().ToLower() == "comun"
                //&& requestContext.RouteData.Values["action"].ToString().ToLower() != "obtenerestadoreniec"
                //&& requestContext.RouteData.Values["action"].ToString().ToLower() != "desactivarreniec"
                //&& requestContext.RouteData.Values["action"].ToString().ToLower() != "activarreniec"
                //&& requestContext.RouteData.Values["action"].ToString().ToLower() != "eliminardatosexamenporusuario"
                //&& requestContext.RouteData.Values["action"].ToString().ToLower() != "limpiartodosdatosexamenes"
                //|| requestContext.RouteData.Values["action"].ToString().ToLower() != "tabletypeprueba"
                //)
                //&&
                //(
                //    requestContext.RouteData.Values["controller"].ToString().ToLower() != "reporteresultados"
                //    &&
                //    requestContext.RouteData.Values["action"].ToString().ToLower() != "descargaresultados"
                //)
                )
            {

                //var isLogin = false; hasta aqui llegué
                //Logueado = Session["UsuarioLogin"] as Usuario;

                if (Logueado != null)
                {
                    //isLogin = true;
                    EstablecimientosUsuario = Session["EstablecimientosLogin"] as List<Establecimiento>;
                    ViewBag.nombreUsuario = Logueado.nombres + " " + Logueado.apellidoPaterno + " " + Logueado.apellidoMaterno;
                    ViewBag.establecimientosUsuario = EstablecimientosUsuario;

                    int categoriaUsuario = ObtenerCategoriaUsuario();

                    // El menú se cachea en sesión y se reconstruye si cambió el enlace de acceso.
                    var entornoMenu = Session["menuDataEntorno"] as string;

                    if (Session["menuData"] == null || entornoMenu != EntornoActual.ToString())
                    {
                        var dal = new UsuarioDal();

                        var todos = dal.getMenuUsuario(Logueado.idUsuario, categoriaUsuario);
                        var permitidos = FiltrarMenus(todos, dal);

                        Session["menuData"] = permitidos;
                        Session["menuDenegadoUrls"] = CalcularRutasDenegadas(todos, permitidos, request.ApplicationPath);
                        Session["menuDataEntorno"] = EntornoActual.ToString();

                        if (categoriaUsuario == 2) // PEEC
                            Session["permisosUsuarioEESSPEEC"] = dal.ObtenerUsuarioEESSPEEC(Logueado.idUsuario);
                    }


                    //
                    //int categoriaUsuario = Session["UsuarioCategoriaSeleccionado"] == null ? 1 : (int)Session["UsuarioCategoriaSeleccionado"];
                    //if (categoriaUsuario == 2)
                    //{
                    //    if (!new UsuarioDal().ObtenerUsuarioEESSPEEC(Logueado.idUsuario).Any())
                    //    {
                    //        Session.RemoveAll();
                    //        RedirectToAction("Index", "Login");
                    //    }
                    //}

                    //var diasCaducar = (Logueado.fechaCaducidad - DateTime.Today).Days;
                    //ViewBag.MensajeCaducidad = diasCaducar > 0 ? $"Quedan {diasCaducar} día(s) para caducar su usuario." : diasCaducar == 0 ? $"Hoy vence su usuario. Realizar proceso de renovación." : $"Su usuario ya caducó. Que haces aquí?";
                }
                else
                {
                    RedirectToAction("Index", "Login");
                }

                var permisos = new List<Menu>();
                var nombreLocal = "";

                List<int> menupadre = new List<int>() { 5, 37, 59, 69, 88, 98 }; //para el despliegue de los menus del servidor TX.

                if (isLogin)
                {
                    if (Session["menuData"] == null)
                    {
                        var dal = new UsuarioDal();
                        int categoriaUsuario = Session["UsuarioCategoriaSeleccionado"] == null ? 1 : (int)Session["UsuarioCategoriaSeleccionado"];
                        permisos = dal.getMenuUsuario(Logueado.idUsuario, categoriaUsuario);
                        // TX
                        permisos = permisos.Where(x => !menupadre.Contains(x.idMenuPadre) && !menupadre.Contains(x.idMenu)).ToList();
                        
                        if(categoriaUsuario == 2)//peec
                        {
                            Session["permisosUsuarioEESSPEEC"] = dal.ObtenerUsuarioEESSPEEC(Logueado.idUsuario);
                        }
                        
                        Session["menuData"] = permisos;
                    }

                    if (Session["establecimientoSeleccionado"] != null)
                    {
                        EstablecimientoSeleccionado = Session["establecimientoSeleccionado"] as Establecimiento;

                        if (EstablecimientoSeleccionado != null)
                            nombreLocal = EstablecimientoSeleccionado.Nombre;
                    }

                    if (Session["selLaboratorio"] != null)
                    {
                        LaboratorioSeleccionado = Session["selLaboratorio"] as Laboratorio;

                        if (LaboratorioSeleccionado != null)
                            nombreLocal = LaboratorioSeleccionado.Nombre;
                    }
                    //Examenes Usuario
                    if (Session["ExamenesUsuario"] != null)
                    {
                        ExamenesByUsuario = (List<Model.Examen>)Session["ExamenesUsuario"];
                    }
                    //
                    permisos = Session["menuData"] as List<Menu>;
                }

                ViewBag.establecimientoSeleccionado = EstablecimientoSeleccionado;
                ViewBag.laboratorioSeleccionado = LaboratorioSeleccionado;
                ViewBag.nombreLocal = nombreLocal;


                ViewBag.isLogin = isLogin;
                ViewBag.permisos = permisos;

                //Examenes Usuario
                ViewBag.ExamenesByUsuario = ExamenesByUsuario;
                //
            }
        }
        /// <summary>
        /// Descripción: Metodo que redireciona a la pagina de Login, antes indica que el tiempo de login venció.
        /// Author: Terceros.
        /// Fecha Creacion: 01/01/2017
        /// Fecha Modificación: 02/02/2017.
        /// Modificación: Se agregaron comentarios.
        /// </summary>
        /// <param name="filterContext"></param>
        protected override void OnActionExecuting(ActionExecutingContext filterContext)
        {
            var request = filterContext.HttpContext.Request;

            if (request.Url == null)
                throw new InvalidOperationException();

            var url = new UrlHelper(request.RequestContext);

            var absolutePath = request.Url.AbsolutePath;
            var path = absolutePath.EndsWith("/") ? absolutePath : absolutePath + "/";

            if ((filterContext.Controller.ValueProvider.GetValue("controller").AttemptedValue.ToLower() != "comun"
                &&
                (filterContext.Controller.ValueProvider.GetValue("action").AttemptedValue.ToLower() != "obtenerestadoreniec"
                || filterContext.Controller.ValueProvider.GetValue("action").AttemptedValue.ToLower() != "desactivarreniec"
                || filterContext.Controller.ValueProvider.GetValue("action").AttemptedValue.ToLower() != "activarreniec"
                || filterContext.Controller.ValueProvider.GetValue("action").AttemptedValue.ToLower() != "eliminardatosexamenporusuario"
                || filterContext.Controller.ValueProvider.GetValue("action").AttemptedValue.ToLower() != "limpiartodosdatosexamenes"
                || filterContext.Controller.ValueProvider.GetValue("action").AttemptedValue.ToLower() != "tabletypeprueba")
                ))
                //&&
                //(filterContext.Controller.ValueProvider.GetValue("controller").AttemptedValue.ToLower() != "reporteresultados")
                //&& (filterContext.Controller.ValueProvider.GetValue("action").AttemptedValue.ToLower() != "descargaresultados")
                //)
            {               
                if (Session["UsuarioLogin"] == null)
                {
                    if (path == url.Action("Index", "Home"))
                    {
                        filterContext.Result = new RedirectToRouteResult(new RouteValueDictionary(new { action = "Index", controller = "Login" }));
                    }
                    else
                    {
                        if (request.IsAjaxRequest())
                        {
                            filterContext.HttpContext.Response.StatusCode = (int)System.Net.HttpStatusCode.Unauthorized;

                            filterContext.Result = new JsonResult
                            {
                                JsonRequestBehavior = JsonRequestBehavior.AllowGet,
                                Data = new
                                {
                                    Url = url.Action("Timeout", "Login")
                                }
                            };
                        }
                        else
                        {
                            filterContext.Result = new RedirectToRouteResult(new RouteValueDictionary(new { action = "Timeout", controller = "Login" }));
                        }
                    }
                }
            }

            base.OnActionExecuting(filterContext);
        }

        //TODO: Move this out too?
        protected static T GetSetting<T>(string settingName)
        {
            return WebConfig.GetSetting<T>(settingName);
        }
        private bool SesionValida()
        {
            var usuario = Session["UsuarioLogin"] as Usuario;
            if (usuario == null)
                return false;

            // Usuarios PEEC: deben tener al menos un establecimiento asignado.
            if (ObtenerCategoriaUsuario() == 2 &&
                !new UsuarioDal().ObtenerUsuarioEESSPEEC(usuario.idUsuario).Any())
            {
                Session.RemoveAll();
                return false;
            }

            return true;
        }

        private int ObtenerCategoriaUsuario()
        {
            return Session["UsuarioCategoriaSeleccionado"] == null
                ? 1
                : (int)Session["UsuarioCategoriaSeleccionado"];
        }

        private static RedirectToRouteResult RedirigirA(string action, string controller)
        {
            return new RedirectToRouteResult(
                new RouteValueDictionary(new { action, controller }));
        }
        protected override void OnAuthorization(AuthorizationContext filterContext)
        {
            
        }
    }
}