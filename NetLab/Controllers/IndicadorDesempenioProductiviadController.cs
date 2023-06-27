using BusinessLayer;
using NetLab.Helpers;
using System;
using System.Globalization;
using System.Web.Mvc;

namespace NetLab.Controllers
{
    public class IndicadorDesempenioProductiviadController : ParentController
    {
        // GET: IndicadorDesempenioProductiviad
        public ActionResult Index()
        {
            return View();
        }
        [HttpPost]
        public ActionResult Index(string fechaDesde, string fechaHasta, string cmbExamen, string cmbLaboratorio)
        {
            var fechaDesdeA = new DateTime();
            var fechaHastaA = new DateTime();
            var fechaDesdeCriteria = fechaDesde ?? DateTime.Now.ToDefaultDateFormatString();
            var fechaHastaCriteria = fechaHasta ?? DateTime.Now.ToDefaultDateFormatString();

            fechaDesdeA = DateTime.ParseExact(fechaDesdeCriteria, "dd/MM/yyyy", CultureInfo.InvariantCulture);

            fechaHastaA = DateTime.ParseExact(fechaHastaCriteria, "dd/MM/yyyy", CultureInfo.InvariantCulture);

            //, string Region, string cmbTipoBusqueda)
            var data = new IndicadorBl().GetReporteDesempenioProdutividadLPA(fechaDesdeA, fechaHastaA, int.Parse(cmbExamen), int.Parse(cmbLaboratorio));

            //Session["resultado"] = data;
            return View(data);
        }
        public ActionResult IndexPanel()
        {
            return View("IndicadorPanel");
        }
        [HttpPost]
        public ActionResult IndexPanel(string fechaDesde, string fechaHasta, string cmbExamen, string cmbLaboratorio)
        {
            var fechaDesdeA = new DateTime();
            var fechaHastaA = new DateTime();
            var fechaDesdeCriteria = fechaDesde ?? DateTime.Now.ToDefaultDateFormatString();
            var fechaHastaCriteria = fechaHasta ?? DateTime.Now.ToDefaultDateFormatString();

            fechaDesdeA = DateTime.ParseExact(fechaDesdeCriteria, "dd/MM/yyyy", CultureInfo.InvariantCulture);

            fechaHastaA = DateTime.ParseExact(fechaHastaCriteria, "dd/MM/yyyy", CultureInfo.InvariantCulture);

            //, string Region, string cmbTipoBusqueda)
            var data = new IndicadorBl().GetReporteDesempenioProdutividadPanel(fechaDesdeA, fechaHastaA,int.Parse(cmbLaboratorio));

            //Session["resultado"] = data;
            return View("IndicadorPanel", data);
        }
    }
}