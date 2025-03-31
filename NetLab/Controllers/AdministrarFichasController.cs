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
        public ActionResult Index(string esFechaRegistro, string fechaDesde, string fechaHasta, string codigoMuestra)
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


            var LstData = new AdministrarFichasBl().GetAdministrarFichas(tipo, idUsuario, fechaDesdeA, fechaHastaA, codigoMuestra);

            return View(LstData);
        }
        #region Impersonate

        public ActionResult VerArchivo(string file)
        {
            //string ruta = Session[file].ToString();

            var f = new FileServer().retornaRutaFicha(file);
            if (f != "Destino inaccesible")
            {
                byte[] fileBytes = System.IO.File.ReadAllBytes(f);
                string fileName = file.Trim() + ".pdf";
                return File(fileBytes, System.Net.Mime.MediaTypeNames.Application.Octet, fileName);
            }
            return View();
        }

        public bool ValidaFicha(string ficha)
        {
            return new FileServer().ExisteFicha(ficha);
        }
        #endregion
    }
}