using BusinessLayer;
using Model;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;


namespace NetLab.Controllers
{
    public class PacientesCdcController : ParentController
    {
        /// <summary>
        /// El establecimiento SIEMPRE sale de la sesión, nunca de un parámetro del navegador,
        /// para que nadie pueda consultar los pacientes de otro establecimiento.
        /// </summary>
        private int? ObtenerIdEstablecimiento()
        {
            // TODO: ajusta el nombre de la propiedad del id en tu modelo Establecimiento.
            return EstablecimientoSeleccionado == null
                ? (int?)null
                : EstablecimientoSeleccionado.IdEstablecimiento;
        }

        // ---- Aviso: solo devuelve la cantidad (lo llama el aviso del layout) ----------

        [HttpGet]
        [OutputCache(NoStore = true, Duration = 0, VaryByParam = "*")]   // sin caché: cada consulta llega al servidor
        public JsonResult Cantidad()
        {
            var id = ObtenerIdEstablecimiento();

            var cantidad = id.HasValue
                ? new PacienteBl().ObtenerActualizados(id.Value).Count
                : 0;

            return Json(
                new { cantidad = cantidad, url = Url.Action("Index", "PacientesCdc") },
                JsonRequestBehavior.AllowGet);
        }

        // ---- Ventana de búsqueda y selección múltiple ---------------------------------

        [HttpGet]
        public ActionResult Index()
        {
            var id = ObtenerIdEstablecimiento();

            var lista = id.HasValue
                ? new PacienteBl().ObtenerActualizados(id.Value)
                : new List<PacienteCdcActualizado>();

            return View(lista);
        }

        // ---- Qué hacer con los registros seleccionados --------------------------------

        [HttpPost, ValidateAntiForgeryToken]
        public ActionResult Procesar(int id)
        {
            var idEstablecimiento = ObtenerIdEstablecimiento();

            if (!idEstablecimiento.HasValue)
            {
                TempData["MensajeCdc"] = "No hay un establecimiento seleccionado.";
                return RedirectToAction("Index");
            }

            // Se vuelve a consultar el SP y solo se acepta un paciente que pertenezca a este
            // establecimiento (evita que alguien envíe un id manipulado).
            //var paciente = new PacienteCdcDal()
            //    .ObtenerActualizados(idEstablecimiento.Value)
            //    .FirstOrDefault(p => p.IdPaciente == id);

            //if (paciente == null)
            //{
            //    TempData["MensajeCdc"] = "El paciente ya no figura en la lista de actualizados.";
            //    return RedirectToAction("Index");
            //}

            // TODO: aquí va lo que debe ocurrir con 'paciente'
            //       (por ejemplo, aplicar la actualización del CDC a este paciente).

            //TempData["MensajeCdc"] = "Paciente procesado: " + paciente.NombreCompleto + ".";
            return RedirectToAction("Index");
        }
    }
}
