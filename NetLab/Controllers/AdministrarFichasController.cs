using BusinessLayer;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using Model;
using System.Web.Mvc;
using NetLab.Helpers;
using System.Globalization;
using System.Security.Principal;
using System.Runtime.InteropServices;
using System.IO;

namespace NetLab.Controllers
{
    public class AdministrarFichasController : ParentController
    {
        string userName = ConfigurationManager.AppSettings["usuario"];
        string password = ConfigurationManager.AppSettings["password"];
        string dominio = ConfigurationManager.AppSettings["dominio"];
        // GET: AdminsitrarFichas
        public ActionResult Index()
        {
            var usuarioBl = new UsuarioBl();
            if (!usuarioBl.VerificarUsuarioActivoPorBandeja(Logueado.idUsuario, 7))
            {
                usuarioBl.RegistrarIntentoAccesoLog(Logueado.idUsuario, "DescargaFichas-Index");
                return View("~/Views/Shared/AccesoNoAutorizado.cshtml");
            }

            if (!((List<Menu>)Session["menuData"]).SelectMany(s => s.hijos).Any(x => x.URL.Contains("/AdministrarFichas/Index")))
            {
                usuarioBl.RegistrarIntentoAccesoLog(Logueado.idUsuario, "AdministrarFichas-3-Index-SessionPermisos");
                return View("~/Views/Shared/AccesoNoAutorizado.cshtml");
            }

            ViewBag.fechaDesde = DateTime.Now.ToDefaultDateFormatString();
            ViewBag.fechaHasta = DateTime.Now.ToDefaultDateFormatString();
            return View(new List<AdministrarFichas>());
        }
        [HttpPost]
        public ActionResult Index(string esFechaRegistro,string fechaDesde, string fechaHasta, string codigoMuestra)
        {
            int idUsuario = Logueado.idUsuario;
            var usuarioBl = new UsuarioBl();
            if (!((List<Menu>)Session["menuData"]).SelectMany(s => s.hijos).Any(x => x.URL.Contains("/AdministrarFichas/Index")))
            {
                usuarioBl.RegistrarIntentoAccesoLog(Logueado.idUsuario, "DescargaFichas-Index-SessionPermisos");
                return View("~/Views/Shared/AccesoNoAutorizado.cshtml");
            }
            var fechaDesdeA = new DateTime();
            var fechaHastaA = new DateTime();

            var fechaDesdeCriteria = fechaDesde ?? string.Empty;
            var fechaHastaCriteria = fechaHasta ?? string.Empty;

            if (!fechaDesdeCriteria.Equals(""))
                fechaDesdeA = DateTime.Parse(fechaDesdeCriteria, CultureInfo.CreateSpecificCulture("es-PE"));
            if (!fechaHastaCriteria.Equals(""))
                fechaHastaA = DateTime.Parse(fechaHastaCriteria, CultureInfo.CreateSpecificCulture("es-PE"));
            int tipo = int.Parse(esFechaRegistro);
            

            var LstData = new AdministrarFichasBl().GetAdministrarFichas(tipo,idUsuario,fechaDesdeA, fechaHastaA,codigoMuestra);

            return View(LstData);
        }
        #region Impersonate

        public ActionResult VerArchivo(string file)
        {
            string ruta = Session[file].ToString();
            if (impersonateValidUser(userName, dominio, password))
            {
                if (string.IsNullOrEmpty(ruta))
                {
                    ruta = retornaRutaFicha(file);
                }
            }

            byte[] fileBytes = System.IO.File.ReadAllBytes(ruta);
            string fileName = file.Trim() + ".pdf";
            return File(fileBytes, System.Net.Mime.MediaTypeNames.Application.Octet, fileName);
        }

        public bool ValidaFicha(string ficha)
        {
            return String.IsNullOrEmpty(retornaRutaFicha(ficha)) ? false : true;
        }
        public string retornaRutaFicha(string Ficha)
        {
            string ruta = string.Empty;
            string[] Rutas = {@"\\10.120.12.60\reposit$\",@"\\10.120.12.60\Reposit202101\",@"\\10.120.12.60\Reposit202102\",@"\\10.120.12.60\Reposit202103\",
                @"\\10.120.12.60\Reposit202104\",@"\\10.120.12.60\Reposit202105\",@"\\10.120.12.60\Reposit202106\",@"\\10.120.12.60\Reposit202107\",
                @"\\10.120.12.60\Reposit202108\",@"\\10.120.12.60\Reposit202109\",@"\\10.120.12.60\Reposit202110\",@"\\10.120.12.60\Reposit202111\",
                @"\\10.120.12.60\Reposit202112\",@"\\10.120.12.60\Reposit202201\",@"\\10.120.12.60\Reposit202202\",@"\\10.120.12.60\Reposit202203\",
                @"\\10.120.12.60\Reposit202204\",@"\\10.120.12.60\Reposit202205\",@"\\10.120.12.60\Reposit202206\",@"\\10.120.12.60\Reposit202207\",
                @"\\10.120.12.60\Reposit202208\",@"\\10.120.12.60\Reposit202209\",@"\\10.120.12.60\Reposit202210\",@"\\10.120.12.60\Reposit202211\",@"\\10.120.12.60\Reposit202212\",
                @"\\10.120.12.60\Reposit202301\",@"\\10.120.12.60\Reposit202302\",@"\\10.120.12.60\Reposit202303\",
                @"\\10.120.12.60\Reposit202304\",@"\\10.120.12.60\Reposit202305\",@"\\10.120.12.60\Reposit202306\",@"\\10.120.12.60\Reposit202307\",
                @"\\10.120.12.60\Reposit202308\",@"\\10.120.12.60\Reposit202309\",@"\\10.120.12.60\Reposit202310\",@"\\10.120.12.60\Reposit202311\",
                @"\\10.120.12.60\Reposit202312\",@"\\10.120.12.60\Reposit202401\",@"\\10.120.12.60\Reposit202402\",@"\\10.120.12.60\Reposit202403\",
                @"\\10.120.12.60\Reposit202404\",@"\\10.120.12.60\Reposit202405\",@"\\10.120.12.60\Reposit202406\",@"\\10.120.12.60\Reposit202407\"};
            if (impersonateValidUser(userName, dominio, password))
            {
                foreach (var itemRuta in Rutas)
                {
                    if (System.IO.File.Exists(Path.Combine(itemRuta, Ficha + ".pdf")))
                    {
                        ruta = Path.Combine(itemRuta, Ficha + ".pdf");
                        Session[Ficha] = ruta;
                        break;
                    }
                }
            }
            return ruta;
        }

        public const int LOGON32_LOGON_INTERACTIVE = 2;
        public const int LOGON32_PROVIDER_DEFAULT = 0;
        WindowsImpersonationContext impersonationContext;

        [DllImport("advapi32.dll")]
        public static extern int LogonUserA(String lpszUserName,
            String lpszDomain,
            String lpszPassword,
            int dwLogonType,
            int dwLogonProvider,
            ref IntPtr phToken);
        [DllImport("advapi32.dll", CharSet = CharSet.Auto, SetLastError = true)]
        public static extern int DuplicateToken(IntPtr hToken,
            int impersonationLevel,
            ref IntPtr hNewToken);

        [DllImport("advapi32.dll", CharSet = CharSet.Auto, SetLastError = true)]
        public static extern bool RevertToSelf();

        [DllImport("kernel32.dll", CharSet = CharSet.Auto)]
        public static extern bool CloseHandle(IntPtr handle);
        public bool impersonateValidUser(String userName, String domain, String password)
        {
            WindowsIdentity tempWindowsIdentity;
            IntPtr token = IntPtr.Zero;
            IntPtr tokenDuplicate = IntPtr.Zero;

            if (RevertToSelf())
            {
                if (LogonUserA(userName, domain, password, LOGON32_LOGON_INTERACTIVE,
                    LOGON32_PROVIDER_DEFAULT, ref token) != 0)
                {
                    if (DuplicateToken(token, 2, ref tokenDuplicate) != 0)
                    {
                        tempWindowsIdentity = new WindowsIdentity(tokenDuplicate);
                        impersonationContext = tempWindowsIdentity.Impersonate();
                        if (impersonationContext != null)
                        {
                            CloseHandle(token);
                            CloseHandle(tokenDuplicate);
                            return true;
                        }
                    }
                }
            }
            if (token != IntPtr.Zero)
                CloseHandle(token);
            if (tokenDuplicate != IntPtr.Zero)
                CloseHandle(tokenDuplicate);
            return false;
        }
        #endregion
    }
}