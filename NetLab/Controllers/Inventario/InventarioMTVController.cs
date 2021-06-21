using System;
using System.Web.Mvc;
using BusinessLayer;
using BusinessLayer.Interfaces;
using NetLab.Models;
using BusinessLayer.Inventario;
using Model.InventarioMTV;
using NetLab.Helpers;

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

        public ActionResult RecepcionMTV(string codigoSolicitudMTV)
        {
           //var inventarioBl = new InventarioBl();

            var inventarioMTV = _IinventarioBL.getDistribucionRecepcionMTV(EstablecimientoSeleccionado.IdEstablecimiento, codigoSolicitudMTV);

            if (inventarioMTV == null) return View();

            return View(inventarioMTV);
        }
        [HttpPost]
        public ActionResult CrearSolicitudMTV(string codigoSolicitud, string canitdadSolicitudMTV)
        {
            byte[] img = null;
            if (Request.Files["imgSolicitud"] != null && Request.Files["imgSolicitud"].ContentLength > 0)
            {
                img = FileHelpers.GetBytes(Request.Files["imgSolicitud"]);
            }
            
            var oSolicitudMTV = new SolicitudMTV()
            {
                codigoSolicitudMTV = codigoSolicitud,
                cantidadSolicitadoMtv = int.Parse(canitdadSolicitudMTV),
                fechaEnvioSolicitudMTV = DateTime.Now,
                idEstablecimiento = EstablecimientoSeleccionado.IdEstablecimiento,
                IdUsuarioRegistro = Logueado.idUsuario,
                imgSolicitud = img
            };
             _IinventarioBL.RegistrarSolicitudMTV(oSolicitudMTV);
            return RedirectToAction("RecepcionMTV");
        }

        public string RecepcionarMTV(string idDistribucionMTV)
        {
            return _IinventarioBL.RecepcionarMTV(idDistribucionMTV, Logueado.idUsuario);
        }

        [HttpGet]
        public ActionResult ConfirmarRecojoMtv(Guid idSolicitudMTV)
        {
            return PartialView("_ConfirmaFechaRecojoMTV", _IinventarioBL.getSolicitudMTV(idSolicitudMTV));
        }
        public string SendFechaEnvioMtv(string fechaRecojoMTV, string idSolicitudMTV)
        {
            var envioRecojo = _IinventarioBL.ActualizarFechaRecojoMtv(fechaRecojoMTV, idSolicitudMTV);
            //Enviar Email
            string Mensaje = "";
            Mensaje = Mensaje + "Confirmación de fecha de Recojo MTV, <br /><br />";
            Mensaje = Mensaje + "Fecha Recojo: " + envioRecojo.fechaRecojoMtv;
            new EnvioCorreo().EnviarCorreo(envioRecojo.email, "Confirmación Recojo MTV", Mensaje, "soportenetlabv2@gmail.com");

            return "";
        }
        public void ConfirmarFechaRecojoMtv(string idSolicitudMTV)
        {
            _IinventarioBL.ConfirmarFechaRecojoMtv(Guid.Parse(idSolicitudMTV));
        }
        
        [HttpGet]
        public ActionResult DespacharMTV(Guid idSolicitudMTV, string codigoSolicitudMTV)
        {
            var datos = new DespachoViewModels
            {
                xSolicitudMTV = new SolicitudMTV
                {
                    idSolicitudMTV = idSolicitudMTV,
                    codigoSolicitudMTV = codigoSolicitudMTV
                }
            };
            return PartialView("_RegistroSalidaMTV", datos);
        }

        [HttpPost]
        public ActionResult RegistarDespacho(string hddidSolicitudMTV, string fechaDespachoMTV)
        {
            DespachoViewModels model = new DespachoViewModels();
           
            if (Request.Files["imgDocumentoIdentidadRecojo"] != null && Request.Files["imgDocumentoIdentidadRecojo"].ContentLength > 0)
            {
                model.InsertarimgDocumentoIdentidadRecojo = FileHelpers.GetBytes(Request.Files["imgDocumentoIdentidadRecojo"]);
            }

            if (Request.Files["imgSolicitudRecojo"] != null && Request.Files["imgSolicitudRecojo"].ContentLength > 0)
            {
                model.InsertarimgSolicitudRecojo = FileHelpers.GetBytes(Request.Files["imgSolicitudRecojo"]);
            }
            model.xSolicitudMTV = new SolicitudMTV
            {
                idSolicitudMTV = Guid.Parse(hddidSolicitudMTV)
            };
            var imgSolicitud = model.InsertarimgSolicitudRecojo;
            var imgNroDoc = model.InsertarimgDocumentoIdentidadRecojo;

            var SolicitudMtv = new SolicitudMTV
            {
                imgDocumentoIdentidadRecojo = imgNroDoc,
                imgSolicitudRecojo = imgSolicitud,
                idSolicitudMTV = Guid.Parse(hddidSolicitudMTV),
                fechaRecojo = fechaDespachoMTV
            };
            _IinventarioBL.DespachoSolicitudMTV(SolicitudMtv);
            return RedirectToAction("Index");
        }
        public ActionResult Seguimiento(string NroSolictud)
        {
            return View("SeguimientoMTV");
        }
    }
}
