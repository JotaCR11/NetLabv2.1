using BusinessLayer.Compartido;
using BusinessLayer.Compartido.Enums;
using BusinessLayer.GestionPersonal;
using Model.GestionPersonal;
using NetLab.Helpers;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.IO;
using System.Linq;
using System.Runtime.InteropServices;
using System.Security.Principal;
using System.Web;
using System.Web.Mvc;

namespace NetLab.Controllers
{
    public class GestionPersonalController : ParentController
    {
        private readonly GestionPersonalBl _GestionPersonalBl;
        string userName = ConfigurationManager.AppSettings["usuario"];
        string password = ConfigurationManager.AppSettings["password"];
        string dominio = ConfigurationManager.AppSettings["dominio"];
        public GestionPersonalController(GestionPersonalBl gestionPersonalBl)
        {
            _GestionPersonalBl = gestionPersonalBl;
        }
        public GestionPersonalController() : this(new GestionPersonalBl())
        {
        }
        // GET: Personal
        public ActionResult Personal()
        {
            var listaBl = new ListaBl();
            var estadoCivilList = new List<SelectListItem>();

            foreach (var itemDetalle in listaBl.GetListaByOpcion(OpcionLista.estadoCivil).ListaDetalle)
                estadoCivilList.Add(new SelectListItem
                {
                    Text = itemDetalle.Glosa,
                    Value = Convert.ToString(itemDetalle.IdDetalleLista)
                });

            ViewBag.estadoCivilList = estadoCivilList;

            var nacionalidadList = new List<SelectListItem>();

            foreach (var itemDetalle in listaBl.GetListaByOpcion(OpcionLista.Nacionalidad).ListaDetalle)
                nacionalidadList.Add(new SelectListItem
                {
                    Text = itemDetalle.Glosa,
                    Value = Convert.ToString(itemDetalle.IdDetalleLista)
                });

            ViewBag.nacionalidadList = nacionalidadList;

            var Personal = new Personal();
            Personal = _GestionPersonalBl.getPersonalbyId(Logueado.idUsuario);
            if (Personal.Ubigeo == null)
            {
                Personal.Ubigeo = new Model.Ubigeo();
                Personal.Ubigeo.Id = "      ";
            }


            return View(Personal);
        }
        [HttpPost]
        public ActionResult RegistrarPersonal(string nombres, string apellidoPaterno, string apellidoMaterno, string estadoCivil, string nacionalidad, string nroDocumento, string nroRuc, string direccionActual, string nroTelefonofijo, string nroTelefonoCelular, string email, string ActualDepartamento, string ActualProvincia, string ActualDistrito, HttpPostedFileBase imgArchivoPersonal)
        {
            //UploadFile(imgArchivoPersonal);

            var oPersonal = new Personal()
            {
                nombres = nombres,
                apellidoPaterno = apellidoPaterno,
                apellidoMaterno = apellidoMaterno,
                nroDocumento = nroDocumento,
                nroRuc = nroRuc,
                direccionActual = direccionActual,
                nroTelefonoCelular = nroTelefonoCelular,
                nroTelefonoFijo = nroTelefonofijo,
                email = email,
                codigoUbigeo = ActualDepartamento + ActualProvincia + ActualDistrito
            };
            _GestionPersonalBl.insertPersonalDatoPersonal(oPersonal);

            return RedirectToAction("Personal");
        }
        [HttpPost]
        public ActionResult UploadFile(HttpPostedFileBase imgArchivoPersonal)
        {
            var serverPath = "D:\\ArchivosPersonal\\" + Logueado.login;
            var idPersonal = Request.Form[0];
            var fileName = "";
            var listaArchivo = new List<ArchivoPersonal>();
            if (imgArchivoPersonal.ContentLength > 0)
            {
                if (!Directory.Exists(serverPath))
                {
                    Directory.CreateDirectory(serverPath);
                }
                fileName = Path.GetFileName(imgArchivoPersonal.FileName);
                var path = Path.Combine(serverPath, fileName);
                imgArchivoPersonal.SaveAs(path);
                var xArchivoPersonal = new ArchivoPersonal()
                {
                    idPersonal = Guid.Parse(idPersonal),
                    nombreArchivo = fileName,
                    ruta = path
                };
                listaArchivo = _GestionPersonalBl.AdjuntarArchivoPersonal(xArchivoPersonal);
            }
            return PartialView("_ArchivoPersonal", listaArchivo);
         
        }
        public FilePathResult DescargarArchivo(string ruta,string filename)
        {
            //if (impersonateValidUser(userName, dominio, password))
            //{
            //    ruta = System.Configuration.ConfigurationManager.AppSettings["rutaFichas"] + file.Trim() + ".pdf";
            //}

            return File(ruta, "multipart/form-data", filename);
        }
        [HttpPost]
        public ActionResult EliminarArchivo(string idarchivo, string nombreArchivo)
        {            
            var serverPath = "D:\\ArchivosPersonal\\" + Logueado.login;
            
            if (Directory.Exists(serverPath))
            {                
                if (System.IO.File.Exists(serverPath + "\\" + nombreArchivo))
                {
                    System.IO.File.Delete(Path.Combine(serverPath, nombreArchivo));                    
                }                
            }         
            return PartialView("_ArchivoPersonal", _GestionPersonalBl.EliminarArchivoPersonal(idarchivo));
        }
        #region Impersonate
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