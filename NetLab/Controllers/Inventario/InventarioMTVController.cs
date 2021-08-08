using System;
using System.Web.Mvc;
using BusinessLayer;
using BusinessLayer.Interfaces;
using NetLab.Models;
using BusinessLayer.Inventario;
using Model.InventarioMTV;
using NetLab.Helpers;

using Rotativa;
using Newtonsoft.Json;
using Rotativa.Options;
using System.Globalization;
using System.Collections.Generic;

namespace NetLab.Controllers
{
    public class InventarioMTVController : ParentController
    {
        private const string ContentJpg = "image/jpg";

        private readonly IinventarioBL _IinventarioBL;
        private readonly ILaboratorioBl _laboratorioBl;

        public InventarioMTVController(IinventarioBL inventarioBL, ILaboratorioBl laboratorioBl)
        {
            _IinventarioBL = inventarioBL;
            _laboratorioBl = laboratorioBl;
        }
        public InventarioMTVController() : this(new InventarioBl(),new LaboratorioBl())
        {
        }
        // GET: InventarioMTV
        public ActionResult Index()
        {

            var inventarioMTV = _IinventarioBL.getDistribucionMTV();

            if (inventarioMTV == null) return View();

            return View(inventarioMTV);
        }
        [HttpPost]
        public ActionResult Inventarioindex()
        {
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
                cantidadAsignadoMtv = string.IsNullOrWhiteSpace(nroAsignaMTV) ? 0 : int.Parse(nroAsignaMTV),
                idSolicitudMTV = Guid.Parse(idSolicitudMTV),
                IdUsuarioEdicion = Logueado.idUsuario
            };

            return _IinventarioBL.RecepcionarSolicitudMTV(oDistribucionMTV);
        }

        public ActionResult RecepcionMTV(string codigoSolicitudMTV)
        {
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
        [HttpPost]
        public void ConfirmarFechaRecojoMtv(string idSolicitudMTV)
        {
            byte[] img = null;
            if (Request.Files["imgPersonalRecojo"] != null && Request.Files["imgPersonalRecojo"].ContentLength > 0)
            {
                img = FileHelpers.GetBytes(Request.Files["imgPersonalRecojo"]);
            }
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
        
        public string SeguimientoSolicitud(string NroSolicitud)
        {
            return _IinventarioBL.SeguimientoSolicitud(NroSolicitud, EstablecimientoSeleccionado.IdEstablecimiento);
        }
        public virtual FileContentResult GetClientLogo(int id)
        {
            var laboratorio = _laboratorioBl.GetLaboratorioById(id);
            byte[] byteArray = laboratorio.Logo;

            string imageBase64Data = Convert.ToBase64String(laboratorio.Logo);
            string imageDataURL = string.Format("data:image/png;base64,{0}", imageBase64Data);
            ViewBag.ImageData = imageDataURL;

            if (byteArray != null)
                return new FileContentResult(byteArray, "image/jpeg");
            return null;
        }
        public ActionResult ImprimirSolicitudPdf(string canitdadSolicitudMTV)
        {

            var lab = _laboratorioBl.GetLaboratorioById(EstablecimientoSeleccionado.IdEstablecimiento);
            GetClientLogo(lab.IdLaboratorio);
            var reporteSolictudMtv = new SolicitudPDF
            {
                laboratorio = lab,
                UsuarioRegistro = Logueado.nombres + " " + Logueado.apellidoPaterno + " " + Logueado.apellidoMaterno,
                NroMtvSolicitado = canitdadSolicitudMTV
            };

            string footer = Server.MapPath("~/Views/ReporteResultados/PrintFooter.html");
            string customSwitches = string.Format("--print-media-type " +
                                                      "--header-spacing \"0\" " +
                                                      "--footer-html \"{0}\" " +
                                                      "--footer-spacing \"10\" " +
                                                      "--footer-line  " +
                                                      "--footer-font-size \"10\" ", footer);
            return new ViewAsPdf("ModeloSolicitudMTV", reporteSolictudMtv)
            {
                CustomSwitches = customSwitches,
                PageSize = Rotativa.Options.Size.A4,
                FileName = "Solicitud_MTV.pdf",
                PageOrientation = Orientation.Portrait,
                PageMargins = new Margins(10, 20, 20, 20)
            };
        }
        public ActionResult ImprimirCargoSolicitudPdf(string idSolicitudMTV)
        {
            var Solicitud = _IinventarioBL.getSolicitudMTV(Guid.Parse(idSolicitudMTV));
            var lab = _laboratorioBl.GetLaboratorioById(Solicitud.idEstablecimiento);
            GetClientLogo(Solicitud.idEstablecimiento);
            var reporteSolictudMtv = new SolicitudPDF
            {
                laboratorio = lab,
                UsuarioRegistro = Solicitud.Usuario,
                NroMtvSolicitado = Solicitud.cantidadSolicitadoMtv.ToString()
            };

            string footer = Server.MapPath("~/Views/ReporteResultados/PrintFooter.html");
            string customSwitches = string.Format("--print-media-type " +
                                                      "--header-spacing \"0\" " +
                                                      "--footer-html \"{0}\" " +
                                                      "--footer-spacing \"10\" " +
                                                      "--footer-line  " +
                                                      "--footer-font-size \"10\" ", footer);
            return new ViewAsPdf("ModeloSolicitudMTV", reporteSolictudMtv)
            {
                CustomSwitches = customSwitches,
                PageSize = Rotativa.Options.Size.A4,
                FileName = "Solicitud_MTV.pdf",
                PageOrientation = Orientation.Portrait,
                PageMargins = new Margins(10, 20, 20, 20)
            };
        }
        public ActionResult MonitoreoInventarioMTV(string NroSolictud)
        {
            return View("MonitoreoInventarioMTV");
        }
        public JsonResult EstablecimientosMTV(string Prefix)
        {
            return Json(_IinventarioBL.EstablecimientoMTV(Prefix), JsonRequestBehavior.AllowGet);
        }
        public List<MonitoreoMTV> MonitoreoMTV(string Establecimiento,string fechaDesde,string fechaHasta)
        {

            var dateFrom = new DateTime();
            var dateTo = new DateTime();
            if (!string.IsNullOrEmpty(fechaDesde))
               dateFrom = DateTime.ParseExact(fechaDesde, "dd/MM/yyyy", CultureInfo.InvariantCulture);

            if (!string.IsNullOrEmpty(fechaHasta))
                dateTo = DateTime.ParseExact(fechaHasta, "dd/MM/yyyy", CultureInfo.InvariantCulture);

            return _IinventarioBL.MonitoreoInventarioMTV(Establecimiento, dateFrom, dateTo);
        }
        [HttpPost]
        public ActionResult ConfirmarFechaResultado(string id,string codigoSolicitud)
        {
            var SolicitudMtv = new SolicitudMTV
            {
                idSolicitudMTV = Guid.Parse(id),
                codigoSolicitudMTV = codigoSolicitud
            };
            return PartialView("_ConfirmarFEchaRecojoDatoCourier", SolicitudMtv);
        }
    }
}
