using System;
using System.Web.Mvc;
using BusinessLayer;
using BusinessLayer.Interfaces;
using Model;
using NetLab.Models;
using PagedList;
using BusinessLayer.Compartido;
using BusinessLayer.Compartido.Enums;
using NetLab.Models.Shared;
using System.Collections.Generic;
using Newtonsoft.Json;
using System.Collections;
using DataLayer;
using BusinessLayer.Inventario;
using Model.InventarioMTV;

namespace NetLab.Controllers
{
    public class InventarioMTVController : ParentController
    {
        private readonly IinventarioBL _IinventarioBL;
        public InventarioMTVController(IinventarioBL inventarioBL)
        {
            _IinventarioBL = inventarioBL;
        }
        public InventarioMTVController() : this(new InventarioBl())
        {
        }
        // GET: InventarioMTV
        public ActionResult Index()
        {
           // var inventarioBl = new InventarioBl();

            var inventarioMTV = _IinventarioBL.getDistribucionMTV();

            if (inventarioMTV == null) return View();

            return View(inventarioMTV);
        }
        [HttpPost]
        public ActionResult Inventarioindex()
        {
            //var inventarioBl = new InventarioBl();

            var inventarioMTV = _IinventarioBL.getDistribucionMTV();

            if (inventarioMTV == null) return View();

            return View(inventarioMTV);
        }
        [HttpGet]
        public ActionResult AsignarMTV(Guid idSolicitudMTV)
        {
            //var inventarioBl = new InventarioBl();

            var solicituMTV = _IinventarioBL.getSolicitudMTV(idSolicitudMTV);

            return PartialView("_AsignarMTV", solicituMTV);
        }
        
        public string RecepcionarSolicitudMTV(string nrolote, string nroAsignaMTV, string idSolicitudMTV)
        {
            var oDistribucionMTV = new DistribucionMTV()
            {
                nroLoteMTV = nrolote,
                cantidadAsignadoMtv = string.IsNullOrWhiteSpace(nroAsignaMTV)? 0: int.Parse(nroAsignaMTV),
                idSolicitudMTV = Guid.Parse(idSolicitudMTV),
                IdUsuarioEdicion = Logueado.idUsuario
            };
            
            return _IinventarioBL.RecepcionarSolicitudMTV(oDistribucionMTV);
        }

        public ActionResult RecepcionMTV()
        {
           //var inventarioBl = new InventarioBl();

            var inventarioMTV = _IinventarioBL.getDistribucionRecepcionMTV(EstablecimientoSeleccionado.IdEstablecimiento);

            if (inventarioMTV == null) return View();

            return View(inventarioMTV);
        }

        public string CrearSolicitudMTV(string codigoSolicitud, string canitdadSolicitudMTV)
        {
            var oSolicitudMTV = new SolicitudMTV()
            {
                codigoSolicitudMTV = codigoSolicitud,
                cantidadSolicitadoMtv = int.Parse(canitdadSolicitudMTV),
                fechaEnvioSolicitudMTV = DateTime.Now,
                idEstablecimiento = EstablecimientoSeleccionado.IdEstablecimiento,
                IdUsuarioRegistro = Logueado.idUsuario
            };
            return _IinventarioBL.RegistrarSolicitudMTV(oSolicitudMTV);
        }

        public string RecepcionarMTV(string idDistribucionMTV)
        {
            return _IinventarioBL.RecepcionarMTV(idDistribucionMTV, Logueado.idUsuario);
        }
    }
}