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
           return Redirect("https://app.powerbi.com/view?r=eyJrIjoiNTc4ZjI1NzYtNWM0Zi00NGNiLWI0NTQtNjgyMTc5YjI4NGQyIiwidCI6ImI0NzYxY2VlLTlkYWQtNDc3MS05ZjQ3LTVmYjc4Y2MxYjRhYSIsImMiOjR9");
        }
    }
}