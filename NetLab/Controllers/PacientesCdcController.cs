using BusinessLayer;
using Model;
using System;
using System.Collections.Generic;
using System.Globalization;
using NetLab.Extensions.Request;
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

        // ---- Misma bandeja, con las fichas que el CDC devuelve para un documento --------

        [HttpGet]
        public ActionResult Consultar(Guid idPaciente, string tipoDocumento, string nroDocumento)
        {
            string mensaje;
            var lista = CargarFichas(idPaciente, tipoDocumento, nroDocumento, out mensaje);
            return MostrarFichas(lista, mensaje);
        }

        // Paciente recién registrado: indica si el CDC tiene fichas, sin salir de la pantalla
        [HttpPost]
        public JsonResult VerificarFichas(Guid idPaciente, string tipoDocumento, string nroDocumento)
        {
            string mensaje;
            var lista = CargarFichas(idPaciente, tipoDocumento, nroDocumento, out mensaje);
            return Json(new { cantidad = lista.Count });
        }

        // Muestra las fichas ya consultadas, sin volver a llamar al API
        [HttpGet]
        public ActionResult Fichas()
        {
            var lista = Session["filasCdc"] as List<PacienteCdcActualizado>;
            return MostrarFichas(lista ?? new List<PacienteCdcActualizado>(),
                lista == null ? "La consulta venció. Vuelva a consultar." : null);
        }

        private ActionResult MostrarFichas(List<PacienteCdcActualizado> lista, string mensaje)
        {
            if (mensaje != null)
                TempData["MensajeCdc"] = mensaje;
            ViewBag.esConsultaCdc = true;
            return View("Index", lista);
        }

        private List<PacienteCdcActualizado> CargarFichas(Guid idPaciente, string tipoDocumento,
            string nroDocumento, out string mensaje)
        {
            Session["fichasCdc"] = null;
            Session["filasCdc"] = null;
            var lista = new List<PacienteCdcActualizado>();

            if (string.IsNullOrWhiteSpace(tipoDocumento) || string.IsNullOrWhiteSpace(nroDocumento))
            {
                mensaje = "El paciente no tiene tipo o número de documento.";
                return lista;
            }

            var fichas = new SendRquest().GetListaFichasCDC(tipoDocumento.Trim().PadLeft(2, '0'),
                nroDocumento.Trim(), Logueado.idUsuario, out mensaje);

            // Las fichas quedan en el servidor: el navegador solo envía la fila elegida
            Session["fichasCdc"] = fichas;
            Session["fichasCdcPaciente"] = idPaciente;
            lista = fichas.Select(f => Convertir(f, idPaciente)).ToList();
            Session["filasCdc"] = lista;

            if (!lista.Any() && mensaje == null)
                mensaje = "El CDC no devolvió fichas para este documento.";
            return lista;
        }

        private PacienteCdcActualizado Convertir(DatoNotiwebNetlab f, Guid idPaciente)
        {
            var diagnostico = (f.cod_diag ?? "").Trim();
            // Solo hay examen y muestra configurados para Arbovirosis (A97)
            var esArbovirosis = diagnostico.StartsWith("A97");
            var establecimiento = BuscarEstablecimiento(f.cod_estab_salud_est);

            return new PacienteCdcActualizado
            {
                IdPaciente = idPaciente.ToString(),
                TipoDocumento = f.cod_tipo_doc_pac,
                NumeroDocumento = f.nro_doc_pac,
                NombreCompleto = string.Join(" ", f.nombres_pac, f.apepat_pac, f.apemat_pac),
                idEnfermedad = esArbovirosis ? "1005683" : null,
                examen = esArbovirosis ? "ARBOVIROSIS" : "Sin configurar (" + diagnostico + ")",
                idEstablecimiento = establecimiento == null ? null : establecimiento.IdEstablecimiento.ToString(),
                establecimiento = establecimiento == null ? f.cod_estab_salud_est : establecimiento.Nombre,
                CodigoEstablecimiento = string.IsNullOrWhiteSpace(f.cod_estab_salud_est)
                    ? establecimiento?.CodigoUnico : f.cod_estab_salud_est,
                hist_clinica_pac = f.hist_clinica_pac,
                gestante_diag = f.gestante_diag,
                gestante = f.gestante_diag,
                fecha_ini_sint = Fecha(f.fecha_ini_sint),
                fecha_ini_def = Fecha(f.fecha_ini_def),
                fecha_hosp = Fecha(f.fecha_hos_pac),
                fecha_not = Fecha(f.fecha_not)
            };
        }

        private Establecimiento BuscarEstablecimiento(string codigo)
        {
            // Si la ficha no trae establecimiento, se usa el seleccionado por el usuario
            if (string.IsNullOrWhiteSpace(codigo))
                return EstablecimientoSeleccionado;
            if (EstablecimientoSeleccionado != null && EstablecimientoSeleccionado.CodigoUnico == codigo)
                return EstablecimientoSeleccionado;
            return new EstablecimientoBl().GetEstablecimientosAllByTextoBusqueda(codigo)
                .FirstOrDefault(e => e.CodigoUnico == codigo);
        }

        private static string Fecha(string valor)
        {
            if (string.IsNullOrWhiteSpace(valor))
                return null;
            DateTime fecha;
            var corta = valor.Length >= 10 ? valor.Substring(0, 10) : valor;
            if (DateTime.TryParseExact(corta, new[] { "MM/dd/yyyy", "yyyy-MM-dd" },
                    CultureInfo.InvariantCulture, DateTimeStyles.None, out fecha))
                return fecha.ToString("yyyy-MM-dd");
            return valor;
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
