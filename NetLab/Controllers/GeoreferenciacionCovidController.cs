using BusinessLayer;
using System;
using System.Globalization;
using System.Linq;
using System.Web.Mvc;
using NetLab.Helpers;
using NetLab.Models;
using Model;
using NetLab.Extensions.ActionResults;

namespace NetLab.Controllers
{
    public class GeoreferenciacionCovidController : ParentController
    {
        // GET: GeoreferenciacionCovid
        public ActionResult GeoreferenciacionCovid19()
        {
            return View();
        }
        public ActionResult DashBoardPBI()
        {
           return Redirect("https://app.powerbi.com/view?r=eyJrIjoiNmFmZGYzNDUtYThmYi00NjY1LThhNjctZDZiNzg2NjQ1OTUxIiwidCI6ImI0NzYxY2VlLTlkYWQtNDc3MS05ZjQ3LTVmYjc4Y2MxYjRhYSIsImMiOjR9&pageName=ReportSection8a96ff7b3ffb6a65de9d");
        }
    }
}