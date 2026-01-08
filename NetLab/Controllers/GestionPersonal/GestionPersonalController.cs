using BusinessLayer;
using BusinessLayer.Compartido;
using BusinessLayer.Compartido.Enums;
using BusinessLayer.GestionPersonal;
using Model;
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
using NetLab.App_Code;
using Rotativa;
using Model.InventarioMTV;

namespace NetLab.Controllers
{
    public class GestionPersonalController : ParentController
    {
        private readonly GestionPersonalBl _GestionPersonalBl;
        string userName = new Helpers.FileServer().ObtenerUsuario().userName;
        string password = new Helpers.FileServer().ObtenerUsuario().password;
        string dominio = new Helpers.FileServer().ObtenerUsuario().dominio;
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

            var tipoParticipacionList = new List<SelectListItem>();
            foreach (var itemDetalle in listaBl.GetListaByOpcion(OpcionLista.tipoParticipacion).ListaDetalle)
                tipoParticipacionList.Add(new SelectListItem
                {
                    Text = itemDetalle.Glosa,
                    Value = Convert.ToString(itemDetalle.IdDetalleLista)
                });

            ViewBag.tipoParticipacionList = tipoParticipacionList;

            var profesionList = new List<SelectListItem>();
            foreach (var itemDetalle in listaBl.GetListaByOpcion(OpcionLista.Profesion).ListaDetalle)
                profesionList.Add(new SelectListItem
                {
                    Text = itemDetalle.Glosa,
                    Value = Convert.ToString(itemDetalle.IdDetalleLista)
                });

            ViewBag.profesionList = profesionList;

            var conceptoNivelAcademicoList = new List<SelectListItem>();
            foreach (var itemDetalle in listaBl.GetListaByOpcion(OpcionLista.conceptoNivelAcademico).ListaDetalle)
                conceptoNivelAcademicoList.Add(new SelectListItem
                {
                    Text = itemDetalle.Glosa,
                    Value = Convert.ToString(itemDetalle.IdDetalleLista)
                });

            ViewBag.conceptoNivelAcademicoList = conceptoNivelAcademicoList;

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
        public ActionResult RegistrarPersonal(string nombres, string apellidoPaterno, string apellidoMaterno, string estadoCivil, string nacionalidad, string nroDocumento, string nroRuc, string direccionActual, string nroTelefonofijo, string nroTelefonoCelular, string email, string ActualDepartamento, string ActualProvincia, string ActualDistrito, string profesion, string fechaIngreso)
        {
            string xfechaIngreso = "";

            xfechaIngreso = fechaIngreso.ToString();
            var oPersonal = new Personal()
            {
                nombres = nombres,
                apellidoPaterno = apellidoPaterno,
                apellidoMaterno = apellidoMaterno,
                nroDocumento = nroDocumento,
                nroRuc = nroRuc,
                estadoCivil = int.Parse(estadoCivil),
                nacionalidad = nacionalidad,
                direccionActual = direccionActual,
                nroTelefonoCelular = nroTelefonoCelular,
                nroTelefonoFijo = nroTelefonofijo,
                email = email,
                codigoUbigeo = ActualDepartamento + ActualProvincia + ActualDistrito,
                IdUsuarioRegistro = Logueado.idUsuario,
                fechaIngreso = DateTime.Parse(fechaIngreso),
                profesion = int.Parse(profesion)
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
        public FilePathResult DescargarArchivo(string ruta, string filename)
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
        #region Conocimientos
        [HttpPost]
        public ActionResult RegsitrarConocimientoPersonal(HttpPostedFileBase imgArchivoConocimiento, string idPersonal, string nombreCurso, string nombreInstitucion, string inicio, string fin, string tipoParticipacion)
        {
            var serverPath = "D:\\ArchivosPersonal\\Conocimientos\\" + Logueado.login;

            var fileName = "";
            var listaPersonalConocimiento = new List<PersonalConocimiento>();
            if (imgArchivoConocimiento.ContentLength > 0)
            {
                if (!Directory.Exists(serverPath))
                {
                    Directory.CreateDirectory(serverPath);
                }
                fileName = Path.GetFileName(imgArchivoConocimiento.FileName);
                var path = Path.Combine(serverPath, fileName);
                imgArchivoConocimiento.SaveAs(path);
                var xPersonalConocimiento = new PersonalConocimiento()
                {
                    IdPersonal = Guid.Parse(idPersonal),
                    nombreCurso = nombreCurso,
                    nombreInstitucion = nombreInstitucion,
                    inicioMesAnio = inicio,
                    finMesAnio = fin,
                    tipoParticipacion = tipoParticipacion,
                    nombreArchivo = fileName,
                    rutaArchivo = path,
                    IdUsuarioRegistro = Logueado.idUsuario
                };
                listaPersonalConocimiento = _GestionPersonalBl.insertPersonalConocimiento(xPersonalConocimiento);
            }
            return PartialView("_ArchivoPersonalConocimiento", listaPersonalConocimiento);

        }
        [HttpPost]
        public ActionResult EliminarConocimientoPersonal(string idPersonalConocimiento, string nombreArchivo, string idPersonal)
        {
            var serverPath = "D:\\ArchivosPersonal\\Conocimientos\\" + Logueado.login;
            if (Directory.Exists(serverPath))
            {
                if (System.IO.File.Exists(serverPath + "\\" + nombreArchivo))
                {
                    System.IO.File.Delete(Path.Combine(serverPath, nombreArchivo));
                }
            }
            return PartialView("_ArchivoPersonalConocimiento", _GestionPersonalBl.EliminarPersonalConocimiento(idPersonalConocimiento, idPersonal));
        }
        #endregion
        #region Experiencia
        [HttpPost]
        public ActionResult RegsitrarExperienciaPersonal(HttpPostedFileBase imgArchivoExperiencia, string idPersonal, string nombreInstitucion, string cargoInstitucion, string inicio, string fin, string actividadEspecifica)
        {
            var serverPath = "D:\\ArchivosPersonal\\ExperienciaLaboral\\" + Logueado.login;

            var fileName = "";
            var listPersonalExperienciaLaboral = new List<PersonalExperienciaLaboral>();
            if (imgArchivoExperiencia.ContentLength > 0)
            {
                if (!Directory.Exists(serverPath))
                {
                    Directory.CreateDirectory(serverPath);
                }
                fileName = Path.GetFileName(imgArchivoExperiencia.FileName);
                var path = Path.Combine(serverPath, fileName);
                imgArchivoExperiencia.SaveAs(path);
                var xPersonalExperienciaLaboral = new PersonalExperienciaLaboral()
                {
                    IdPersonal = Guid.Parse(idPersonal),
                    nombreInstitucion = nombreInstitucion,
                    cargoInstitucion = cargoInstitucion,
                    inicioMesAnio = inicio,
                    finMesAnio = fin,
                    actividadEspecifica = actividadEspecifica,
                    nombreArchivo = fileName,
                    rutaArchivo = path,
                    IdUsuarioRegistro = Logueado.idUsuario
                };
                listPersonalExperienciaLaboral = _GestionPersonalBl.insertPersonalExperiencia(xPersonalExperienciaLaboral);
            }
            return PartialView("_ArchivoPersonalExperienciaLaboral", listPersonalExperienciaLaboral);

        }
        [HttpPost]
        public ActionResult EliminarExperienciaPersonal(string idPersonalExperiencia, string nombreArchivo, string idPersonal)
        {
            var serverPath = "D:\\ArchivosPersonal\\ExperienciaLaboral\\" + Logueado.login;
            if (Directory.Exists(serverPath))
            {
                if (System.IO.File.Exists(serverPath + "\\" + nombreArchivo))
                {
                    System.IO.File.Delete(Path.Combine(serverPath, nombreArchivo));
                }
            }
            return PartialView("_ArchivoPersonalExperienciaLaboral", _GestionPersonalBl.EliminarPersonalExperiencia(idPersonalExperiencia, idPersonal));
        }
        #endregion
        #region Grado
        [HttpPost]
        public ActionResult RegsitrarGradoPersonal(HttpPostedFileBase imgArchivoGrado, string idPersonal, string nombreInstitucion, string especialidad, string inicio, string fin, string tituloObtenido, string ciudadPais, string horasLectivas)
        {
            var serverPath = "D:\\ArchivosPersonal\\FormacionAcademica\\" + Logueado.login;

            var fileName = "";
            var listPersonalGradoInstruccion = new List<PersonalGradoInstruccion>();
            if (imgArchivoGrado.ContentLength > 0)
            {
                if (!Directory.Exists(serverPath))
                {
                    Directory.CreateDirectory(serverPath);
                }
                fileName = Path.GetFileName(imgArchivoGrado.FileName);
                var path = Path.Combine(serverPath, fileName);
                imgArchivoGrado.SaveAs(path);
                var xPersonalGradoInstruccion = new PersonalGradoInstruccion()
                {
                    IdPersonal = Guid.Parse(idPersonal),
                    nombreInstitucion = nombreInstitucion,
                    idconceptoNivelAcademico = int.Parse(tituloObtenido),
                    especialidad = especialidad,
                    inicioMesAnio = inicio,
                    finMesAnio = fin,
                    ciudadPais = ciudadPais,
                    horasLectivas = decimal.Parse(horasLectivas),
                    nombreArchivo = fileName,
                    rutaArchivo = path,
                    IdUsuarioRegistro = Logueado.idUsuario
                };
                listPersonalGradoInstruccion = _GestionPersonalBl.insertPersonalGradoInstruccion(xPersonalGradoInstruccion);
            }
            return PartialView("_ArchivoPersonalGradoInstruccion", listPersonalGradoInstruccion);

        }
        [HttpPost]
        public ActionResult EliminarGradoPersonal(string idPersonalGradoInstruccion, string nombreArchivo, string idPersonal)
        {
            var serverPath = "D:\\ArchivosPersonal\\FormacionAcademica\\" + Logueado.login;
            if (Directory.Exists(serverPath))
            {
                if (System.IO.File.Exists(serverPath + "\\" + nombreArchivo))
                {
                    System.IO.File.Delete(Path.Combine(serverPath, nombreArchivo));
                }
            }
            return PartialView("_ArchivoPersonalGradoInstruccion", _GestionPersonalBl.EliminarPersonalGrado(idPersonalGradoInstruccion, idPersonal));
        }
        #endregion

        public ActionResult Induccion()
        {
            int tipo = 2;
            var PersonalInduccion = new List<BandejaInduccion>();
            //Responsable de comenzar la induccion            
            //Inactiva el boton de finalizar Proceso de induccin
            //Tipo = 1
            //Responsable de las aactividades especificas
            //Activa el boton de finalizar Proceso de induccin
            //SOlo estatus > 0 y quue pertenezzca al establecimiento asignado
            // tipo = 2

            ViewBag.tipo = tipo.ToString();
            PersonalInduccion = _GestionPersonalBl.GetBandejaInduccions(null, null, null, null, null, null, EstablecimientoSeleccionado.IdEstablecimiento).Where(x => x.tipo == tipo).ToList();
            var bandejaInduccion = new BandejaInduccion();
            bandejaInduccion.personalList = PersonalInduccion;
            return View("Induccion/Induccion", bandejaInduccion);
        }
        public JsonResult GetEstablecimientoActivEspecificas(string Prefix)
        {            
            var listaEstablecimientos = new List<Establecimiento>();
                    
            var laboratorioBl = new LaboratorioBl();
            var laboratorioList = StaticCache.ObtenerLaboratoriosFiltrado();
            //Falta agregar valor para la gestion de personal
            laboratorioList = string.IsNullOrWhiteSpace(Prefix) ? laboratorioList : laboratorioList.Where(x => x.Nombre.ToLower().Contains(Prefix.Trim().ToLower()) || x.CodigoUnico.ToLower().Contains(Prefix.Trim().ToLower())).ToList();

            return Json(laboratorioList, JsonRequestBehavior.AllowGet);
        }

        public string AsignarPersonal(string datos, int idEstablecimiento)
        {
            var xInduccion = new Induccion()
            {
                idUsuarioInduccion = Logueado.idUsuario,
                idEstablecimiento = idEstablecimiento,
                idsPersonalInduccion = datos
            };
            
            return _GestionPersonalBl.updatePersonalInduccion(xInduccion);
        }
        public string FinalizarProcesoInduccionPersonal(string idInduccionPersonal)
        {
            //no funciona
            var xInduccion = new Induccion()
            {
                idUsuarioInduccion = Logueado.idUsuario,
                idsPersonalInduccion = idInduccionPersonal
            };
            return _GestionPersonalBl.updatePersonalInduccionEspecifica(xInduccion);
        }
        //[HttpPost]
        public ActionResult DescargarPdfInduccion(string idPersonalInduccion)
        {
            var model = new InduccionPDF();
            string footer = Server.MapPath("~/Views/GestionPersonal/Induccion/footer.html");




            string customSwitches = string.Format(  "--footer-html \"{0}\" " +
                                                    "--footer-spacing \"10\" " +
                                                    "--footer-line  " +
                                                    "--footer-font-size \"10\" ", footer);

            return new ViewAsPdf("ModeloFOR_CNSP_008", model)
            {
                FileName = "FOR-CNSP-008.pdf",
                PageSize = Rotativa.Options.Size.A4,
                PageOrientation = Rotativa.Options.Orientation.Portrait,
                PageMargins = new Rotativa.Options.Margins(10, 10, 30, 10),
                CustomSwitches = customSwitches
            };
        }
    }
}