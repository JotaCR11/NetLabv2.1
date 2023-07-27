using Model;
using Recaptcha.Web.Mvc;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;

namespace ConsultaResultados.Controllers
{
    public class HomeController : Controller
    {
        public ActionResult Index()
        {
            return View();
        }

        [HttpPost]
        public ActionResult Index(LoginRecaptcha model)
        {
            var recaptchaHelper = this.GetRecaptchaVerificationHelper();

            if (String.IsNullOrEmpty(recaptchaHelper.Response))
            {
                ModelState.AddModelError("", "Debe marcar la casilla de verificación.");
                return View(model);
            }

            var recaptchaResult = recaptchaHelper.VerifyRecaptchaResponse();

            if (!recaptchaResult.Success)
            {
                foreach (var err in recaptchaResult.ErrorCodes)
                {
                    ModelState.AddModelError("", err);
                }
            }
            else
            {
                //jalar referencias a los proyectos necesarios, copiar de ReporteResultadoController
                //validar con reniec
                //si hay error retornar mensjae de error como en la linea 25 ModelState.AddModelError...
                //obtener resultados por dni de paciente
                //retornar a una vista con el listado de resultados, debe tener el idOrden, idLaboratorio y idExamen para llamar al siguiente metodo
                return View();
            }

            return View(model);
        }

        public ActionResult ImprimirReporte(Guid idOrden, int idLaboratorio, string idexamen)
        {
            //jalar referencias a los proyectos necesarios, copiar de ReporteResultadoController
            //copiar este metodo de ReporteResultadoController y verificar referencias a proyectos: public ActionResult ImprimirResultadosBusqueda(Guid idOrden, int idLaboratorio, string idexamen)
            return View();
        }

        public ActionResult About()
        {
            ViewBag.Message = "Your application description page.";

            return View();
        }

        public ActionResult Contact()
        {
            ViewBag.Message = "Your contact page.";

            return View();
        }
    }
}