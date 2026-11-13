using DataLayer;
using Framework.WebCommon;
using Model;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using System.Web.Routing;
using Utilitario;

namespace NetLab.Controllers
{
    /// <summary>
    /// Enlaces desde los que se accede al sistema.
    /// </summary>
    public enum Entorno
    {
        Desconocido,
        Libre,          // Menu.enlaceLibre       (prod: www.netlabv2.ins.gob.pe)
        TX,             // Menu.enlaceTx          (prod: www.netlabv2tx.ins.gob.pe)
        Laboratorios,   // Menu.enlaceLaboratorio (prod: www.netlabv2laboratorios.ins.gob.pe)
        PeedMalaria     // Menús según UsuarioPeedInternacional (prod: www.netlabv2PeedMalaria.ins.gob.pe)
    }

    /// <summary>
    /// Controlador base: valida sesión, resuelve el enlace de acceso (web.config o host),
    /// filtra los menús por enlace y por permisos PEED Malaria, y bloquea el acceso por URL
    /// a opciones que no corresponden al enlace o al usuario.
    /// </summary>
    [Serializable()]
    public class ParentController : Controller
    {
        public Usuario Logueado;
        protected Establecimiento EstablecimientoSeleccionado;
        protected Laboratorio LaboratorioSeleccionado;

        protected Establecimiento EstablecimientoUsuario;
        protected List<Establecimiento> EstablecimientosUsuario;
        protected const string PageSize = "pageSize"; //TODO: Move it out of Parent controller
        // Alexander Buchelli - 7/12/18 - PageSize para ventanas modales con tablas sin cabecera
        protected const string PageSize1 = "pageSize1"; //TODO: Move it out of Parent controller
        protected List<Examen> ExamenesByUsuario;

        // ---- Enlace / entorno ---------------------------------------------------

        // Clave NUEVA a agregar solo en el web.config de QA y Dev (en Prod no se usa).
        // Valores: "TX", "LIBRE", "LABORATORIO", "PEEDMALARIA" (no distingue mayúsculas).
        // Ejemplo:  <add key="EnlaceNetLab" value="TX" />
        private const string EnlaceSettingKey = "EnlaceNetLab";

        protected string HostActual { get; private set; }
        protected Entorno EntornoActual { get; private set; }

        private static readonly Dictionary<string, Entorno> EntornosPorHost =
            new Dictionary<string, Entorno>(StringComparer.OrdinalIgnoreCase)
            {
                { "www.netlabv2.ins.gob.pe",  Entorno.Libre },
                { "www.netlabv2tx.ins.gob.pe", Entorno.TX },
                //{ "www.netlabv2txQANube.ins.gob.pe", Entorno.TX },
                { "www.netlabv2laboratorios.ins.gob.pe", Entorno.Laboratorios }, //solo para prod, QA y Dev usan el mismo host    
                //{ "www.netlabv2labQANube.ins.gob.pe", Entorno.Laboratorios },
                { "www.netlabv2PeedMalaria.ins.gob.pe",  Entorno.PeedMalaria }
            };

        /// <summary>
        /// Producción (useConnectionProd = true): el enlace lo define SOLO el dominio.
        /// QA / Dev: primero la clave EnlaceNetLab del web.config; si no existe, el host.
        /// </summary>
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
                    return Entorno.Libre;
                case "laboratorio":
                case "laboratorios":
                    return Entorno.Laboratorios;
                case "peedmalaria":
                case "peed":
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

        private static string ObtenerHost(HttpRequestBase request)
        {
            // Si hay proxy/balanceador, descomentar y confirmar con infraestructura:
            // var forwarded = request.Headers["X-Forwarded-Host"];
            // if (!string.IsNullOrWhiteSpace(forwarded)) return forwarded.Split(',')[0].Trim();

            return request.Url != null ? request.Url.Host : null;
        }

        // ---- Acciones públicas (no requieren sesión) ---------------------------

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

        // ---- Filtro de menús ----------------------------------------------------

        /// <summary>
        /// Enlace PEED Malaria: solo los menús asignados al usuario en UsuarioPeedInternacional
        /// (más sus menús padre, para no romper el árbol).
        /// Demás enlaces: solo los menús con el flag del enlace en 1
        /// (los menús PEED Malaria deben tener los 3 flags en 0).
        /// </summary>
        private List<Menu> FiltrarMenus(List<Menu> menus, HashSet<int> idsInternacional)
        {
            switch (EntornoActual)
            {
                case Entorno.PeedMalaria:
                    {
                        return EsArbol(menus)
                            ? FiltrarArbolPorIds(menus, idsInternacional)
                            : IncluirConAncestros(menus, idsInternacional);
                    }
                case Entorno.TX:
                    return FiltrarPorEnlace(menus, m => m.enlaceTx == 1);
                case Entorno.Laboratorios:
                    return FiltrarPorEnlace(menus, m => m.enlaceLaboratorio == 1);
                case Entorno.Libre:
                default:
                    // Entorno no reconocido (localhost, IP, etc.) => se trata como enlace libre.
                    return FiltrarPorEnlace(menus, m => m.enlaceLibre == 1);
            }
        }
        /// <summary>
        /// Enlace PEED Malaria con menús jerárquicos: conserva los menús cuyo idMenu está en 'ids'
        /// y los que tienen algún descendiente en 'ids' (para no romper el árbol).
        /// </summary>
        private static List<Menu> FiltrarArbolPorIds(List<Menu> menus, HashSet<int> ids)
        {
            var resultado = new List<Menu>();

            foreach (var menu in menus)
            {
                var hijos = menu.hijos != null
                    ? FiltrarArbolPorIds(menu.hijos, ids)
                    : new List<Menu>();

                if (ids.Contains(menu.idMenu) || hijos.Count > 0)
                {
                    if (menu.hijos != null)
                        menu.hijos = hijos;

                    resultado.Add(menu);
                }
            }

            return resultado;
        }
        /// <summary>
        /// Lista plana con todos los menús, incluidos los descendientes de 'hijos' (sin repetir idMenu).
        /// </summary>
        private static List<Menu> Aplanar(IEnumerable<Menu> menus)
        {
            var resultado = new List<Menu>();
            var vistos = new HashSet<int>();
            Action<IEnumerable<Menu>> visitar = null;

            visitar = lista =>
            {
                foreach (var menu in lista)
                {
                    if (!vistos.Add(menu.idMenu))
                        continue;

                    resultado.Add(menu);

                    if (menu.hijos != null)
                        visitar(menu.hijos);
                }
            };

            visitar(menus);
            return resultado;
        }

        // ---- Menús con jerarquía (Menu.hijos) ------------------------------------

        private static bool EsArbol(List<Menu> menus)
        {
            return menus.Any(m => m.hijos != null && m.hijos.Count > 0);
        }
        /// <summary>
        /// Deja los menús cuyo propio flag cumple 'pertenece', y poda sus 'hijos' de forma recursiva.
        /// Si un menú no cumple, desaparece junto con todo su subárbol.
        /// Funciona igual con listas planas (hijos vacío) y con listas jerárquicas.
        /// OJO: modifica 'hijos' de los objetos recibidos.
        /// </summary>
        private static List<Menu> FiltrarPorEnlace(List<Menu> menus, Func<Menu, bool> pertenece)
        {
            var resultado = new List<Menu>();

            foreach (var menu in menus)
            {
                var tieneHijos = menu.hijos != null && menu.hijos.Count > 0;
                var hijosFiltrados = tieneHijos
                    ? FiltrarPorEnlace(menu.hijos, pertenece)
                    : new List<Menu>();

                if (!pertenece(menu) && hijosFiltrados.Count == 0)
                    continue;

                if (tieneHijos)
                    menu.hijos = hijosFiltrados;

                resultado.Add(menu);
            }

            return resultado;
        }
        /// <summary>
        /// Devuelve los menús cuyo idMenu está en 'ids' junto con toda su cadena de menús padre.
        /// </summary>
        private static List<Menu> IncluirConAncestros(List<Menu> menus, HashSet<int> ids)
        {
            var porId = menus
                .GroupBy(m => m.idMenu)
                .ToDictionary(g => g.Key, g => g.First());

            var incluir = new HashSet<int>();

            foreach (var menu in menus.Where(m => ids.Contains(m.idMenu)))
            {
                var actual = menu;

                // Add devuelve false si ya estaba: sus ancestros ya fueron incluidos.
                while (actual != null && incluir.Add(actual.idMenu))
                {
                    Menu padre;
                    actual = porId.TryGetValue(actual.idMenuPadre, out padre) ? padre : null;
                }
            }

            return menus.Where(m => incluir.Contains(m.idMenu)).ToList();
        }

        // ---- Validación de acceso por URL ---------------------------------------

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

        // ---- Initialize: solo CARGA datos (no redirige) -------------------------

        protected override void Initialize(RequestContext requestContext)
        {
            base.Initialize(requestContext);

            var request = requestContext.HttpContext.Request;

            HostActual = "www.netlabv2.ins.gob.pe";//ObtenerHost(request);
            EntornoActual = ResolverEntorno(HostActual);

            ViewBag.HostActual = HostActual;
            ViewBag.EntornoActual = EntornoActual.ToString();

            new bsPage().LogInfo("ParentController.Inf", "1.- Seteo del hostin actual", HostActual + " - " + EntornoActual);
            if (EsAccionPublica(requestContext.RouteData))
                return;

            Logueado = Session["UsuarioLogin"] as Usuario;
            var isLogin = Logueado != null;

            var permisos = new List<Menu>();
            var nombreLocal = "";

            if (isLogin)
            {
                EstablecimientosUsuario = Session["EstablecimientosLogin"] as List<Establecimiento>;
                ViewBag.nombreUsuario = Logueado.nombres + " " + Logueado.apellidoPaterno + " " + Logueado.apellidoMaterno;
                ViewBag.establecimientosUsuario = EstablecimientosUsuario;

                int categoriaUsuario = ObtenerCategoriaUsuario();
                new bsPage().LogInfo("ParentController.Inf", "2.- categoriaUsuario", categoriaUsuario.ToString());
                // El menú se cachea en sesión y se reconstruye si cambió el enlace de acceso.
                var entornoMenu = Session["menuDataEntorno"] as string;

                if (Session["menuData"] == null
                    || Session["esUsuarioInternacional"] == null
                    || entornoMenu != EntornoActual.ToString())
                {
                    var dal = new UsuarioDal();

                    // Una sola consulta. Si el usuario tiene filas en MenuUsuarioInternacional
                    // es un usuario internacional: solo puede usar el enlace PEED Malaria.
                    var idsInternacional = new HashSet<int>(
                        dal.ObtenerMenusPeedInternacionalUsuario(Logueado.idUsuario));
                    Session["esUsuarioInternacional"] = idsInternacional.Count > 0;

                    var todos = dal.getMenuUsuario(Logueado.idUsuario, categoriaUsuario);
                    // Aplanar ANTES de filtrar: el filtro poda 'hijos' y después ya no se verían
                    // los menús denegados (necesarios para bloquear su URL).
                    var todosPlano = Aplanar(todos);

                    var permitidos = FiltrarMenus(todos, idsInternacional);

                    Session["menuData"] = permitidos;
                    Session["menuDenegadoUrls"] = CalcularRutasDenegadas(todosPlano, Aplanar(permitidos), request.ApplicationPath);
                    Session["menuDataEntorno"] = EntornoActual.ToString();

                    if (categoriaUsuario == 2) // PEEC
                        Session["permisosUsuarioEESSPEEC"] = dal.ObtenerUsuarioEESSPEEC(Logueado.idUsuario);
                }

                var establecimiento = Session["establecimientoSeleccionado"] as Establecimiento;
                if (establecimiento != null)
                {
                    EstablecimientoSeleccionado = establecimiento;
                    nombreLocal = establecimiento.Nombre;
                }

                var laboratorio = Session["selLaboratorio"] as Laboratorio;
                if (laboratorio != null)
                {
                    LaboratorioSeleccionado = laboratorio;
                    nombreLocal = laboratorio.Nombre;
                }

                var examenes = Session["ExamenesUsuario"] as List<Examen>;
                if (examenes != null)
                    ExamenesByUsuario = examenes;

                permisos = Session["menuData"] as List<Menu> ?? new List<Menu>();
            }

            ViewBag.establecimientoSeleccionado = EstablecimientoSeleccionado;
            ViewBag.laboratorioSeleccionado = LaboratorioSeleccionado;
            ViewBag.nombreLocal = nombreLocal;
            ViewBag.isLogin = isLogin;
            ViewBag.permisos = permisos;
            ViewBag.ExamenesByUsuario = ExamenesByUsuario;
        }

        // ---- OnActionExecuting: ÚNICO lugar donde se valida sesión/acceso y se redirige ----

        protected override void OnActionExecuting(ActionExecutingContext filterContext)
        {
            if (!EsAccionPublica(filterContext.RouteData))
            {
                var request = filterContext.HttpContext.Request;
                var url = new UrlHelper(request.RequestContext);

                // 1) Sesión
                if (!SesionValida())
                {
                    var path = request.Url != null ? request.Url.AbsolutePath : "/";
                    if (!path.EndsWith("/")) path += "/";

                    if (path == url.Action("Index", "Home"))
                    {
                        filterContext.Result = RedirigirA("Index", "Login");
                    }
                    else if (request.IsAjaxRequest())
                    {
                        filterContext.HttpContext.Response.StatusCode = (int)System.Net.HttpStatusCode.Unauthorized;
                        filterContext.Result = new JsonResult
                        {
                            JsonRequestBehavior = JsonRequestBehavior.AllowGet,
                            Data = new { Url = url.Action("Timeout", "Login") }
                        };
                    }
                    else
                    {
                        filterContext.Result = RedirigirA("Timeout", "Login");
                    }

                    return; // corta el pipeline: la acción no se ejecuta
                }

                // 2) Acceso a la opción según enlace / permisos PEED Malaria
                if (!TieneAccesoARuta(filterContext.RouteData))
                {
                    if (request.IsAjaxRequest())
                        filterContext.Result = new HttpStatusCodeResult(System.Net.HttpStatusCode.Forbidden);
                    else
                        filterContext.Result = RedirigirA("Index", "Home");

                    return;
                }
            }

            base.OnActionExecuting(filterContext);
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

            // Usuarios internacionales (con filas en MenuUsuarioInternacional):
            //   solo pueden usar el enlace PEED Malaria.
            // Usuarios nacionales (sin filas):
            //   pueden usar TX, Libre y Laboratorios, pero no el enlace PEED Malaria.
            // (Initialize ya dejó en sesión esUsuarioInternacional y los menús permitidos.)
            var esInternacional = (Session["esUsuarioInternacional"] as bool?) == true;
            var menus = Session["menuData"] as List<Menu>;

            var acceso = LeerBool("useConnectionPeedInternacional");

            var accesoPermitido = EntornoActual == Entorno.PeedMalaria
                ? esInternacional && menus != null && menus.Count > 0
                : !esInternacional;
            if (acceso)
            {
                if (!accesoPermitido)
                {
                    Session.RemoveAll();
                    return false;
                }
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

        // ---- Utilidades -------------------------------------------------------------

        //TODO: Move this out too?
        protected static T GetSetting<T>(string settingName)
        {
            return WebConfig.GetSetting<T>(settingName);
        }

        // Se mantiene vacío por compatibilidad con el comportamiento original.
        protected override void OnAuthorization(AuthorizationContext filterContext)
        {
        }
    }
}
