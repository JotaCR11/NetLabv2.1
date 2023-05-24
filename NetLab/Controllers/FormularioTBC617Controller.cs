using BusinessLayer;
using NetLab.Helpers;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using Model;
using System.Globalization;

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

            return View(GetOrdenTuberculosisFor617s(DateTime.Now, DateTime.Now, "", "", ""));
        }

        [HttpPost]
        public ActionResult Index(string fechaDesde, string fechaHasta, string codigoMuestra, string codigoOrden, string nroOficio)
        {
            var fechaDesdeA = new DateTime();
            var fechaHastaA = new DateTime();

            var fechaDesdeCriteria = fechaDesde ?? string.Empty;
            var fechaHastaCriteria = fechaHasta ?? string.Empty;

            if (!fechaDesdeCriteria.Equals(""))
                fechaDesdeA = DateTime.Parse(fechaDesdeCriteria, CultureInfo.CreateSpecificCulture("es-PE"));
            if (!fechaHastaCriteria.Equals(""))
                fechaHastaA = DateTime.Parse(fechaHastaCriteria, CultureInfo.CreateSpecificCulture("es-PE"));

            ViewBag.codigoMuestra = codigoMuestra;
            ViewBag.codigoOrden = codigoOrden;
            ViewBag.nroOficio = nroOficio;

            return View(GetOrdenTuberculosisFor617s(fechaDesdeA, fechaHastaA, codigoMuestra, codigoOrden, nroOficio));
        }

        public List<ordenTuberculosisFor617> GetOrdenTuberculosisFor617s(DateTime fechaDesde, DateTime fechaHasta,string codigoMuestra,string codigoOrden, string nroOficio)
        {
            return new FormularioTBC617Bl().GetordenTuberculosisFor617(codigoOrden, codigoMuestra, nroOficio); 
        }
        public ActionResult NuevoRegistro(string codigoMuestra)
        {
            //Lanzar busqueda con el codigod muetra ingresado.
            var listDato = new DatoAdicional();
            var data = new FormularioTBC617Bl().GetordenTuberculosisFor617byCodigoMuestra(codigoMuestra);
            var criteriorechazo = listDato.ListaCriterioRechazo().ToList();
            criteriorechazo.ForEach(c => c.Selected = c.Value == data.criterioRechazo);
            ViewBag.perfilResisitencia = listDato.ListaResistencia().ToList();
            ViewBag.LstcriterioRechazo = listDato.ListaCriterioRechazo().ToList();
            ViewBag.LstresultadoEvaluacion = listDato.ListaResultadoEvaluacion().ToList();
            return PartialView("_RegistroFOR617", data);
        }
        [HttpPost]
        public ActionResult RegistroTbc617(ordenTuberculosisFor617 xordenTuberculosisFor617)
        {
            var fechaDesdeA = new DateTime();
            var fechaHastaA = new DateTime();

            var fechaDesdeCriteria = string.Empty;
            var fechaHastaCriteria = string.Empty;
            var listDato = new DatoAdicional();
            if (!fechaDesdeCriteria.Equals(""))
                fechaDesdeA = DateTime.Parse(fechaDesdeCriteria, CultureInfo.CreateSpecificCulture("es-PE"));
            if (!fechaHastaCriteria.Equals(""))
                fechaHastaA = DateTime.Parse(fechaHastaCriteria, CultureInfo.CreateSpecificCulture("es-PE"));

            xordenTuberculosisFor617.IdUsuarioRegistro = Logueado.idUsuario;
            xordenTuberculosisFor617.responsableEvaluacion = Logueado.nombres + " " + Logueado.apellidoPaterno + " " + Logueado.apellidoMaterno;
            //ViewBag.perfilResisitencia = listDato.ListaResistencia().ToList();
            //ViewBag.criterioRechazo = listDato.ListaCriterioRechazo().ToList();
            //ViewBag.resultadoEvaluacion = listDato.ListaResultadoEvaluacion().ToList();
            new FormularioTBC617Bl().RegistrarFOR617(xordenTuberculosisFor617);

            return View("Index",GetOrdenTuberculosisFor617s(fechaDesdeA, fechaHastaA, "", xordenTuberculosisFor617.codigoMuestra, ""));
        }
        public ActionResult VerHistorialMuestra(string codigoMuestra)
        {
            return PartialView("_HistorialMuestra",new FormularioTBC617Bl().GetordenTuberculosisFor617Historial(codigoMuestra));
        }
    }
}