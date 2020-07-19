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
            var orden = new CrearOrdenVM
            {
                Orden = new Orden
                {
                    IdPaciente = Guid.Parse("7A2F8913-154D-4F0F-9125-E64783FED729"),
                    CodigoOrden = string.Empty
                },
                TipoRegistro = TipoRegistroOrden.ORDEN_RECEPCION
            };

            CargarProyectos();
            CargarSeguroList();
            CargaUbigeoEstablecimiento();
            return View("Crear", orden);
        }

        public ActionResult Crear(Guid idPaciente, string codigoOrden, TipoRegistroOrden tipoRegistro)
        {
            Guid ordenId = Guid.Empty;
            using (var coreBl = new CoreBl())
            {
                ordenId = coreBl.CrearOrdenInicial(idPaciente);
            }

            var orden = new CrearOrdenVM
            {
                Orden = new Orden
                {
                    IdOrden = ordenId,
                    IdPaciente = idPaciente,
                    CodigoOrden = codigoOrden
                },
                TipoRegistro = tipoRegistro
            };

            CargarProyectos();
            CargarSeguroList();
            CargaUbigeoEstablecimiento();
            return View(orden);
        }

        public ActionResult CrearOrdenExamen(CrearOrdenExamenVM model)
        {

            return PartialView();
        }
    }
}