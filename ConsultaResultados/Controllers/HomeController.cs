using BusinessLayer;
using BusinessLayer.Interfaces;
using Model;
using Recaptcha.Web.Mvc;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using System.IO;
using Core.Dominio.Validacion;
using Core.Modelo;
using System.Text;
using NetLab.Helpers;
using QRCoder;
using NetLab.Models.Reportes;
using Rotativa;
using Rotativa.Options;
using System.Drawing;
using Size = Rotativa.Options.Size;
using BusinessLayer.Reportes;

namespace ConsultaResultados.Controllers
{
    public class HomeController : Controller
    {
        private readonly IReporteResultadosBl _reporteResultadosBl;
        private readonly ILaboratorioBl _laboratorioBl;
        private IRepositorioValidacion _repoValidacion;
        public HomeController(ILaboratorioBl laboratorioBl, IReporteResultadosBl reporteResultadosBl, IRepositorioValidacion repoValidacion)
        {
            _laboratorioBl = laboratorioBl;
            _reporteResultadosBl = reporteResultadosBl;
            _repoValidacion = repoValidacion;
        }
        public HomeController() : this(new LaboratorioBl(), new ReporteResultadosBl(), new RepositorioValidacion())
        {
        }

        public ActionResult Index()
        {
            return View();
        }

        [HttpPost]
        public ActionResult Index(LoginRecaptcha model)
        {
            var recaptchaHelper = this.GetRecaptchaVerificationHelper();

            if (String.IsNullOrEmpty(recaptchaHelper.Response))
            {
                ModelState.AddModelError("", "Debe marcar la casilla de verificación.");
                return View(model);
            }
            if (string.IsNullOrWhiteSpace(model.NroDocumento))
            {
                ModelState.AddModelError("NroDocumento", "Ingresar un documento de identidad válido.");
                return View(model);
            }
            var recaptchaResult = recaptchaHelper.VerifyRecaptchaResponse();

            if (!recaptchaResult.Success)
            {
                foreach (var err in recaptchaResult.ErrorCodes)
                {
                    ModelState.AddModelError("", err);
                }
            }
            else
            {
                //jalar referencias a los proyectos necesarios, copiar de ReporteResultadoController
                //validar con reniec
                var pacienteBl = new PacienteBl();
                var paciente = new Model.Paciente();
                paciente.NroDocumento = model.NroDocumento;
                paciente.IdUsuarioRegistro = 0;
                paciente = pacienteBl.getReniec(paciente);
                if (paciente != null)
                {
                    if(paciente.FechaEmision != model.FechaEmision)
                    {
                        ModelState.AddModelError("FechaEmision", "Fecha de emisión incorrecta.");
                        return View(model);
                    }
                    if (paciente.FechaNacimiento != model.FechaNacimiento)
                    {
                        ModelState.AddModelError("FechaNacimiento", "Fecha de nacimiento incorrecta.");
                        return View(model);
                    }
                    var resultadoBl = new ResultadosBl();
                    var resultados = resultadoBl.ObtenerResultadosPorDNI(model.NroDocumento);
                    if (!resultados.Any())
                    {
                        ModelState.AddModelError("", "Ud. no cuenta con registros activos.");
                        return View(model);
                    }

                    return View("Resultados", resultados);
                }
                else
                {                    
                    ModelState.AddModelError("", "Volver a revisar los valores ingresados. Gracias.");
                    return View(model);
                }
            }

            return View(model);
        }

        public ActionResult ImprimirReporte(Guid idOrden, int idLaboratorio, string idexamen)
        {
        //    IReporteResultadosBl reporteResultadosBl = new ReporteResultadosBl();
        //private readonly ILaboratorioBl _laboratorioBl;
        //private IRepositorioValidacion _repoValidacion
            //jalar referencias a los proyectos necesarios, copiar de ReporteResultadoController
            //copiar este metodo de ReporteResultadoController y verificar referencias a proyectos: public ActionResult ImprimirResultadosBusqueda(Guid idOrden, int idLaboratorio, string idexamen)

            string idhla = ConfigurationManager.AppSettings["idhla"];
            string idexamengeno = ConfigurationManager.AppSettings["idexamengeno"];
            string idGenoIntegresa = ConfigurationManager.AppSettings["idGenoIntegresa"];
            string idTropismo = ConfigurationManager.AppSettings["idTropismo"];
            string idSecuenciacionGenomica = ConfigurationManager.AppSettings["idSecuenciacionGenomica"];
            string idEnfNoTransmisibles = ConfigurationManager.AppSettings["idEnfNoTransmisibles"];
            Guid idExamenGeno = Guid.Parse(idexamengeno);
            try
            {
                var resultados = new[] { idexamen };
                string idOrdenExamen = resultados.First().ToString();

                var laboratorioUsuario = _laboratorioBl.GetLaboratorioById(idLaboratorio, idOrdenExamen);
                if (laboratorioUsuario == null) return View("Error");

                var ordenResultado = _reporteResultadosBl.GetOrdenResultado(idOrden, idLaboratorio, resultados, 0);
                if (ordenResultado == null)
                {
                    ordenResultado = new OrdenResultado();
                }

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

                if (!String.IsNullOrEmpty(Convert.ToString(laboratorioUsuario.LogoRegional)))
                {
                    imageBase64Data = Convert.ToBase64String(laboratorioUsuario.LogoRegional);
                    imageDataURL = string.Format("data:image/png;base64,{0}", imageBase64Data);
                    ViewBag.ImageLogReg = imageDataURL;
                }

                string qrbase64 = string.Empty;
                var fechaEmisionExamen = examenes.FirstOrDefault().FechaEmision;
                if (fechaEmisionExamen > new DateTime(2022, 05, 03))
                {
                    var muestra = muestras.First();
                    qrbase64 = GenerarCodigoValidacionQR(idexamen, ordenResultado, muestra, examenes);
                }

                string footer = Server.MapPath("~/Views/Home/PrintFooter.html");
                string customSwitches = string.Format("--print-media-type " +
                                                      "--header-spacing \"0\" " +
                                                      "--footer-html \"{0}\" " +
                                                      "--footer-spacing \"10\" " +
                                                      "--footer-line  " +
                                                      "--footer-font-size \"10\" ", footer);

                var control = examenes.Where(x => x.idExamen.ToString().ToUpper() == idhla || x.idExamen.ToString().ToUpper() == idGenoIntegresa ||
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

                string vista = "ReportePDF";
                if (examenes.Any(x => x.idExamen.Trim().ToUpper() == idexamengeno || x.idExamen.Trim().ToUpper() == idGenoIntegresa))
                {
                    //ViewBag.conexion = ConfigurationManager.AppSettings["cnn"];
                    vista = "ReporteGenotipificacion";
                }
                else if (examenes.FirstOrDefault().idEnfermedad == idEnfNoTransmisibles)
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
                throw ex;
            }
        }

        private string GenerarCodigoValidacionQR(string idexamen, OrdenResultado ordenResultado, MuestraResultado muestra, List<ExamenResultadoDetalle> examenlist)
        {
            //agregar en web.config
            //<add key="generarvalidacionqr" value="false" />
            bool generarcodigovalidacionqr = string.IsNullOrWhiteSpace(ConfigurationManager.AppSettings["generarvalidacionqr"]) ? false : bool.Parse(ConfigurationManager.AppSettings["generarvalidacionqr"]);

            if (!generarcodigovalidacionqr)
            {
                return string.Empty;
            }

            //prueba
            //buscar si existe informe en tabla de nueva BD, nroInforme + IdOrdenExamen
            Guid ordenexamenID = Guid.Empty;
            if (!Guid.TryParse(idexamen, out ordenexamenID))
            {
                //exception
                return string.Empty;
            }

            var codigoVerificacion = _repoValidacion.ObtenerCodigoVerificacionPorInformeOrdenExamen(ordenResultado.NumeroInforme);
            //Si no existe, generar guid y registrar en nueva BD
            if (codigoVerificacion == Guid.Empty)//no existe
            {
                codigoVerificacion = Guid.NewGuid();
                //REVISAR
                //Por ahora solo se esta tomando el primer item de cada lista.
                //var muestra = muestras.First();
                //var examenlist = examenes.Where(x => x.TipodeMuestra == muestra.tipodeMuestra);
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
                    FechaResultado = fecharesultado,
                    Resultado = ObtenerResultadoString(examenlist.FirstOrDefault())//(examenes.FirstOrDefault())
                };

                _repoValidacion.RegistrarCodigoVerificacion(item);
            }
            else//Si existe, obtener guid y usar eso
            {

            }

            //var newguid = Guid.NewGuid();
            string baseurl = ConfigurationManager.AppSettings["securereportbaseurl"].ToString();
            string url = baseurl + HttpUtility.UrlEncode(Encriptacion.Encriptar(codigoVerificacion.ToString()));
            QRCodeGenerator qrGenerator = new QRCodeGenerator();
            QRCodeData qrCodeData = qrGenerator.CreateQrCode(url, QRCodeGenerator.ECCLevel.Q);
            QRCode qrCode = new QRCode(qrCodeData);
            Bitmap logoinicial = new Bitmap($"{AppDomain.CurrentDomain.BaseDirectory}/img/logoinsbnqr.png");
            //Bitmap logo = new Bitmap(logoinicial, logoinicial.Width*40, logoinicial.Height*40);
            //Bitmap qrCodeImage = qrCode.GetGraphic(20);
            Bitmap qrCodeImage = qrCode.GetGraphic(20, Color.Black, Color.Transparent, logoinicial, iconSizePercent: 35);
            string qrbase64 = string.Empty;
            using (var stream = new MemoryStream())
            {
                qrCodeImage.Save(stream, System.Drawing.Imaging.ImageFormat.Png);
                qrbase64 = Convert.ToBase64String(stream.ToArray());
            }

            return qrbase64;
        }

        private string ObtenerResultadoString(ExamenResultadoDetalle row)
        {
            StringBuilder resultado = new StringBuilder();
            string GlosaPadre = "";
            var CodigoParent = "";
            var printPadre = 0;
            int sars = 0;
            int panelsars = 0;
            if (ConfigurationManager.AppSettings["useConnectionProd"] == "true")
            {
                sars = 2672;
                panelsars = 2690;
            }
            if (ConfigurationManager.AppSettings["useConnectionQA"] == "true")
            {
                sars = 2663;
                panelsars = 2937;
            }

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
                                resultado.AppendFormat("{0}{1}", opcion.GlosaParent, Environment.NewLine);
                            }

                            printPadre++;
                        }

                        string IdAnalitoOpcionParent = opcion.IdAnalitoOpcionParent;
                        foreach (var ValOpcion in row.ListJsResultados.Where(p => p.IdAnalitoOpcionParent == opcion.IdAnalitoOpcionParent).ToList())
                        {
                            foreach (var ValOpcion2 in row.ListJsResultados.Where(p => p.IdAnalitoOpcionParent.ToString() == ValOpcion.IdAnalitoOpcionResultado.ToString()).ToList())
                            {
                                if (ValOpcion2.visible)
                                {
                                    resultado.AppendFormat("{0}: ", ValOpcion2.Glosa);
                                }

                                foreach (var ValOpcion3 in row.ListJsResultados.Where(p => p.IdAnalitoOpcionParent.ToString() == ValOpcion2.IdAnalitoOpcionResultado.ToString()).ToList())
                                {
                                    if (ValOpcion3.visible)
                                    {
                                        if (!String.IsNullOrEmpty(ValOpcion3.Glosa))
                                        {
                                            resultado.AppendFormat(": {0}{1}", ValOpcion3.Glosa, Environment.NewLine);
                                        }
                                    }

                                    foreach (var ValOpcion4 in row.ListJsResultados.Where(p => p.IdAnalitoOpcionParent.ToString() == ValOpcion3.IdAnalitoOpcionResultado.ToString()).ToList())
                                    {
                                        if (!String.IsNullOrEmpty(ValOpcion4.Glosa) && ValOpcion4.visible)
                                        {
                                            resultado.AppendFormat("-{0}{1}", ValOpcion4.Glosa, Environment.NewLine);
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
                                resultado.Append(opcion.GlosaParent);
                            }

                            printPadre++;
                        }

                        string IdAnalitoOpcionParent = opcion.IdAnalitoOpcionParent;
                        if (!string.IsNullOrEmpty(opcion.GlosaParent.ToString().TrimEnd()))
                        {
                            resultado.AppendLine();
                        }

                        foreach (var ValOpcion in row.ListJsResultados.Where(p => p.IdAnalitoOpcionParent == opcion.IdAnalitoOpcionParent).ToList())
                        {
                            foreach (var ValOpcion2 in row.ListJsResultados.Where(p => p.IdAnalitoOpcionParent.ToString() == ValOpcion.IdAnalitoOpcionResultado.ToString()).ToList())
                            {

                                if (ValOpcion2.GlosaParent == opcion.GlosaParent)
                                {
                                    if (ValOpcion2.visible)
                                    {
                                        resultado.Append(ValOpcion2.Glosa);
                                    }
                                }
                                else
                                {
                                    if (ValOpcion2.visible)
                                    {
                                        resultado.AppendFormat(" {0}: {1}", ValOpcion2.GlosaParent, ValOpcion2.Glosa);
                                    }
                                }

                                foreach (var ValOpcion3 in row.ListJsResultados.Where(p => p.IdAnalitoOpcionParent.ToString() == ValOpcion2.IdAnalitoOpcionResultado.ToString()).ToList())
                                {
                                    if (!String.IsNullOrEmpty(ValOpcion3.Glosa) && ValOpcion3.visible)
                                    {
                                        resultado.AppendFormat(" : {0}", ValOpcion3.Glosa);
                                    }

                                    if (ValOpcion3.IdAnalitoOpcionResultado == sars)
                                    {
                                        //mensajeResultadoSars = "* El CT (cycle threshold) molecular es " + ValOpcion3.Glosa.ToString();
                                        //bSars = 1;
                                    }

                                    foreach (var ValOpcion4 in row.ListJsResultados.Where(p => p.IdAnalitoOpcionParent.ToString() == ValOpcion3.IdAnalitoOpcionResultado.ToString()).ToList())
                                    {
                                        if (!String.IsNullOrEmpty(ValOpcion4.Glosa) && ValOpcion4.visible)
                                        {
                                            resultado.AppendFormat(" - {0}", ValOpcion4.Glosa);
                                        }

                                        foreach (var ValOpcion5 in row.ListJsResultados.Where(p => p.IdAnalitoOpcionParent.ToString() == ValOpcion4.IdAnalitoOpcionResultado.ToString()).ToList())
                                        {
                                            if (!String.IsNullOrEmpty(ValOpcion5.Glosa) && ValOpcion5.visible)
                                            {
                                                resultado.AppendFormat(" - {0}", ValOpcion5.Glosa);
                                            }

                                            if (ValOpcion5.IdAnalitoOpcionResultado == panelsars)
                                            {
                                                //mensajeResultadoSars = "* El CT (cycle threshold) molecular es " + ValOpcion5.Glosa.ToString();
                                                //bSarsPanel = 1;
                                            }
                                        }
                                    }
                                    resultado.AppendLine();
                                }
                            }
                        }
                    }
                }
            }

            return resultado.ToString();
        }

        public ActionResult About()
        {
            ViewBag.Message = "Your application description page.";

            return View();
        }

        public ActionResult Contact()
        {
            ViewBag.Message = "Your contact page.";

            return View();
        }
    }
}