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
using System.Web;
using System.IO;
using System.Configuration;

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
        public InventarioMTVController() : this(new InventarioBl(), new LaboratorioBl())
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

        public string RecepcionarSolicitudMTV(string nroAsignaMTV, string idSolicitudMTV)
        {
            var oDistribucionMTV = new DistribucionMTV()
            {
                nroLoteMTV = "",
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
        public ActionResult CrearSolicitudMTV(HttpPostedFileBase imgSolicitud, string codigoSolicitud, string canitdadSolicitudMTV, string PECOSA)
        {
            var rutaServidor = ConfigurationManager.AppSettings["rutaFichasDev"];
            //Cambiar Ruta con la del servidor
            var serverPath = rutaServidor + "\\ImgSolicitud\\";
            var fileName = Guid.NewGuid();
            var extension = imgSolicitud.FileName;
            if (imgSolicitud.ContentLength > 0)
            { 
                if (!Directory.Exists(serverPath))
                {
                    Directory.CreateDirectory(serverPath);
                }
                var path = Path.Combine(serverPath, fileName.ToString() + System.IO.Path.GetExtension(imgSolicitud.FileName));

                imgSolicitud.SaveAs(path);
                var oSolicitudMTV = new SolicitudMTV()
                {
                    codigoSolicitudMTV = codigoSolicitud,
                    cantidadSolicitadoMtv = int.Parse(canitdadSolicitudMTV),
                    fechaEnvioSolicitudMTV = DateTime.Now,
                    idEstablecimiento = EstablecimientoSeleccionado.IdEstablecimiento,
                    IdUsuarioRegistro = Logueado.idUsuario,
                    imgSolicitud2 = fileName ,
                    Pecosa = PECOSA == "on" ? 1 : 0,
                    rutaImg = path
                };
                _IinventarioBL.RegistrarSolicitudMTV(oSolicitudMTV);
            }
            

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
        public void ConfirmarFechaRecojoMtv(string hddidSolicitudMTV, string institucion, string NombreApellido, string NroDocumentoIdentidad)
        {
            //byte[] img = null;
            //if (Request.Files["imgPersonalRecojo"] != null && Request.Files["imgPersonalRecojo"].ContentLength > 0)
            //{
            //    img = FileHelpers.GetBytes(Request.Files["imgPersonalRecojo"]);
            //}
            var SolicituMtv = new SolicitudMTV
            {
                idSolicitudMTV = Guid.Parse(hddidSolicitudMTV),
                institucionPersonalRecojo = institucion,
                datosPersonalRecojo = NombreApellido,
                nroDocumentoIdentidadPersonalRecojo = NroDocumentoIdentidad
            };


            _IinventarioBL.ConfirmarFechaRecojoMtv(SolicituMtv);
        }

        [HttpGet]
        public ActionResult DespacharMTV(Guid idSolicitudMTV, string codigoSolicitudMTV, string institucionPersonalRecojo, string datospersonal, string nrodocpersonal)
        {
            var datos = new DespachoViewModels
            {
                xSolicitudMTV = new SolicitudMTV
                {
                    idSolicitudMTV = idSolicitudMTV,
                    codigoSolicitudMTV = codigoSolicitudMTV,
                    institucionPersonalRecojo = institucionPersonalRecojo,
                    datosPersonalRecojo = datospersonal,
                    nroDocumentoIdentidadPersonalRecojo = nrodocpersonal
                }
            };
            return PartialView("_RegistroSalidaMTV", datos);
        }

        [HttpPost]
        public ActionResult RegistarDespacho(string hddidSolicitudMTV, string fechaDespachoMTV, string nroOficio, string nroGuiaEnvio, string nroLoteAsignaMTV, string ordenCompra, string nroPecosa, string fechaVencimiento, string NroDocCourier)
        {
            DespachoViewModels model = new DespachoViewModels();

            if (Request.Files["imgDocumentoIdentidadRecojo"] != null && Request.Files["imgDocumentoIdentidadRecojo"].ContentLength > 0)
            {
                model.InsertarimgDocumentoIdentidadRecojo = FileHelpers.GetBytes(Request.Files["imgDocumentoIdentidadRecojo"]);
            }

            //if (Request.Files["imgSolicitudRecojo"] != null && Request.Files["imgSolicitudRecojo"].ContentLength > 0)
            //{
            //    model.InsertarimgSolicitudRecojo = FileHelpers.GetBytes(Request.Files["imgSolicitudRecojo"]);
            //}
            //model.xSolicitudMTV = new SolicitudMTV
            //{
            //    idSolicitudMTV = Guid.Parse(hddidSolicitudMTV)
            //};
            var imgNroDoc = model.InsertarimgDocumentoIdentidadRecojo;

            var DespachoMTV = new DespachoMTV
            {
                imgDocumentoIdentidadRecojo = imgNroDoc,
                idSolicitudMTV = Guid.Parse(hddidSolicitudMTV),
                fechaRecojo = fechaDespachoMTV,
                nroOficio = nroOficio,
                nroGuiaEnvio = nroGuiaEnvio,
                fecVctoLote = fechaVencimiento,
                nroOrdenCompra = ordenCompra,
                nroPecosa = nroPecosa,
                nroLoteMTV = nroLoteAsignaMTV,
                NroDocCourier = NroDocCourier
            };
            _IinventarioBL.DespachoSolicitudMTV(DespachoMTV);
            return ImprimirSalidaFor059Pdf(DespachoMTV.idSolicitudMTV.ToString());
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
        public List<MonitoreoMTV> MonitoreoMTV(string Establecimiento, string fechaDesde, string fechaHasta)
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
        public ActionResult ConfirmarFechaRecojoDatoCourier(string id, string codigoSolicitud)
        {
            var SolicitudMtv = new SolicitudMTV
            {
                idSolicitudMTV = Guid.Parse(id),
                codigoSolicitudMTV = codigoSolicitud
            };
            return PartialView("_ConfirmarFechaRecojoDatoCourier", SolicitudMtv);
        }

        [HttpPost]
        public ActionResult ObservacionMtv(string id, string codigoSolicitud, string cantidadAsignadoMtv)
        {
            var ObservacionMTV = new ObservacionMTV
            {
                idSolicitudMTV = Guid.Parse(id),
                codigoSolicitudMTV = codigoSolicitud,
                cantidadAsignadaMtv = int.Parse(cantidadAsignadoMtv.ToString())
            };
            return PartialView("_ObservacionSolicitudMTV", ObservacionMTV);
        }
        [HttpPost]
        public ActionResult RegistrarObservacionMTV(string hddidSolicitudMTV, string cantidadAfectadoMtv, string glosa)
        {
            byte[] img = null;
            if (Request.Files["imgSustento"] != null && Request.Files["imgSustento"].ContentLength > 0)
            {
                img = FileHelpers.GetBytes(Request.Files["imgSustento"]);
            }
            var ObservacionMTV = new ObservacionMTV
            {
                idSolicitudMTV = Guid.Parse(hddidSolicitudMTV),
                imgSustento = img,
                cantidadAfectadoMtv = int.Parse(cantidadAfectadoMtv.ToString()),
                glosa = glosa,
                IdUsuarioRegistro = Logueado.idUsuario
            };
            try
            {
                _IinventarioBL.RegistrarObservacionMTV(ObservacionMTV);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return View("RecepcionMTV");
        }

        public ActionResult ImprimirSalidaFor059Pdf(string idSolicitudMTV)
        {
            string footer = Server.MapPath("~/Views/ReporteResultados/PrintFooter.html");
            string customSwitches = string.Format("--print-media-type " +
                                                      "--header-spacing \"0\" " +
                                                      "--footer-html \"{0}\" " +
                                                      "--footer-spacing \"10\" " +
                                                      "--footer-line  " +
                                                      "--footer-font-size \"10\" ", footer);
            return new ViewAsPdf("ModeloFOR_CNSP_059", _IinventarioBL.FOR059_DespachoMTV(Guid.Parse(idSolicitudMTV)))
            {
                CustomSwitches = customSwitches,
                PageSize = Rotativa.Options.Size.A4,
                FileName = "FOR-CNSP-059.pdf",
                PageOrientation = Orientation.Portrait,
                PageMargins = new Margins(10, 20, 20, 20)
            };
        }
    }
}
