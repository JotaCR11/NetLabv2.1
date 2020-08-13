using BusinessLayer;
using Enums;
using Model.Entidades;
using Model.ViewModels;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;

namespace NetLab.Controllers
{
    public partial class OrdenController : ParentController
    {
        public ActionResult Test()
        {
            var model = new CrearOrdenVM
            {
                Orden = new Orden
                {
                    IdPaciente = Guid.Parse("7A2F8913-154D-4F0F-9125-E64783FED729"),
                    CodigoOrden = string.Empty
                },
                TipoRegistro = TipoRegistroOrden.ORDEN_RECEPCION
            };

            var coreBl = new CoreBl();
            model.Paciente = coreBl.ObtenerPacientePorId(model.Orden.IdPaciente);

            CargarProyectos();
            CargarSeguroList();
            CargaUbigeoEstablecimiento();
            return View("Crear", model);
        }

        public ActionResult Crear(Guid idPaciente, string codigoOrden, TipoRegistroOrden tipoRegistro)
        {
            Guid ordenId = Guid.Empty;
            var paciente = new Paciente();
            using (var coreBl = new CoreBl())
            {
                ordenId = coreBl.CrearOrdenInicial(idPaciente, Logueado.idUsuario);
            }

            return RedirectToAction("Procesar", new { ordenId = ordenId, idPaciente = idPaciente, tipoRegistro = tipoRegistro });
        }

        public ActionResult Procesar(Guid ordenId, Guid idPaciente, TipoRegistroOrden tipoRegistro)
        {
            //Guid ordenId = Guid.Empty;
            var paciente = new Paciente();
            using (var coreBl = new CoreBl())
            {
                //ordenId = coreBl.CrearOrdenInicial(idPaciente, Logueado.idUsuario);
                paciente = coreBl.ObtenerPacientePorId(idPaciente);
            }

            var orden = new CrearOrdenVM
            {
                Orden = new Orden
                {
                    IdOrden = ordenId,
                    IdPaciente = idPaciente,
                    //CodigoOrden = codigoOrden,
                },
                Paciente = paciente,
                TipoRegistro = tipoRegistro
            };

            CargarProyectos();
            CargarSeguroList();
            CargaUbigeoEstablecimiento();
            return View("Crear", orden);
        }

        [HttpPost]
        public ActionResult CrearOrdenExamen(CrearOrdenExamenVM model)
        {
            using (var bl = new CoreBl())
            {
                model.UsuarioId = Logueado.idUsuario;
                bl.CrearOrdenExamenCore(model);
            }

            //return PartialView();
            //return new EmptyResult();
            return RedirectToAction("ObtenerOrdenExamenList", new { idOrden = model.OrdenId, tipoRegistro = model.TipoRegistro });
        }

        public ActionResult CargarNuevoExamen(Guid ordenId)
        {
            var model = new CrearOrdenExamenVM
            {
                OrdenId = ordenId
            };

            return PartialView("_Crear_AgregarExamen", model);
        }

        public ActionResult ObtenerOrdenExamenList(Guid idOrden, TipoRegistroOrden tipoRegistro)
        {
            var model = new List<CrearOrdenExamenTabla>();
            using (var bl = new CoreBl())
            {
                model = bl.ObtenerOrdenExamenesActivos(idOrden);
            }

            ViewBag.TipoRegistro = tipoRegistro;
            return PartialView("_Crear_OrdenExamenes", model);
        }

        public ActionResult CargarDatosClinicos(Guid idOrden)
        {
            var datos = new List<EnfermedadDatos>();
            using (var bl = new CoreBl())
            {
                //enfermedadIds.Distinct().ToList().ForEach(enfermedadId =>
                //{
                //    datos.AddRange(bl.ObtenerDatosClinicosPorEnfermedad(enfermedadId, idExamen));
                //});
                datos.AddRange(bl.ObtenerDatosClinicosPorEnfermedad(idOrden));
            }

            return PartialView("_Crear_DatosClinicos", datos);
        }

        [HttpPost]
        public ActionResult EliminarOrdenExamen(Guid ordenId, Guid ordenExamenId, TipoRegistroOrden tipoRegistro)
        {
            using (var bl = new CoreBl())
            {
                bl.EliminarOrdenExamen(ordenExamenId);
            }

            return RedirectToAction("ObtenerOrdenExamenList", new { idOrden = ordenId, tipoRegistro = tipoRegistro });
        }

        public ActionResult Guardar(CrearOrdenVM model)
        {
            var datosclinicos = model.OrdenDatosClinicos.Where(x => !string.IsNullOrWhiteSpace(x.Valor)).ToList();
            datosclinicos.ForEach(dc => { dc.IdUsuarioRegistro = Logueado.idUsuario; });

            model.OrdenExamenes.ForEach(oe => { oe.ProyectoId = model.ProyectoId; });
            using (var bl = new CoreBl())
            {
                bl.CrearOrdenDatosClinicos(datosclinicos, model.OrdenExamenes);
                bl.FinalizarCreacionOrden(model);
            }

            return RedirectToAction("SearchRecepcion", "Paciente");
        }
    }
}