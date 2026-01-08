using System;
using System.Collections.Generic;
using System.Configuration;
using System.IO;
using System.Runtime.InteropServices;
using System.Security.Principal;
using System.Web.Mvc;
using BusinessLayer;
using BusinessLayer.Interfaces;
using Model;
using NetLab.Controllers.FormConverter;
using NetLab.Controllers.FormConverter.Entities;
using NetLab.Controllers.FormConverter.Interfaces;
using NetLab.Models;
using PagedList;

namespace NetLab.Controllers
{
    public class LaboratorioController : ParentController
    {
        private const string ContentJpg = "image/png";
        private readonly ILaboratorioBl _laboratorioBl;
        private readonly IExamenBl _examenBl;
        private readonly ILaboratorioExamenBl _laboratorioExamenBl;
        private readonly ILaboratorioConverter _laboratorioConverter;
        string userName = new Helpers.FileServer().ObtenerUsuario().userName;
        string password = new Helpers.FileServer().ObtenerUsuario().password;
        string dominio = new Helpers.FileServer().ObtenerUsuario().dominio;

        public LaboratorioController(ILaboratorioBl laboratorioBl, ILaboratorioExamenBl laboratorioExamenBl, ILaboratorioConverter laboratorioConverter, IExamenBl examenBl)
        {
            _laboratorioBl = laboratorioBl;
            _laboratorioExamenBl = laboratorioExamenBl;
            _laboratorioConverter = laboratorioConverter;
            _examenBl = examenBl;
        }

        public LaboratorioController() : this(new LaboratorioBl(), new LaboratorioExamenBl(), new LaboratorioConverter(), new ExamenBl())
        {
        }

        [HttpGet]
        public ActionResult Index(int? page, string search)
        {
            if (search == null)
            {
                return View();
            }
            var pageNumber = page ?? 1;

            var laboratorios = _laboratorioBl.GetLaboratoriosByNombre(search);
            var pageOfLaboratorios = laboratorios.ToPagedList(pageNumber, GetSetting<int>(PageSize));

            ViewBag.search = search;

            return View(pageOfLaboratorios);
        }

        [HttpGet]
        public ActionResult AgregarExamenes(int id)
        {
            var laboratorio = _laboratorioBl.GetLaboratorioById(id);
            var examenes = _laboratorioExamenBl.GetExamenesByLaboratorio(id);

            var model = new LaboratorioExamenViewModels
            {
                Laboratorio = laboratorio,
                Examenes = examenes
            };

            return View("LaboratorioExamen", model);
        }

        [HttpGet]
        //public ActionResult AgregarExamen(int idLaboratorio)
        //{
        //    var model = new ExamenLaboratorio
        //    {
        //        IdLaboratorio = idLaboratorio
        //    };

        //    return PartialView("_AgregarExamen", model);
        //}
        public ActionResult AgregarExamen(int idLaboratorio, string Nombre)
        {
            ViewBag.idLaboratorio = idLaboratorio;
            ViewBag.Nombrelab = Nombre;
            return PartialView("_AgregarExamen");
        }


        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult GuardarExamen(ExamenLaboratorio model)
        {
            model.IdUsuarioRegistro = Logueado.idUsuario;

            _laboratorioExamenBl.InsertExamenByLaboratorio(model);

            return PartialView("_AgregarExamen", model);

            //return RedirectToAction("AgregarExamenes", new { id = model.IdLaboratorio });
        }

        [HttpGet]
        public ActionResult EliminarExamen(Guid idExamen, int idLaboratorio)
        {
            var examenLaboratorio = new ExamenLaboratorio
            {
                IdLaboratorio = idLaboratorio,
                IdExamen = idExamen,
                IdUsuarioEdicion = Logueado.idUsuario,
                Estado = 0
            };

            try
            {
                _laboratorioExamenBl.UpdateExamenByLaboratorio(examenLaboratorio);

                return RedirectToAction("AgregarExamenes", new { id = idLaboratorio });
            }
            catch
            {
                return View("Error");
            }
        }

        [HttpGet]
        public ActionResult EditarLaboratorio(int id, int? page, string search)
        {
            var laboratorio = _laboratorioBl.GetLaboratorioById(id);

            var model = new LaboratorioViewModels
            {
                Laboratorio = laboratorio
            };

            ViewBag.page = page;
            ViewBag.search = search;

            return PartialView("_EditarLaboratorio", model);
        }
        
        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult EditarLaboratorio(int id, int? page, string search, LaboratorioViewModels model)
        {
            try
            {
                var laboratorioConverterRequest = new LaboratorioConverterRequest
                {
                    Laboratorio = model.Laboratorio,
                    IdUsuarioLogueado = Logueado.idUsuario,
                    LaboratorioModel = model
                };



                var laboratorio = _laboratorioConverter.ConvertFrom(laboratorioConverterRequest);

                _laboratorioBl.UpdateLaboratorio(laboratorio);

                ViewBag.page = page;
                ViewBag.search = search;

                return RedirectToAction("Index", new { page, search });
            }
            catch (Exception)
            {
                return View("Error");
            }
        }
        [HttpGet]
        public ActionResult ShowLogoRegional(int id)
        {
            var laboratorio = _laboratorioBl.GetLaboratorioById(id);

            return File(laboratorio.LogoRegional, ContentJpg);
        }
        [HttpGet]
        public ActionResult ShowLogo(int id)
        {
            var laboratorio = _laboratorioBl.GetLaboratorioById(id);

            return File(laboratorio.Logo, ContentJpg);
        }

        [HttpGet]
        public ActionResult ShowSello(int id)
        {
            var laboratorio = _laboratorioBl.GetLaboratorioById(id);

            return File(laboratorio.Sello, ContentJpg);
        }

        [HttpPost]
        public string GetExamenes()
        {
            var data = Request.Params["data[q]"];

            var examenList = _examenBl.GetExamenesByNombre(data);

            var resultado = "{\"q\":\"" + data + "\",\"results\":[";

            var existeExamen = false;

            foreach (var examen in examenList)
            {
                resultado += "{\"id\":\"" + examen.idExamen + "\",\"text\":\"" + examen.nombre + "\"},";
                existeExamen = true;
            }

            if (existeExamen)
                resultado = resultado.Substring(0, resultado.Length - 1) + "]}";
            else
                resultado = resultado.Substring(0, resultado.Length) + "]}";

            return resultado;
        }

        [HttpGet]
        public ActionResult EditarExamen(Guid id, int idLaboratorio)
        {
            var examenLaboratorio = _laboratorioExamenBl.GetExamenLaboratorioById(id, idLaboratorio);
            //if (!string.IsNullOrEmpty(examenLaboratorio.rutaSello))
            //{
            //    examenLaboratorio.rutaSello = GetImageEESS(examenLaboratorio.rutaSello);
            //}

            //return PartialView("_EditarExamenSello", examenLaboratorio);
            return PartialView("_EditarExamen", examenLaboratorio);
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult EditarExamen(ExamenLaboratorio examenLaboratorio)
        {
            try
            {
                examenLaboratorio.IdUsuarioEdicion = Logueado.idUsuario;

                _laboratorioExamenBl.UpdateExamenByLaboratorio(examenLaboratorio);

                return RedirectToAction("AgregarExamenes", new { id = examenLaboratorio.IdLaboratorio });
            }
            catch
            {
                return View("Error");
            }
        }

        [HttpGet]
        public ActionResult BuscarListaExamen(int? page, string search, int idLaboratorio, string Nombrelab)
        {
            var pageNumber = page ?? 1;
            var examenes = new ExamenBl().GetExamenesByNombre(search);
            var pageOfExamenes = examenes.ToPagedList(pageNumber, GetSetting<int>(PageSize1));

            ViewBag.search = search;
            ViewBag.idUsuario = Logueado.idUsuario;
            ViewBag.idLaboratorio = idLaboratorio;
            ViewBag.Nombrelab = Nombrelab;
            return PartialView("_AgregarExamen", pageOfExamenes);
        }

        public ActionResult GrabarExamenesEstablecimiento(int idLaboratorio, string[] examenes, int emision, int entrega, string Nombrelab)
        {
            string Examen = string.Join("|", examenes);
            var bl = new LaboratorioExamenBl();
            List<ExamenLaboratorio> listaExamen = new List<ExamenLaboratorio>();
            listaExamen = bl.InsertExamenByEstablecimiento(idLaboratorio, Examen, emision, entrega, Logueado.idUsuario);
            var laboratorio = new Laboratorio
            {
                IdLaboratorio = idLaboratorio,
                Nombre = Nombrelab
            };
            var model = new LaboratorioExamenViewModels
            {
                Laboratorio = laboratorio,
                Examenes = listaExamen
            };
            return View("LaboratorioExamen", model);
        }

        public ActionResult EliminarExamenes(int idLaboratorio, string examenes, int tipo, string NombreLab)
        {
            var bl = new LaboratorioExamenBl();
            List<ExamenLaboratorio> listaExamen = new List<ExamenLaboratorio>();
            listaExamen = bl.UpdateExamenByEstablecimiento(idLaboratorio, examenes, Logueado.idUsuario, tipo);
            var laboratorio = new Laboratorio
            {
                IdLaboratorio = idLaboratorio,
                Nombre = NombreLab
            };
            var model = new LaboratorioExamenViewModels
            {
                Laboratorio = laboratorio,
                Examenes = listaExamen
            };
            return View("LaboratorioExamen", model);
        }

        public void SubirSelloEstablecimiento(int idLaboratorio, string examenes, string NombreLab, string sello)
        {
            var bl = new LaboratorioExamenBl();
            List<ExamenLaboratorio> listaExamen = new List<ExamenLaboratorio>();
            Guid nombreArchivo = Guid.NewGuid();
            string directorio = System.Configuration.ConfigurationManager.AppSettings["rutaSelloEESS"] + idLaboratorio.ToString() + "\\\\";
            string rutaSello =  directorio + nombreArchivo.ToString() + ".png";
            bl.InsertExamenEstablecimientoSello(examenes, idLaboratorio, rutaSello, nombreArchivo, Logueado.idUsuario);
            SaveFileFolder(Convert.FromBase64String(sello), directorio, rutaSello);
            //var laboratorio = new Laboratorio
            //{
            //    IdLaboratorio = idLaboratorio,
            //    Nombre = NombreLab
            //};
            //var model = new LaboratorioExamenViewModels
            //{
            //    Laboratorio = laboratorio,
            //    Examenes = listaExamen
            //};
            //return View("LaboratorioExamen", model);
        }

        public void SaveFileFolder(byte[] imageBytes, string directorio, string rutaSello)
        {
            if (impersonateValidUser(userName, dominio, password))
            {
                MemoryStream ms = new MemoryStream(imageBytes, 0, imageBytes.Length);
                // Convert byte[] to Image
                ms.Write(imageBytes, 0, imageBytes.Length);
                System.Drawing.Image image = System.Drawing.Image.FromStream(ms, true);
                if (!Directory.Exists(directorio))
                {
                    Directory.CreateDirectory(directorio);
                }
                string filePath = rutaSello;
                image.Save(filePath, System.Drawing.Imaging.ImageFormat.Png);
            }
        }

        public string GetImageEESS(string rutaSello)
        {
            string imageDataURL = "";

            if (impersonateValidUser(userName, dominio, password))
            {
                if (!string.IsNullOrEmpty(rutaSello))
                {
                    byte[] fileBytes = System.IO.File.ReadAllBytes(rutaSello);
                    string imageBase64Data = Convert.ToBase64String(fileBytes);
                    imageDataURL = string.Format("data:image/png;base64,{0}", imageBase64Data);
                }
            }
            return imageDataURL;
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