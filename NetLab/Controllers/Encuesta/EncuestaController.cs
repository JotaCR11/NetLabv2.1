using BusinessLayer.Encuesta;
using Model;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;

namespace NetLab.Controllers.Encuesta
{
    public class EncuestaController : ParentController
    {
        // GET: Encuesta
        public ActionResult Index()
        {
            var encuestaBl = new EncuestaBl();
            var listaCategeriaPregunta = new List<EvaluacionCategoriaPregunta>();
            listaCategeriaPregunta = encuestaBl.GetListaCategoriaPregunta();
            ViewBag.usuario = (Logueado.nombres + " " + Logueado.apellidoPaterno + " " + Logueado.apellidoMaterno);
            return View(listaCategeriaPregunta);
        }

        public JsonResult GetListaLaboratorioReferencial(string Prefix)
        {
            var encuestaBl = new EncuestaBl();
            var establecimientoList = encuestaBl.GetListaLaboratorioReferencial();
            var laboratorioEnumerable = establecimientoList.Where(x => x.Nombre.ToLower().Contains(Prefix.Trim().ToLower()) || x.CodigoUnico.ToLower().Contains(Prefix.Trim().ToLower()));
            return Json(laboratorioEnumerable, JsonRequestBehavior.AllowGet);
        }

        public ActionResult GrabarEvaluacionEncuesta(List<EvaluacionCategoriaPregunta> EvaluacionCategoriaPregunta)
        {
            return View();
        }


    }
}