using BusinessLayer;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;

namespace NetLab.Controllers
{
    public class ReporteMuestrasRecibidasINSCOVIDController : ParentController
    {
        // GET: ReporteMuestrasRecibidasINSCOVID
        public ActionResult Index()
        {
            return View();
        }
        [HttpPost]
        public ActionResult Index(string cmbMes, string cmbAnio)
        {
            //, string Region, string cmbTipoBusqueda)
            //var data = new ReporteBl().ReporteMuestrasCovidINSVd(cmbMes, cmbAnio, 1, "");
            return View(new ReporteBl().ReporteMuestrasCovidINSVd(cmbMes, cmbAnio, "1", ""));
        }
    }
}