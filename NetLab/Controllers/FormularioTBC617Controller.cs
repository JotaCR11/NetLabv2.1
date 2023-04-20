using BusinessLayer;
using NetLab.Helpers;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using Model;

namespace NetLab.Controllers
{
    public class FormularioTBC617Controller : ParentController
    {
        // GET: FormularioTBC617
        public ActionResult Index()
        {
            var usuarioBl = new UsuarioBl();

            //Habilitar luego de la creacion del menu
            //if (!usuarioBl.VerificarUsuarioActivoPorBandeja(Logueado.idUsuario, 2))
            //{
            //    usuarioBl.RegistrarIntentoAccesoLog(Logueado.idUsuario, "ResultadoAnalisis-2-BusquedaMuestraRecepcionar");
            //    return View("~/Views/Shared/AccesoNoAutorizado.cshtml");
            //}

            //if (!((List<Menu>)Session["menuData"]).SelectMany(s => s.hijos).Any(x => x.URL.ToLower() == Request.Url.AbsolutePath.ToLower()))
            //{
            //    usuarioBl.RegistrarIntentoAccesoLog(Logueado.idUsuario, "ValidacionResultados-2-BusquedaMuestraRecepcionar-SessionPermisos-post");
            //    return View("~/Views/Shared/AccesoNoAutorizado.cshtml");
            //}

            ViewBag.fechaDesde = DateTime.Now.ToDefaultDateFormatString();
            ViewBag.fechaHasta = DateTime.Now.ToDefaultDateFormatString();
            
            string nrodocumento = string.IsNullOrWhiteSpace(ViewBag.nroDocumento) ? "" : ViewBag.nroDocumento;



            return View();
        }

        [HttpPost]
        public ActionResult FormularioTBC617()
        {

            return View();
        }

        public ActionResult NuevoRegistro(string codigoMuestra)
        {
            //Lanzar busqueda con el codigod muetra ingresado.
            var dato = new FormularioTBC617Bl().GetordenTuberculosisFor617byCodigoMuestra(codigoMuestra);
            return PartialView("_RegistroFOR617", dato);
        }
    }
}