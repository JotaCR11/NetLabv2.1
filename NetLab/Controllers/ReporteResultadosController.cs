using System;
using System.Web.Mvc;
using BusinessLayer;
using BusinessLayer.Interfaces;
using BusinessLayer.Reportes;
using NetLab.Models.Reportes;
using Rotativa;
using Newtonsoft.Json;
using Rotativa.Options;
using System.IO;
using Model;
using NetLab.Helpers;
using Utilitario;
using System.Configuration;
using System.Linq;
using System.Web;
using QRCoder;
using System.Drawing;
using Size = Rotativa.Options.Size;
using iTextSharp.xmp.impl;
using Core.Dominio.Validacion;
using Core.Modelo;
using System.Collections.Generic;
/*****************************/
//using iTextSharp.text;
//using iTextSharp.text.pdf;
//using System.Diagnostics;
//using System.IO;

namespace NetLab.Controllers
{
    public class ReporteResultadosController : ParentController
    {
        private const string ContentJpg = "image/jpg";

        private readonly IReporteResultadosBl _reporteResultadosBl;
        private readonly ILaboratorioBl _laboratorioBl;
        private IRepositorioValidacion _repoValidacion;

        public ReporteResultadosController(ILaboratorioBl laboratorioBl, IReporteResultadosBl reporteResultadosBl, IRepositorioValidacion repoValidacion)
        {
            _laboratorioBl = laboratorioBl;
            _reporteResultadosBl = reporteResultadosBl;
            _repoValidacion = repoValidacion;
        }

        public ReporteResultadosController() : this(new LaboratorioBl(), new ReporteResultadosBl(), new RepositorioValidacion())
        {
        }
        /// <summary>
        /// Descripción: Controlador para realizar la busqueda de resultados procesdos y listos para imprimir.
        /// Author: Terceros.
        /// Fecha Creacion: 01/01/2017
        /// Fecha Modificación: 02/02/2017.
        /// Modificación: Se agregaron comentarios.
        /// </summary>
        /// <param name="idOrden"></param>
        /// <param name="idLaboratorio"></param>
        /// <param name="idexamen"></param>
        /// <returns></returns>
        public ActionResult ImprimirResultadosBusqueda(Guid idOrden, int idLaboratorio, string idexamen)
        {
            string idhla = ConfigurationManager.AppSettings["idhla"];
            string idexamengeno = ConfigurationManager.AppSettings["idexamengeno"];
            string idGenoIntegresa = ConfigurationManager.AppSettings["idGenoIntegresa"];
            string idTropismo = ConfigurationManager.AppSettings["idTropismo"];
            string idSecuenciacionGenomica = ConfigurationManager.AppSettings["idSecuenciacionGenomica"];
            Guid idExamenGeno = Guid.Parse(idexamengeno);
            string lineacorte = string.Empty;
            try
            {
                var resultados = new[] { idexamen };
                string idOrdenExamen = resultados.First().ToString();

                var laboratorioUsuario = _laboratorioBl.GetLaboratorioById(idLaboratorio, idOrdenExamen);
                lineacorte = string.Format(" - laboratorioUsuario is null: {0} - ", laboratorioUsuario == null);
                if (laboratorioUsuario == null) return View("Error");

                var ordenResultado = _reporteResultadosBl.GetOrdenResultado(idOrden, idLaboratorio, resultados, Logueado.idUsuario);
                lineacorte = string.Format(" - ordenResultado is null: {0} - ", ordenResultado == null);
                if (ordenResultado == null)
                {
                    ordenResultado = new OrdenResultado();
                }

                var muestras = _reporteResultadosBl.GetMuestrasbyIdOrden(idOrden, idLaboratorio, resultados);
                lineacorte = string.Format(" - muestras is null: {0} - ", muestras == null);
                var examenes = _reporteResultadosBl.GetDetalleExamenes(idOrden, idLaboratorio, resultados);
                lineacorte = string.Format(" - examenes is null: {0} - ", examenes == null);
                //var interpretacion = _reporteResultadosBl.GetInterpretacionExamen(resultados);
                var cargoUsuarioEstablecimiento = _reporteResultadosBl.CargoUsuarioEstablecimiento(idLaboratorio, examenes.First().FechaHoraEmision);

                if (laboratorioUsuario.LogoRegional != null)
                {
                    lineacorte = " - antes de GetClientLogoReg - ";
                    GetClientLogoReg(laboratorioUsuario.IdLaboratorio);
                }
                if (laboratorioUsuario.Logo != null)
                {
                    lineacorte = " - antes de GetClientLogo - ";
                    GetClientLogo(laboratorioUsuario.IdLaboratorio);
                }
                if (laboratorioUsuario.Sello != null)
                {
                    lineacorte = " - antes de GetClientSello - ";
                    GetClientSello(laboratorioUsuario.IdLaboratorio);
                }

                //prueba
                //buscar si existe informe en tabla de nueva BD, nroInforme + IdOrdenExamen
                Guid ordenexamenID = Guid.Empty;
                if (!Guid.TryParse(idexamen, out ordenexamenID))
                {
                    //exception
                    return new EmptyResult();
                }

                var codigoVerificacion = _repoValidacion.ObtenerCodigoVerificacionPorInformeOrdenExamen(ordenResultado.NumeroInforme);
                //Si no existe, generar guid y registrar en nueva BD
                if (codigoVerificacion == Guid.Empty)//no existe
                {
                    codigoVerificacion = Guid.NewGuid();
                    //REVISAR
                    //Por ahora solo se esta tomando el primer item de cada lista.
                    var muestra = muestras.First();
                    var examenlist = examenes.Where(x => x.TipodeMuestra == muestra.tipodeMuestra);
                    string fecharesultado = string.Empty;
                    if (examenlist.Any())
                    {
                        fecharesultado = examenlist.First().FechaHoraEmision;
                    }

                    var item = new ReporteResultadosDescargados
                    {
                        CodigoVerificacion = codigoVerificacion,
                        ContadorLectura = 0,
                        Estado = 1,
                        FechaRegistro = DateTime.Now,
                        NroInforme = ordenResultado.NumeroInforme,
                        PacienteDocumento = $"{ordenResultado.TipoDocumento} {ordenResultado.DocIdentidad}",
                        PacienteNombres = ordenResultado.nombrePaciente,
                        FechaObtencion = muestra.FechaHoraColeccion,
                        FechaResultado = fecharesultado
                    };

                    _repoValidacion.RegistrarCodigoVerificacion(item);
                }
                else//Si existe, obtener guid y usar eso
                {

                }

                //var newguid = Guid.NewGuid();
                string url = @"https://localhost:44340/validacion/" + HttpUtility.UrlEncode(Encriptacion.Encriptar(codigoVerificacion.ToString()));
                QRCodeGenerator qrGenerator = new QRCodeGenerator();
                QRCodeData qrCodeData = qrGenerator.CreateQrCode(url, QRCodeGenerator.ECCLevel.Q);
                QRCode qrCode = new QRCode(qrCodeData);
                Bitmap logo = new Bitmap($"{AppDomain.CurrentDomain.BaseDirectory}/img/logoinsbnqr.png");
                //Bitmap qrCodeImage = qrCode.GetGraphic(20);
                Bitmap qrCodeImage = qrCode.GetGraphic(20, Color.Black, Color.Transparent, logo);
                string qrbase64 = string.Empty;
                using (var stream = new MemoryStream())
                {
                    qrCodeImage.Save(stream, System.Drawing.Imaging.ImageFormat.Png);
                    qrbase64 = Convert.ToBase64String(stream.ToArray());
                }

                string footer = Server.MapPath("~/Views/ReporteResultados/PrintFooter.html");
                lineacorte = string.Format(" - footer: {0} - ", footer);
                string customSwitches = string.Format("--print-media-type " +
                                                      "--header-spacing \"0\" " +
                                                      "--footer-html \"{0}\" " +
                                                      "--footer-spacing \"10\" " +
                                                      "--footer-line  " +
                                                      "--footer-font-size \"10\" ", footer);

                var control = examenes.Where(x => x.idExamen.ToString().ToUpper() == idhla || x.idExamen.ToString().ToUpper()==idGenoIntegresa || 
                                             x.idExamen.ToString().ToUpper() == idexamengeno || x.idExamen.ToString().ToUpper() == idTropismo).ToList();
                ordenResultado.control = (control.Count > 0) ? 1 : 0;

                var model = new ReporteResultadoViewModels
                {
                    Orden = ordenResultado,
                    Laboratorio = laboratorioUsuario,
                    Muestras = muestras,
                    Examenes = examenes,
                    CargoUsuarioEstablecimiento = cargoUsuarioEstablecimiento,
                    QRValidacion = qrbase64
                };

                //ViewBag.MensajeObservacion = ConfigurationManager.AppSettings["MensajeObservacionReporteKobos"];

                string vista = "Index";
                if(examenes.Any(x=> x.idExamen.Trim().ToUpper() == idexamengeno || x.idExamen.Trim().ToUpper() == idGenoIntegresa))
                {
                    //ViewBag.conexion = ConfigurationManager.AppSettings["cnn"];
                    vista = "ReporteGenotipificacion";
                }
                else if (examenes.FirstOrDefault().idEnfermedad == "1005684" || examenes.FirstOrDefault().idEnfermedad == "1005685")
                {
                    vista = "ReporteResultadosDiabetes";
                }
                
                ViewBag.idhla = idhla;
                ViewBag.Secuenciacion = examenes.Where(x => x.idExamen.ToString().ToUpper() == idSecuenciacionGenomica).Count(); 
                
                return new ViewAsPdf(vista, model)
                {
                    FileName = "Reporte-" + model.Orden.codigoOrden + ".pdf",
                    PageSize = Size.A4,
                    PageOrientation = Orientation.Portrait,
                    PageMargins = new Margins(10, 10, 30, 10),
                    CustomSwitches = customSwitches
                };

                ///return View("Index", model);
                //return new ViewAsPdf("Index", model);}
            }
            catch (Exception ex)
            {
                lineacorte = string.Format("idorden: {0} - idLaboratorio: {1} - idexamen: {2} - idUsuario: {3} - corte: {4}", idOrden, idLaboratorio, idexamen, Logueado.idUsuario, lineacorte);
                new bsPage().LogError(ex, "LogNetLab", lineacorte, " ImprimirResultadosBusqueda - Post ");
                throw ex;
            }
        }
        [HttpPost]
        public ActionResult Print(Guid idOrden, int idLaboratorio, string[] resultados)
        {
            string idOrdenExamen = resultados.First().ToString();
            var laboratorioUsuario = _laboratorioBl.GetLaboratorioById(idLaboratorio,idOrdenExamen);

            if (laboratorioUsuario == null) return null;

            var ordenResultado = _reporteResultadosBl.GetOrdenResultado(idOrden, idLaboratorio, resultados, Logueado.idUsuario);

            var muestras = _reporteResultadosBl.GetMuestrasbyIdOrden(idOrden, idLaboratorio, resultados);

            var examenes = _reporteResultadosBl.GetDetalleExamenes(idOrden, idLaboratorio, resultados);
            var cargoUsuarioEstablecimiento = _reporteResultadosBl.CargoUsuarioEstablecimiento(idLaboratorio, examenes.First().FechaHoraEmision);
                    
            var model = new ReporteResultadoViewModels
            {
                Orden = ordenResultado,
                Laboratorio = laboratorioUsuario,
                Muestras = muestras,
                Examenes = examenes,
                CargoUsuarioEstablecimiento = cargoUsuarioEstablecimiento
            };

            return Json(JsonConvert.SerializeObject(model));
        }
        /// <summary>
        /// Descripción: Controlador para obtener informacion y mandar a imprimir el reporte.
        /// Author: Terceros.
        /// Fecha Creacion: 01/01/2017
        /// Fecha Modificación: 02/02/2017.
        /// Modificación: Se agregaron comentarios.
        /// Se realizaron las modificaciones para el registro de los datos configurados por componente. Juan Muga
        /// </summary>
        /// <param name="idOrden"></param>
        /// <param name="idLaboratorio"></param>
        /// <param name="resultados"></param>
        /// <returns></returns>
        [HttpPost]
        public ActionResult ImprimirResultado(Guid idOrden, int idLaboratorio, string[] resultados)
        {
            string idhla = ConfigurationManager.AppSettings["idhla"];
            string idexamengeno = ConfigurationManager.AppSettings["idexamengeno"];
            string idGenoIntegresa = ConfigurationManager.AppSettings["idGenoIntegresa"];
            string idTropismo = ConfigurationManager.AppSettings["idTropismo"];
            string idSecuenciacionGenomica = ConfigurationManager.AppSettings["idSecuenciacionGenomica"];
            Guid idExamenGeno = Guid.Parse(idexamengeno);
            try
            {
                string idOrdenExamen = resultados.First().ToString();
                var laboratorioUsuario = _laboratorioBl.GetLaboratorioById(idLaboratorio, idOrdenExamen);

                if (laboratorioUsuario == null) return null;

                var ordenResultado = _reporteResultadosBl.GetOrdenResultado(idOrden, idLaboratorio, resultados, Logueado.idUsuario);

                var muestras = _reporteResultadosBl.GetMuestrasbyIdOrden(idOrden, idLaboratorio, resultados);

                var examenes = _reporteResultadosBl.GetDetalleExamenes(idOrden, idLaboratorio, resultados);

                //var interpretacion = _reporteResultadosBl.GetInterpretacionExamen(resultados);

                var cargoUsuarioEstablecimiento = _reporteResultadosBl.CargoUsuarioEstablecimiento(idLaboratorio, examenes.First().FechaHoraEmision);
                string imageBase64Data = string.Empty;
                string imageDataURL = string.Empty;

                if (!String.IsNullOrEmpty(Convert.ToString(laboratorioUsuario.Logo)))
                {
                    imageBase64Data = Convert.ToBase64String(laboratorioUsuario.Logo);
                    imageDataURL = string.Format("data:image/png;base64,{0}", imageBase64Data);
                    ViewBag.ImageData = imageDataURL;
                }
                if (!String.IsNullOrEmpty(Convert.ToString(laboratorioUsuario.Sello)))
                {
                    imageBase64Data = Convert.ToBase64String(laboratorioUsuario.Sello);
                    imageDataURL = string.Format("data:image/png;base64,{0}", imageBase64Data);
                    ViewBag.ImageSello = imageDataURL;
                }
                if (!String.IsNullOrEmpty(Convert.ToString(ordenResultado.Validador.FirmaDigital)))
                {
                    imageBase64Data = Convert.ToBase64String(ordenResultado.Validador.FirmaDigital);
                    imageDataURL = string.Format("data:image/png;base64,{0}", imageBase64Data);
                    ViewBag.ImageFirma = imageDataURL;
                }
                if (!String.IsNullOrEmpty(Convert.ToString(laboratorioUsuario.LogoRegional)))
                {
                    imageBase64Data = Convert.ToBase64String(laboratorioUsuario.LogoRegional);
                    imageDataURL = string.Format("data:image/png;base64,{0}", imageBase64Data);
                    ViewBag.ImageLogReg = imageDataURL;
                }

                var model = new ReporteResultadoViewModels
                {
                    Orden = ordenResultado,
                    Laboratorio = laboratorioUsuario,
                    Muestras = muestras,
                    Examenes = examenes,
                    CargoUsuarioEstablecimiento = cargoUsuarioEstablecimiento
                };
                var PrintCabeceraEESS = "";
                var PrintCabeceraPaciente = "";
                #region CabeceraEESS            
                if (model.Laboratorio.LogoRegional != null)
                {
                    PrintCabeceraEESS = PrintCabeceraEESS + "logoregional=" + model.Laboratorio.LogoRegional;
                }
                else
                {
                    PrintCabeceraEESS = PrintCabeceraEESS + "logoregional=" + "~/img/logo regional.png";
                }
                if (model.Laboratorio.CodigoInstitucion == 12)
                {
                    PrintCabeceraEESS = PrintCabeceraEESS + "&Institucion=GOBIERNO REGIONAL DE " + model.Laboratorio.UbigeoLaboratorio.Departamento;
                }
                else if (model.Laboratorio.CodigoInstitucion == 20)
                {
                    PrintCabeceraEESS = PrintCabeceraEESS + "&Institucion1=GOBIERNO REGIONAL DE " + model.Laboratorio.UbigeoLaboratorio.Departamento;
                    PrintCabeceraEESS = PrintCabeceraEESS + "&Institucion2=ORGANISMO PÚBLICO EJECUTOR DEL SECTOR SALUD";
                    PrintCabeceraEESS = PrintCabeceraEESS + "&Institucion3=Investigar para proteger la salud";
                    PrintCabeceraEESS = PrintCabeceraEESS + "&Institucion4=CENTRO NACIONAL DE SALUD PUBLICA";
                }
                else
                {
                    PrintCabeceraEESS = PrintCabeceraEESS + "&Institucion5=" + model.Laboratorio.Nombre;
                }
                if (model.Laboratorio.IdDisa != "0 ")
                {
                    PrintCabeceraEESS = PrintCabeceraEESS + "&nombreDisa=" + model.Laboratorio.nombreDisa;
                }
                if (model.Laboratorio.Logo != null)
                {
                    PrintCabeceraEESS = PrintCabeceraEESS + "&LogoInstitucional=" + ViewBag.ImageData;
                }
                else
                {
                    PrintCabeceraEESS = PrintCabeceraEESS + "&LogoInstitucional=~/img/logo.png";
                }
                PrintCabeceraEESS = PrintCabeceraEESS + "&NroInforme=" + model.Orden.NumeroInforme;
                #endregion
                #region CabeceraPaciente
                PrintCabeceraPaciente = PrintCabeceraPaciente + "&nombrePaciente=" + model.Orden.nombrePaciente;
                PrintCabeceraPaciente = PrintCabeceraPaciente + "&DocIdentidad=" + model.Orden.DocIdentidad;
                PrintCabeceraPaciente = PrintCabeceraPaciente + "&Edad=" + model.Orden.Edad;
                PrintCabeceraPaciente = PrintCabeceraPaciente + "&Sexo=" + model.Orden.Sexo;
                PrintCabeceraPaciente = PrintCabeceraPaciente + "&Direccion=" + model.Orden.Direccion;
                PrintCabeceraPaciente = PrintCabeceraPaciente + "&Telefono=" + model.Orden.Telefono;
                PrintCabeceraPaciente = PrintCabeceraPaciente + "&codigoOrden=" + model.Orden.codigoOrden;

                //Session["PrintCabeceraPaciente"] = "Juan Muga";
                #endregion
                //string header = Server.MapPath("~/Views/ReporteResultados/PrintHeader.html");//Path of PrintHeader.html FileUrl.Action("PrintHeader","ReporteResultados",model)
                string header = Server.MapPath("~/Views/ReporteResultados/PrintHeader.html");
                string footer = Server.MapPath("~/Views/ReporteResultados/PrintFooter.html");//Path of PrintFooter.html File"/ReporteResultados/PrintHeader.html?" + PrintCabeceraEESS + PrintCabeceraPaciente
                String absoluteDir = Server.MapPath("~");
                String myRelativePath = "Views/ReporteResultados/PrintHeader.html".Replace("/", "\\");

                string absolutePath = Path.Combine(absoluteDir, myRelativePath);
                //Path.Combine(absoluteDir, myRelativePath);
                //"--load-error-handling \"ignore\" " +
                //string customSwitches = string.Format("--header-html  \"{0}\" " +
                //                                       "--header-spacing \"0\" " +
                //                                       "--footer-html \"{1}\" " +
                //                                       "--footer-spacing \"10\" " +
                //                                       "--footer-font-size \"10\" " +
                //                                       "--custom-header Cookie \"Web_SessionId=PruebaCookies\" " +
                //                                       "--enable-javascript " +
                //                                       "--header-font-size \"10\" " , absolutePath, footer);
                //Url.Action("PrintHeader", "Home", model, this.Request.Url.Scheme)
                //Url.Action("PrintHeaderReport", "ReporteResultados", model)1
                string customSwitches = string.Format("--footer-html \"{0}\" " +
                                                       "--footer-spacing \"10\" " +
                                                       "--footer-line  " +
                                                       "--footer-font-size \"10\" ", footer);

                //string vista = "Index";
                //vista = (resultados[0].ToString() == "3CB38222-93D3-46BC-A8BB-A36ADC5971D1") ? "ReporteGenotipificacion" : vista; 
                var control = examenes.Where(x => x.idExamen.ToString().ToUpper() == idhla || x.idExamen.ToString().ToUpper() == idGenoIntegresa ||
                                              x.idExamen.ToString().ToUpper() == idexamengeno || x.idExamen.ToString().ToUpper() == idTropismo).ToList();
                ordenResultado.control = (control.Count > 0) ? 1 : 0;
                //ViewBag.MensajeObservacion = ConfigurationManager.AppSettings["MensajeObservacionReporteKobos"];
                string vista = "Index";
                if (examenes.Any(x => x.idExamen.Trim().ToUpper() == idexamengeno || x.idExamen.Trim().ToUpper() == idGenoIntegresa))
                {
                    //ViewBag.conexion = ConfigurationManager.AppSettings["cnn"];
                    vista = "ReporteGenotipificacion";
                }
                else if (examenes.FirstOrDefault().idEnfermedad == "1005684" || examenes.FirstOrDefault().idEnfermedad == "1005685")
                {
                    vista = "ReporteResultadosDiabetes";
                }
                ViewBag.Secuenciacion = examenes.Where(x => x.idExamen.ToString().ToUpper() == idSecuenciacionGenomica).Count();
                return new ViewAsPdf(vista, model)
                {
                    FileName = "Reporte-" + model.Orden.codigoOrden + ".pdf",
                    PageSize = Size.A4,
                    PageOrientation = Orientation.Portrait,
                    PageMargins = new Margins(10, 10, 30, 10),
                    CustomSwitches = customSwitches
                };
            }
            catch (Exception ex)
            {
                new bsPage().LogError(ex, "LogNetLab", "", " ImprimirResultado - Post ");
                throw ex;
            }
        }
        [AllowAnonymous]
        public ActionResult PrintHeader(ReporteResultadoViewModels model)
        {
            return View("PrintHeaderReport", model);
        }
        /// <summary>
        /// Descripción: Controlador para obtener informacion del resumen por cada metodo con los resultados.
        /// Author: Terceros.
        /// Fecha Creacion: 01/01/2017
        /// Fecha Modificación: 02/02/2017.
        /// Modificación: Se agregaron comentarios.
        /// </summary>
        /// <param name="idOrden"></param>
        /// <param name="idExamen"></param>
        /// <returns></returns>
        [HttpGet]
        public ActionResult ResumenPorExamen(Guid idOrden, Guid idExamen)
        {
            var laboratorio = _laboratorioBl.GetLaboratorioByUserId(Logueado.idUsuario);

            if (laboratorio == null) return View("Error");

            var ordenResultado = _reporteResultadosBl.GetOrdenResultado(idOrden);
            var muestras = _reporteResultadosBl.GetMuestras(idOrden, idExamen, laboratorio.IdLaboratorio);
            var examenes = _reporteResultadosBl.GetDetalleExamenes(idOrden, idExamen);
            var cargoUsuarioEstablecimiento = _reporteResultadosBl.CargoUsuarioEstablecimiento(laboratorio.IdLaboratorio, examenes.First().FechaHoraEmision);

            var model = new ReporteResultadoViewModels
            {
                Orden = ordenResultado,
                Laboratorio = laboratorio,
                Muestras = muestras,
                Examenes = examenes,
                CargoUsuarioEstablecimiento = cargoUsuarioEstablecimiento
            };

            return View(model);
        }
        /// <summary>
        /// Descripción: Controlador para obtener la firma digital e incluirlo en el reporte.
        /// Author: Terceros.
        /// Fecha Creacion: 01/01/2017
        /// Fecha Modificación: 02/02/2017.
        /// Modificación: Se agregaron comentarios.
        /// </summary>
        /// <param name="firmaDigital"></param>
        /// <returns></returns>
        [HttpGet]
        public ActionResult ShowFirma(byte[] firmaDigital)
        {
            return File(firmaDigital, ContentJpg);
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

        /// Descripción: Controlador para convertir el sello a formato de imagen.
        /// Author: Marcos Mejia.
        /// Fecha Creacion: 19/01/2017
        public virtual FileContentResult GetClientSello(int id)
        {
            var laboratorio = _laboratorioBl.GetLaboratorioById(id);
            byte[] byteArray = laboratorio.Sello;

            string imageBase64Data = Convert.ToBase64String(laboratorio.Sello);
            string imageDataURL = string.Format("data:image/png;base64,{0}", imageBase64Data);
            ViewBag.ImageSello = imageDataURL;

            if (byteArray != null)
                return new FileContentResult(byteArray, "image/jpeg");

            return null;
        }

        /// Descripción: Controlador para convertir el logo Regional a formato de imagen.
        /// Author: Marcos Mejia.
        /// Fecha Creacion: 19/01/2017
        public virtual FileContentResult GetClientLogoReg(int id)
        {
            var laboratorio = _laboratorioBl.GetLaboratorioById(id);
            byte[] byteArray = laboratorio.LogoRegional;

            string imageBase64Data = Convert.ToBase64String(laboratorio.LogoRegional);
            string imageDataURL = string.Format("data:image/png;base64,{0}", imageBase64Data);
            ViewBag.ImageLogReg = imageDataURL;

            if (byteArray != null)
                return new FileContentResult(byteArray, "image/jpeg");

            return null;
        }
        /// <summary>
        /// Autor: Juan Muga
        /// Descripcion: Impresión de resultados para las Pruebas Rápidas
        /// Fecha: 20/11/2017
        /// </summary>
        /// <param name="idOrden"></param>
        /// <param name="idLaboratorio"></param>
        /// <param name="idexamen"></param>
        /// <returns></returns>
        public ActionResult ImprimirResultadosPruebaRapida(Guid idOrden, int idLaboratorio, string[] idexamen)
        {
            try
            {
                string idOrdenExamen = idexamen.First().ToString();
                var laboratorioUsuario = _laboratorioBl.GetLaboratorioById(idLaboratorio, idOrdenExamen);

                if (laboratorioUsuario == null) return View("Error");

                var ordenResultado = _reporteResultadosBl.GetOrdenResultado(idOrden, idLaboratorio, idexamen, Logueado.idUsuario);

                var muestras = _reporteResultadosBl.GetMuestrasbyIdOrden(idOrden, idLaboratorio, idexamen);

                var examenes = _reporteResultadosBl.GetDetalleExamenes(idOrden, idLaboratorio, idexamen);

                //var interpretacion = _reporteResultadosBl.GetInterpretacionExamen(idexamen);
                var cargoUsuarioEstablecimiento = _reporteResultadosBl.CargoUsuarioEstablecimiento(idLaboratorio, examenes.First().FechaHoraEmision);

                string imageBase64Data = string.Empty;
                string imageDataURL = string.Empty;

                if (!String.IsNullOrEmpty(Convert.ToString(laboratorioUsuario.Logo)))
                {
                    imageBase64Data = Convert.ToBase64String(laboratorioUsuario.Logo);
                    imageDataURL = string.Format("data:image/png;base64,{0}", imageBase64Data);
                    ViewBag.ImageData = imageDataURL;
                }
                if (!String.IsNullOrEmpty(Convert.ToString(laboratorioUsuario.Sello)))
                {
                    imageBase64Data = Convert.ToBase64String(laboratorioUsuario.Sello);
                    imageDataURL = string.Format("data:image/png;base64,{0}", imageBase64Data);
                    ViewBag.ImageSello = imageDataURL;
                }
                if (!String.IsNullOrEmpty(Convert.ToString(ordenResultado.Validador.FirmaDigital)))
                {
                    imageBase64Data = Convert.ToBase64String(ordenResultado.Validador.FirmaDigital);
                    imageDataURL = string.Format("data:image/png;base64,{0}", imageBase64Data);
                    ViewBag.ImageFirma = imageDataURL;
                }
                if (!String.IsNullOrEmpty(Convert.ToString(laboratorioUsuario.LogoRegional)))
                {
                    imageBase64Data = Convert.ToBase64String(laboratorioUsuario.LogoRegional);
                    imageDataURL = string.Format("data:image/png;base64,{0}", imageBase64Data);
                    ViewBag.ImageLogReg = imageDataURL;
                }
                var model = new ReporteResultadoViewModels
                {
                    Orden = ordenResultado,
                    Laboratorio = laboratorioUsuario,
                    Muestras = muestras,
                    Examenes = examenes,
                    CargoUsuarioEstablecimiento = cargoUsuarioEstablecimiento
                };
                string footer = Server.MapPath("~/Views/ReporteResultados/PrintFooter.html");
                string customSwitches = string.Format("--footer-html \"{0}\" " +
                                                       "--footer-spacing \"10\" " +
                                                       "--footer-line  " +
                                                       "--footer-font-size \"10\" ", footer);

                //ViewBag.MensajeObservacion = ConfigurationManager.AppSettings["MensajeObservacionReporteKobos"];
                string vista = "Index";
                return new ViewAsPdf(vista, model)
                {
                    FileName = "Reporte-" + model.Orden.codigoOrden + ".pdf",
                    PageSize = Size.A4,
                    PageOrientation = Orientation.Portrait,
                    PageMargins = new Margins(10, 10, 30, 10),
                    CustomSwitches = customSwitches
                };
            }
            catch (Exception ex)
            {
                new bsPage().LogError(ex, "LogNetLab", "", "ImprimirResultadosPruebaRapida");
                throw ex;
            }
        }


        public ActionResult ImprimirResultadosKobos(int id)
        {
            try
            {
                ResultadoKobos kobos = new ResultadoKobos();
                ReporteResultadosBl bl = new ReporteResultadosBl();
                kobos = bl.GetResultadoKobosId(id, Logueado.idUsuario);
                string paciente = kobos.apellidoPaterno + " " + kobos.apellidoMaterno + " " + kobos.Nombres;
                string footer = Server.MapPath("~/Views/ReporteResultados/PrintFooter.html");
                string customSwitches = string.Format("--print-media-type " +
                                                      "--header-spacing \"0\" " +
                                                      "--footer-html \"{0}\" " +
                                                      "--footer-spacing \"10\" " +
                                                      "--footer-line  " +
                                                      "--footer-font-size \"10\" ", footer);

                ViewBag.MensajeObservacion = ConfigurationManager.AppSettings["MensajeObservacionReporteKobos"];
                return new ViewAsPdf("ReporteKobos", kobos)
                {
                    FileName = "ReporteKobos-" + paciente + ".pdf",
                    PageSize = Size.A4,
                    PageOrientation = Orientation.Portrait,
                    PageMargins = new Margins(10, 10, 30, 10),
                    CustomSwitches = customSwitches
                };

            }
            catch (Exception ex)
            {
                new bsPage().LogError(ex, "LogNetLab", "", "ImprimirResultadosKobos");
                throw ex;
            }
        }
        public byte[] ImprimirResultadosKobo(int id)
        {
            try
            {
                ResultadoKobos kobos = new ResultadoKobos();
                ReporteResultadosBl bl = new ReporteResultadosBl();
                kobos = bl.GetResultadoKobosId(id, Logueado.idUsuario);
                string paciente = kobos.apellidoPaterno + " " + kobos.apellidoMaterno + " " + kobos.Nombres;
                string footer = Server.MapPath("~/Views/ReporteResultados/PrintFooter.html");
                string customSwitches = string.Format("--print-media-type " +
                                                      "--header-spacing \"0\" " +
                                                      "--footer-html \"{0}\" " +
                                                      "--footer-spacing \"10\" " +
                                                      "--footer-line  " +
                                                      "--footer-font-size \"10\" ", footer);

                ViewBag.MensajeObservacion = ConfigurationManager.AppSettings["MensajeObservacionReporteKobos"];
                var pdf = new ViewAsPdf("ReporteKobos", kobos)
                {
                    FileName = "ReporteKobos-" + paciente + ".pdf",
                    PageSize = Size.A4,
                    PageOrientation = Orientation.Portrait,
                    PageMargins = new Margins(10, 10, 30, 10),
                    CustomSwitches = customSwitches
                };
                return pdf.BuildPdf(ControllerContext);
            }
            catch (Exception ex)
            {
                new bsPage().LogError(ex, "LogNetLab", "", "ImprimirResultadosKobos");
                throw ex;
            }
        }
        public byte[] DescargaResultados(string idOrdenexamen, string codigoPruebaRapida)
        {
            try
            {
                if (string.IsNullOrEmpty(codigoPruebaRapida))
                {
                    return ImprimirResultadosKobo(int.Parse(codigoPruebaRapida));
                }
                else
                {
                    var resultados = new[] { idOrdenexamen };
                    var ordenResultado = _reporteResultadosBl.GetOrdenResultadoWS(Guid.Parse(idOrdenexamen));
                    var laboratorioUsuario = _laboratorioBl.GetLaboratorioById(ordenResultado.idLaboratorioDestino);
                    var muestras = _reporteResultadosBl.GetMuestrasbyIdOrden(ordenResultado.idOrden, ordenResultado.idLaboratorioDestino, resultados);
                    var examenes = _reporteResultadosBl.GetDetalleExamenes(ordenResultado.idOrden, ordenResultado.idLaboratorioDestino, resultados);
                    var cargoUsuarioEstablecimiento = _reporteResultadosBl.CargoUsuarioEstablecimiento(ordenResultado.idLaboratorioDestino, examenes.First().FechaHoraEmision);
                    if (laboratorioUsuario.LogoRegional != null)
                    {
                        GetClientLogoReg(laboratorioUsuario.IdLaboratorio);
                    }
                    if (laboratorioUsuario.Logo != null)
                    {
                        GetClientLogo(laboratorioUsuario.IdLaboratorio);
                    }
                    if (laboratorioUsuario.Sello != null)
                    {
                        GetClientSello(laboratorioUsuario.IdLaboratorio);
                    }

                    string footer = Server.MapPath("~/Views/ReporteResultados/PrintFooter.html");
                    string customSwitches = string.Format("--print-media-type " +
                                                          "--header-spacing \"0\" " +
                                                          "--footer-html \"{0}\" " +
                                                          "--footer-spacing \"10\" " +
                                                          "--footer-line  " +
                                                          "--footer-font-size \"10\" ", footer);
                    var model = new ReporteResultadoViewModels
                    {
                        Orden = ordenResultado,
                        Laboratorio = laboratorioUsuario,
                        Muestras = muestras,
                        Examenes = examenes,
                        CargoUsuarioEstablecimiento = cargoUsuarioEstablecimiento
                    };

                    var pdf = new ViewAsPdf("Index", model)
                    {
                        FileName = "Reporte-" + model.Orden.codigoOrden + ".pdf",
                        PageSize = Size.A4,
                        PageOrientation = Orientation.Portrait,
                        PageMargins = new Margins(10, 10, 30, 10),
                        CustomSwitches = customSwitches
                    };
                    //byte[] applicationPDFData = pdf.BuildPdf(ControllerContext);
                    //string fullPath = @"\\server\network\path\pdfs\" + pdf.FileName;
                    //using (var fileStream = new FileStream(fullPath, FileMode.Create, FileAccess.Write))
                    //{
                    //    fileStream.Write(pdf, 0, pdfData.Length);
                    //}
                    return pdf.BuildPdf(ControllerContext);
                }

            }
            catch (Exception ex)
            {
                //lineacorte = string.Format("idorden: {0} - idLaboratorio: {1} - idexamen: {2} - idUsuario: {3} - corte: {4}", idOrden, idLaboratorio, idexamen, Logueado.idUsuario, lineacorte);
                //new bsPage().LogError(ex, "LogNetLab", lineacorte, " ImprimirResultadosBusqueda - Post ");
                throw ex;
            }
        }

        /*
        private string ObtenerResultadoString(ExamenResultadoDetalle row)
        {
            string resultado = string.Empty; 
            string GlosaPadre = "";
            var CodigoParent = "";
            var printPadre = 0;
            foreach (var opcion in row.ListJsResultados.OrderBy(a => a.IdAnalitoOpcionParent).ToList())
            {
                if (opcion.Tipo == 2 || opcion.Tipo == 5)
                {
                    if (CodigoParent != opcion.IdAnalitoOpcionParent && (!string.IsNullOrWhiteSpace(opcion.IdAnalitoOpcionParent) && opcion.IdAnalitoOpcionParent.ToString() == opcion.IdAnalitoOpcionParent.ToString().ToUpper()))
                    {
                        GlosaPadre = opcion.GlosaParent;
                        CodigoParent = opcion.IdAnalitoOpcionParent;
                        if (printPadre == 0)
                        {
                            if (!string.IsNullOrEmpty(opcion.GlosaParent))
                            {
                                                                    < div >
                                                                        < u >
                                                                            @Html.DisplayFor(modelItem => opcion.GlosaParent)
                                                                        </ u >

                                                                    </ div >
                                                                }
                            printPadre++;
                        }

                        string IdAnalitoOpcionParent = opcion.IdAnalitoOpcionParent;
                                                            < br />
                                                            foreach (var ValOpcion in row.ListJsResultados.Where(p => p.IdAnalitoOpcionParent == opcion.IdAnalitoOpcionParent).ToList())
                        {
                            foreach (var ValOpcion2 in row.ListJsResultados.Where(p => p.IdAnalitoOpcionParent.ToString() == ValOpcion.IdAnalitoOpcionResultado.ToString()).ToList())
                            {
                                if (ValOpcion2.visible)
                                {
                                                                        < div style = "display:inline-block; width:auto;" >

                                                                             @Html.DisplayFor(modelItem => ValOpcion2.Glosa):

                                                                        </ div >
                                                                    }

                                foreach (var ValOpcion3 in row.ListJsResultados.Where(p => p.IdAnalitoOpcionParent.ToString() == ValOpcion2.IdAnalitoOpcionResultado.ToString()).ToList())
                                {
                                    if (ValOpcion3.visible)
                                    {
                                        if (!String.IsNullOrEmpty(ValOpcion3.Glosa))
                                        {
                                                                                < div style = "display:inline-block; width:auto;" >
 
                                                                                     < p >
                                                                                        : @Html.DisplayFor(modelItem => ValOpcion3.Glosa)
                                                </ p >

                                            </ div >

                                            < br />
                                                                            }
                                    }

                                    foreach (var ValOpcion4 in row.ListJsResultados.Where(p => p.IdAnalitoOpcionParent.ToString() == ValOpcion3.IdAnalitoOpcionResultado.ToString()).ToList())
                                    {
                                        if (!String.IsNullOrEmpty(ValOpcion4.Glosa) && ValOpcion4.visible)
                                        {
                                                                                < div style = "display:inline-block; width:auto;" >
 
                                                                                     < p >
                                                                                         -@Html.DisplayFor(modelItem => ValOpcion4.Glosa)
                                                                                     </ p >
 
                                                                                 </ div >
 
                                                                                 < br />
                                                                            }
                                    }
                                }
                            }

                        }
                    }
                }
                else
                {
                    GlosaPadre = opcion.GlosaParent;

                    if (CodigoParent != opcion.IdAnalitoOpcionParent && (!string.IsNullOrWhiteSpace(opcion.IdAnalitoOpcionParent) && opcion.IdAnalito != Guid.Empty && opcion.IdAnalito != null && opcion.IdAnalitoOpcionParent.ToString().ToUpper() == opcion.IdAnalito.ToString().ToUpper()))
                    //if(GlosaPadre.Length == 0)
                    {

                        CodigoParent = opcion.IdAnalitoOpcionParent;
                        if (printPadre == 0)
                        {
                            if (!string.IsNullOrEmpty(opcion.GlosaParent.ToString().TrimEnd()))
                            {
                                                                    < div >

                                                                        < u >
                                                                            @Html.DisplayFor(modelItem => opcion.GlosaParent)
                                                                        </ u >

                                                                    </ div >
                                                                }
                            printPadre++;
                        }

                        string IdAnalitoOpcionParent = opcion.IdAnalitoOpcionParent;
                        if (!string.IsNullOrEmpty(opcion.GlosaParent.ToString().TrimEnd()))
                        {
                                                                < br />
                                                            }

                        foreach (var ValOpcion in row.ListJsResultados.Where(p => p.IdAnalitoOpcionParent == opcion.IdAnalitoOpcionParent).ToList())
                        {
                            foreach (var ValOpcion2 in row.ListJsResultados.Where(p => p.IdAnalitoOpcionParent.ToString() == ValOpcion.IdAnalitoOpcionResultado.ToString()).ToList())
                            {

                                if (ValOpcion2.GlosaParent == opcion.GlosaParent)
                                {
                                    if (ValOpcion2.visible)
                                    {
                                                                            < div style = "display:inline-block; width:auto;" >
                                                                                 @Html.DisplayFor(modelItem => ValOpcion2.Glosa)
                                                                             </ div >
                                                                        }
                                }
                                else
                                {
                                    if (ValOpcion2.visible)
                                    {
                                                                            < div style = "display:inline-block; width:auto;" >
                                                                                 @Html.DisplayFor(modelItem => ValOpcion2.GlosaParent): @Html.DisplayFor(modelItem => ValOpcion2.Glosa)
                                                                             </ div >
                                                                        }
                                }
                                                                    @*< br /> *@
                                                                    foreach (var ValOpcion3 in row.ListJsResultados.Where(p => p.IdAnalitoOpcionParent.ToString() == ValOpcion2.IdAnalitoOpcionResultado.ToString()).ToList())
                                {
                                    if (!String.IsNullOrEmpty(ValOpcion3.Glosa) && ValOpcion3.visible)
                                    {
                                                                            < div style = "display:inline-block; width:auto;" >
 
                                                                                 < p >
                                                                                    : @Html.DisplayFor(modelItem => ValOpcion3.Glosa)
                                            </ p >

                                        </ div >
                                                                            @*< br /> *@
                                                                        }
                                    if (ValOpcion3.IdAnalitoOpcionResultado == sars)
                                    {
                                        mensajeResultadoSars = "* El CT (cycle threshold) molecular es " + ValOpcion3.Glosa.ToString();
                                        bSars = 1;
                                    }
                                    foreach (var ValOpcion4 in row.ListJsResultados.Where(p => p.IdAnalitoOpcionParent.ToString() == ValOpcion3.IdAnalitoOpcionResultado.ToString()).ToList())
                                    {

                                        if (!String.IsNullOrEmpty(ValOpcion4.Glosa) && ValOpcion4.visible)
                                        {
                                                                                < div style = "display:inline-block; width:auto;" >
 
                                                                                     < p >
                                                                                         -@Html.DisplayFor(modelItem => ValOpcion4.Glosa)
                                                                                     </ p >
 
                                                                                 </ div >

                                                                                @*< br /> *@
                                                                            }


                                        foreach (var ValOpcion5 in row.ListJsResultados.Where(p => p.IdAnalitoOpcionParent.ToString() == ValOpcion4.IdAnalitoOpcionResultado.ToString()).ToList())
                                        {
                                            if (!String.IsNullOrEmpty(ValOpcion5.Glosa) && ValOpcion5.visible)
                                            {
                                                                                    < div style = "display:inline-block; width:auto;" >
 
                                                                                         < p >
                                                                                             -@Html.DisplayFor(modelItem => ValOpcion5.Glosa)
                                                                                         </ p >
 
                                                                                     </ div >
                                                                                }
                                            if (ValOpcion5.IdAnalitoOpcionResultado == panelsars)
                                            {
                                                mensajeResultadoSars = "* El CT (cycle threshold) molecular es " + ValOpcion5.Glosa.ToString();
                                                bSarsPanel = 1;
                                            }
                                        }
                                    }
                                                                        < br />
                                                                    }
                                                                    < br />
                                                                }

                        }
                    }

                }
            }

            return resultado;
        }
        */
    }
}