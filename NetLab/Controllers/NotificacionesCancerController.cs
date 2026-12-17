using NetLab.Helpers;
using NetLab.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Web;
using System.Web.Mvc;

namespace NetLab.Controllers
{
    public class NotificacionesCancerController : ParentController
    {
        private int MaxDestinatarios = 0;
        [HttpGet]
        public ActionResult Index()
        {
            return View(CrearModelo(new EnvioEmailViewModel()));
        }

        [HttpPost, ValidateAntiForgeryToken]
        public JsonResult Enviar(EnvioEmailViewModel modelo)
        {
            // 1) Destinatarios
            List<string> validos, invalidos;
            EmailService.ParsearDestinatarios(modelo.Destinatarios, out validos, out invalidos);

            if (validos.Count == 0 && invalidos.Count == 0)
                ModelState.AddModelError("Destinatarios", "Ingrese al menos un correo de destino.");

            if (invalidos.Count > 0)
                ModelState.AddModelError("Destinatarios", "Correo(s) no válido(s): " + string.Join(", ", invalidos));

            if (validos.Count > MaxDestinatarios)
                ModelState.AddModelError("Destinatarios", "Máximo " + MaxDestinatarios + " correos por envío.");

            //var noPermitidos = validos.Where(c => !DominioPermitido(c)).ToList();
            //if (noPermitidos.Count > 0)
            //    ModelState.AddModelError("Destinatarios", "Dominio no autorizado: " + string.Join(", ", noPermitidos));

            // 2) La enfermedad se valida contra la base de datos (no se confía en el texto del navegador)
            //EnvioEmailViewModel.Enfermedad enfermedad = null;
            //if (modelo.IdEnfermedad.HasValue)
            //{
            //    enfermedad = new EnfermedadDal().ObtenerEnfermedades()
            //        .FirstOrDefault(e => e.IdEnfermedad == modelo.IdEnfermedad.Value);

            //    if (enfermedad == null)
            //        ModelState.AddModelError("IdEnfermedad", "La enfermedad seleccionada no es válida.");
            //}

            if (!ModelState.IsValid)
            {
                var errores = ModelState.Values
                    .SelectMany(v => v.Errors)
                    .Select(e => e.ErrorMessage)
                    .Where(m => !string.IsNullOrEmpty(m))
                    .ToList();

                return Json(new { ok = false, errores = errores });
            }

            // 3) Envío
            var asunto = "NetLab - Información de muestra";
            var cuerpo = ConstruirCuerpo(modelo, "");

            var resultados = new EmailService().Enviar(validos, asunto, cuerpo);

            // TODO (recomendado): registrar auditoría del envío (Logueado.idUsuario, DNI, enfermedad,
            //                     destinatarios, fecha/hora, resultado de cada envío).

            return Json(new
            {
                ok = resultados.All(r => r.Ok),
                resultados = resultados.Select(r => new { email = r.Email, ok = r.Ok, error = r.Error })
            });
        }

        // ---- Auxiliares -----------------------------------------------------------------

        private EnvioEmailViewModel CrearModelo(EnvioEmailViewModel modelo)
        {
            modelo.Enfermedades = new List<EnvioEmailViewModel.Enfermedad>
            {
                new EnvioEmailViewModel.Enfermedad { IdEnfermedad = 1, Nombre = "Diabetes mellitus" },
                new EnvioEmailViewModel.Enfermedad { IdEnfermedad = 2, Nombre = "Hipertensión arterial" },
                new EnvioEmailViewModel.Enfermedad { IdEnfermedad = 3, Nombre = "Asma bronquial" },
                new EnvioEmailViewModel.Enfermedad { IdEnfermedad = 4, Nombre = "Neumonía" },
                new EnvioEmailViewModel.Enfermedad { IdEnfermedad = 5, Nombre = "Anemia" }
            }.Select(e => new SelectListItem
            {
                Value = e.IdEnfermedad.ToString(),
                Text = e.Nombre
            }).ToList();
            //modelo.Enfermedades = new EnfermedadDal().ObtenerEnfermedades()
            //    .Select(e => new SelectListItem
            //    {
            //        Value = e.IdEnfermedad.ToString(),
            //        Text = e.Nombre
            //    })
            //    .ToList();

            return modelo;
        }

        /// <summary>Todo lo que viene del usuario se codifica en HTML antes de ponerlo en el correo.</summary>
        private string ConstruirCuerpo(EnvioEmailViewModel m, string nombreEnfermedad)
        {
            Func<string, string> h = WebUtility.HtmlEncode;

            var enviadoPor = Logueado != null
                ? (Logueado.nombres + " " + Logueado.apellidoPaterno).Trim()
                : "";

            const string fila =
                "<tr><td style=\"padding:6px 12px;background:#f3f4f6;font-weight:600;\">{0}</td>" +
                "<td style=\"padding:6px 12px;\">{1}</td></tr>";

            return
                "<div style=\"font-family:Segoe UI,Arial,sans-serif;font-size:14px;color:#222;\">" +
                "<h3 style=\"margin:0 0 12px;\">Información de muestra</h3>" +
                "<table style=\"border-collapse:collapse;border:1px solid #e5e7eb;\">" +
                string.Format(fila, "DNI", h(m.Dni)) +
                //string.Format(fila, "Enfermedad", h(nombreEnfermedad)) +
                string.Format(fila, "Fecha de toma de muestra", m.FechaToma.Value.ToString("dd/MM/yyyy")) +
                string.Format(fila, "Fecha de resultado", m.FechaResultado.Value.ToString("dd/MM/yyyy")) +
                "</table>" +
                "<p style=\"color:#6b7280;font-size:12px;margin-top:16px;\">Enviado por " + h(enviadoPor) +
                " desde NetLab el " + DateTime.Now.ToString("dd/MM/yyyy HH:mm") + ".</p>" +
                "</div>";
        }
    }
}
