using System;
using System.Collections.Generic;
using BusinessLayer;
using System.Web.Mvc;
using Model.Entomologia;
using System.Globalization;

namespace NetLab.Controllers
{
    public class EntomologiaController : ParentController
    {
        public ActionResult Recepcion()
        {
            EntomologiaBl dataBl = new EntomologiaBl();
            var tipoVectorList = new List<SelectListItem>();
            dataBl.DatosGenerales((int)Tipo.TipoVector).tipoVector.ForEach(s =>
            {
                tipoVectorList.Add(new SelectListItem
                {
                    Text = s.descripcion,
                    Value = Convert.ToString(s.idTipoVector)
                });
            });
            ViewBag.Estadio = tipoVectorList;
            return View("Recepcion");
        }
        // GET: OrdenEntomologia
        public ActionResult OrdenEntomologia()
        {
            var dataBl = new EntomologiaBl();
            var tipoColeccionList = new List<SelectListItem>();
            var tipoVectorList = new List<SelectListItem>();
            var EstadoVectorList = new List<SelectListItem>();
            var especieList = new List<SelectListItem>();

            dataBl.DatosGenerales((int)Tipo.TipoVector).tipoVector.ForEach(s =>
            {
                tipoVectorList.Add(new SelectListItem
                {
                    Text = s.descripcion,
                    Value = Convert.ToString(s.idTipoVector)
                });
            });
            dataBl.DatosGenerales((int)Tipo.TipoColeecion).tipoColeccion.ForEach(x =>
            {
                tipoColeccionList.Add(new SelectListItem
                {
                    Text = x.descripcion,
                    Value = Convert.ToString(x.idTipoColeccion)
                });
            });
            dataBl.DatosGenerales((int)Tipo.EstadoVector).estadoVector.ForEach(x =>
            {
                EstadoVectorList.Add(new SelectListItem
                {
                    Text = x.descripcion,
                    Value = Convert.ToString(x.idEstadoVector)
                });
            });
            dataBl.DatosGenerales((int)Tipo.IdentificacionTaxonomica).especie.ForEach(x =>
            {
                especieList.Add(new SelectListItem
                {
                    Text = x.descripcion,
                    Value = Convert.ToString(x.idEspecie)
                });
            });

            ViewBag.TipoColeccion = tipoColeccionList;
            ViewBag.Estadio = tipoVectorList;
            ViewBag.EstadoVector = EstadoVectorList;
            ViewBag.Especie = especieList;
            return View("OrdenEntomologia");
        }
        public ActionResult BusquedaOrdenEntomologia()
        {
            var dataBl = new EntomologiaBl();
            var EstadoList = new List<SelectListItem>();
            dataBl.DatosGenerales((int)Tipo.Estado).estado.ForEach(x =>
            {
                EstadoList.Add(new SelectListItem
                {
                    Text = x.descripcion,
                    Value = Convert.ToString(x.idEstado)
                });
            });
            ViewBag.Estado = EstadoList;
            return BusquedaOrdenEntomologia(1, "", "", "", "", "");
        }
        [HttpPost]
        public ActionResult BusquedaOrdenEntomologia(int? page, string fechaDesde, string fechaHasta, string codigoOrden, string nroOficio, string estadoOrden)
        {
            var fechaDesdeA = new DateTime();
            var fechaHastaA = new DateTime();
            var pageNumber = page ?? 1;

            var fechaDesdeCriteria = fechaDesde ?? string.Empty;
            var fechaHastaCriteria = fechaHasta ?? string.Empty;

            if (!fechaDesdeCriteria.Equals(""))
                fechaDesdeA = DateTime.ParseExact(fechaDesdeCriteria, "dd/MM/yyyy", CultureInfo.InvariantCulture);

            if (!fechaHastaCriteria.Equals(""))
                fechaHastaA = DateTime.ParseExact(fechaHastaCriteria, "dd/MM/yyyy", CultureInfo.InvariantCulture);
            if (!fechaDesdeCriteria.Equals(""))
                fechaDesdeA = DateTime.ParseExact(fechaDesdeCriteria, "dd/MM/yyyy", CultureInfo.InvariantCulture);

            if (!fechaHastaCriteria.Equals(""))
                fechaHastaA = DateTime.ParseExact(fechaHastaCriteria, "dd/MM/yyyy", CultureInfo.InvariantCulture);

            var codigoOrdenF = codigoOrden.Trim();
            var nroOficioA = nroOficio.Trim();
            var idLaboratorio = EstablecimientoSeleccionado?.IdEstablecimiento ?? 0;
            var data = new List<BandejaOrden>();
            try
            {
                data = new EntomologiaBl().ListarOrdenes(codigoOrdenF, nroOficioA, fechaDesdeA, fechaHastaA);
            }

            catch (Exception ex)
            {
                throw ex;
            }
            var dataBl = new EntomologiaBl();
            var EstadoList = new List<SelectListItem>();
            dataBl.DatosGenerales((int)Tipo.Estado).estado.ForEach(x =>
            {
                EstadoList.Add(new SelectListItem
                {
                    Text = x.descripcion,
                    Value = Convert.ToString(x.idEstado)
                });
            });
            ViewBag.Estado = EstadoList;
            return View("BandejaOrden", data);
        }
        public ActionResult RegistrarOrden()
        {
            var dataBl = new EntomologiaBl();
            var MotivoRechazoList = new List<SelectListItem>();
            dataBl.DatosGenerales((int)Tipo.MotivoRechazo).motivoRechazo.ForEach(q =>
            {
                MotivoRechazoList.Add(new SelectListItem
                {
                    Text = q.descripcion,
                    Value = Convert.ToString(q.idMotivoRechazo)
                });
            });
            ViewBag.MotivoRechazo = MotivoRechazoList;
            return PartialView("_RegistroRecepcionOrden", null);
        }

        public ActionResult BusquedaOrdenResultadoEntomologia()
        {
            var dataBl = new EntomologiaBl();
            var EstadoList = new List<SelectListItem>();
            dataBl.DatosGenerales((int)Tipo.Estado).estado.ForEach(x =>
            {
                EstadoList.Add(new SelectListItem
                {
                    Text = x.descripcion,
                    Value = Convert.ToString(x.idEstado)
                });
            });
            ViewBag.Estado = EstadoList;
            return BusquedaOrdenResultadoEntomologia(1, "", "", "", "", "");
        }
        [HttpPost]
        public ActionResult BusquedaOrdenResultadoEntomologia(int? page, string fechaDesde, string fechaHasta, string codigoOrden, string nroOficio, string estadoOrden)
        {
            var fechaDesdeA = new DateTime();
            var fechaHastaA = new DateTime();
            var pageNumber = page ?? 1;

            var fechaDesdeCriteria = fechaDesde ?? string.Empty;
            var fechaHastaCriteria = fechaHasta ?? string.Empty;

            if (!fechaDesdeCriteria.Equals(""))
                fechaDesdeA = DateTime.ParseExact(fechaDesdeCriteria, "dd/MM/yyyy", CultureInfo.InvariantCulture);

            if (!fechaHastaCriteria.Equals(""))
                fechaHastaA = DateTime.ParseExact(fechaHastaCriteria, "dd/MM/yyyy", CultureInfo.InvariantCulture);
            if (!fechaDesdeCriteria.Equals(""))
                fechaDesdeA = DateTime.ParseExact(fechaDesdeCriteria, "dd/MM/yyyy", CultureInfo.InvariantCulture);

            if (!fechaHastaCriteria.Equals(""))
                fechaHastaA = DateTime.ParseExact(fechaHastaCriteria, "dd/MM/yyyy", CultureInfo.InvariantCulture);

            var codigoOrdenF = codigoOrden.Trim();
            var nroOficioA = nroOficio.Trim();
            var idLaboratorio = EstablecimientoSeleccionado?.IdEstablecimiento ?? 0;
            var data = new List<BandejaOrdenResultado>();
            try
            {
                data = new EntomologiaBl().ListarOrdenesResultado(codigoOrdenF, nroOficioA, fechaDesdeA, fechaHastaA);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return View("BandejaProcesamiento", data);
        }

        [HttpPost]
        public ActionResult RegistrarOrdenEntomologia(string id, string hddDatoEESSOrigen)
        {
            var data = new List<BandejaOrden>(); 
            var fechaDesdeA = new DateTime();
            var fechaHastaA = new DateTime();
            var codigoOrdenGenerado = new OrdenBl().GenerarCodigoOrden(int.Parse(hddDatoEESSOrigen));


//            @codigoOrden varchar(10),
//@nroOficio varchar(100),
//@idEstablecimientoOrigen int,
//@idEstablecimientoEnvio int,
//@totalVectores int ,
//@fechaIngresoINS datetime,
//@idUsuarioRegistro datetime
            try
            {
                data = new EntomologiaBl().ListarOrdenes("", "", fechaDesdeA, fechaHastaA);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return View("BandejaOrden", data);
        }
        [HttpGet]
        public ActionResult RegistrarIdentificacion(string codigoOrden)
        {
            var dataBl = new EntomologiaBl();
            var tipoColeccionList = new List<SelectListItem>();
            var tipoVectorList = new List<SelectListItem>();
            var EstadoVectorList = new List<SelectListItem>();
            var especieList = new List<SelectListItem>();

            dataBl.DatosGenerales((int)Tipo.TipoVector).tipoVector.ForEach(s =>
            {
                tipoVectorList.Add(new SelectListItem
                {
                    Text = s.descripcion,
                    Value = Convert.ToString(s.idTipoVector)
                });
            });
            dataBl.DatosGenerales((int)Tipo.TipoColeecion).tipoColeccion.ForEach(x =>
            {
                tipoColeccionList.Add(new SelectListItem
                {
                    Text = x.descripcion,
                    Value = Convert.ToString(x.idTipoColeccion)
                });
            });
            dataBl.DatosGenerales((int)Tipo.EstadoVector).estadoVector.ForEach(x =>
            {
                EstadoVectorList.Add(new SelectListItem
                {
                    Text = x.descripcion,
                    Value = Convert.ToString(x.idEstadoVector)
                });
            });
            dataBl.DatosGenerales((int)Tipo.IdentificacionTaxonomica).especie.ForEach(x =>
            {
                especieList.Add(new SelectListItem
                {
                    Text = x.descripcion,
                    Value = Convert.ToString(x.idEspecie)
                });
            });

            ViewBag.TipoColeccion = tipoColeccionList;
            ViewBag.Estadio = tipoVectorList;
            ViewBag.EstadoVector = EstadoVectorList;
            ViewBag.Especie = especieList;
            return PartialView("_IdentifiicacionTaxonomica",null);
        }
    }
}