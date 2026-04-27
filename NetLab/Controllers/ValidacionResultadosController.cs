using BusinessLayer;
using BusinessLayer.Compartido;
using BusinessLayer.Interfaces;
using ClosedXML.Excel;
using DataLayer;
using Model;
using Model.Entidades;
using Model.Entomologia;
using Model.Enums;
///Agregado Sotero Bustamante 21/10/2017
///Nuevas Funciones para Ingreso de Nuevo Resultado
using Model.ViewData;
using NetLab.Extensions.ActionResults;
using NetLab.Extensions.Request;
using NetLab.Helpers;
using NetLab.Models;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Configuration;
using System.Data;
using System.Diagnostics;
using System.Globalization;
using System.Linq;
using System.Net.Http;
using System.Web.Mvc;
using Utilitario;
using static Model.ResultadoWebService;
//using Model.Entidades;
//using Model.Entidades;

namespace NetLab.Controllers
{
    public class ValidacionResultadosController : ParentController
    {
        protected int ItemsPorPag = 20;

        public ActionResult Index()
        {
            var usuarioBl = new UsuarioBl();
            if (!usuarioBl.VerificarUsuarioActivoPorBandeja(Logueado.idUsuario, 4))
            {
                usuarioBl.RegistrarIntentoAccesoLog(Logueado.idUsuario, "ValidacionResultados-4-Index");
                return View("~/Views/Shared/AccesoNoAutorizado.cshtml");
            }

            if (!((List<Menu>)Session["menuData"]).SelectMany(s => s.hijos).Any(x => x.URL.ToLower().Contains("validacionresultados/index")))
            {
                usuarioBl.RegistrarIntentoAccesoLog(Logueado.idUsuario, "ValidacionResultados-1-Index-SessionPermisos");
                return View("~/Views/Shared/AccesoNoAutorizado.cshtml");
            }

            var FechaDesde = DateTime.Parse(DateTime.Now.ToDefaultDateFormatString()).AddDays(-1).ToShortDateString().ToString();
            var FechaHasta = DateTime.Parse(DateTime.Now.ToDefaultDateFormatString()).ToShortDateString().ToString();

            var lista = EnumHelpers.ObtenerListaDeEnum<MotivoLiberacion>();//(MotivoLiberacion.Codificacion);
            ViewBag.MotivosLiberacion = lista;
            //return Index(1, "1", FechaDesde, FechaHasta, "", "", "", "0", "10", "","", "");
            ViewBag.IsSearch = false;
            ViewBag.enfermedades = string.Empty;
            ViewBag.examen = string.Empty;
            ViewBag.TotalRegistros = 0;
            ViewBag.MostrarMensaje = false;

            ViewBag.ExamenFiltro = string.Empty;
            ViewBag.idExamenFiltro = string.Empty;
            Session["validaciones"] = new List<ValidaResult>();
            return View(new List<ValidaResult>());
        }
       
        /// <summary>
        /// Descripción: Controlador para la busqueda de resultados ingresados para la confirmacion del mismo.
        /// Author: Terceros.
        /// Fecha Creacion: 01/01/2017
        /// Fecha Modificación: 02/02/2017.
        /// Modificación: Se agregaron comentarios.
        /// </summary>
        /// <param name="page"></param>
        /// <param name="esFechaRegistro"></param>
        /// <param name="fechaDesde"></param>
        /// <param name="fechaHasta"></param>
        /// <param name="nroDocumento"></param>
        /// <param name="nroOficio"></param>
        /// <param name="codigoOrden"></param>
        /// <param name="tipoOrden"></param>
        /// <param name="estadoResultado"></param>
        /// <returns></returns>
        [HttpPost]
        public ActionResult Index(int? page, string esFechaRegistro, string fechaDesde, string fechaHasta, string nroDocumento, string nroOficio, string codigoOrden, string tipoOrden, string estadoResultado, string idEnfermedadFiltro, string hdnExamen, string ExamenFiltro)
        {
            var usuarioBl = new UsuarioBl();
            if (!((List<Menu>)Session["menuData"]).SelectMany(s => s.hijos).Any(x => x.URL.ToLower().Contains("validacionresultados/index")))
            {
                usuarioBl.RegistrarIntentoAccesoLog(Logueado.idUsuario, "ValidacionResultados-1-Index-SessionPermisos-post");
                return View("~/Views/Shared/AccesoNoAutorizado.cshtml");
            }

            try
            {
                Session["validaciones"] = null;
                ViewBag.IsSearch = true;

                var fechaDesdeA = new DateTime();
                var fechaHastaA = new DateTime();
                var fechaRegistro = 0;
                ViewBag.enfermedades = idEnfermedadFiltro;
                ViewBag.examen = ExamenFiltro;
                var fechaDesdeCriteria = fechaDesde ?? DateTime.Now.ToDefaultDateFormatString();
                var fechaHastaCriteria = fechaHasta ?? DateTime.Now.ToDefaultDateFormatString();
                if (!fechaDesdeCriteria.Equals(""))
                    fechaDesdeA = DateTime.ParseExact(fechaDesdeCriteria, "dd/MM/yyyy", CultureInfo.InvariantCulture);
                if (!fechaHastaCriteria.Equals(""))
                    fechaHastaA = DateTime.ParseExact(fechaHastaCriteria, "dd/MM/yyyy", CultureInfo.InvariantCulture);

                var fechaRegistroTmp = esFechaRegistro ?? string.Empty;
                if (!fechaRegistroTmp.Equals(""))
                    fechaRegistro = int.Parse(fechaRegistroTmp);
                else if (fechaDesdeCriteria.Equals("") || fechaHastaCriteria.Equals(""))
                    fechaRegistro = 0;
                else if (!fechaDesdeCriteria.Equals("") && !fechaHastaCriteria.Equals(""))
                {
                    if (fechaDesdeA == fechaHastaA)
                    {
                        fechaHastaA.AddDays(1);
                    }
                }

                var codigoOrdenF = codigoOrden ?? string.Empty;
                var nroOficioA = nroOficio ?? string.Empty;
                var nroDocumentoA = nroDocumento ?? string.Empty;

                var sEnfermedad = String.IsNullOrEmpty(idEnfermedadFiltro) || idEnfermedadFiltro == "" ? "0" : idEnfermedadFiltro;
                var sExamen = String.IsNullOrEmpty(hdnExamen) || hdnExamen == "" ? Guid.Empty : Guid.Parse(hdnExamen);

                ViewBag.ExamenFiltro = ExamenFiltro;
                ViewBag.idExamenFiltro = hdnExamen;
                var lista = EnumHelpers.ObtenerListaDeEnum<MotivoLiberacion>();//(MotivoLiberacion.Codificacion);
                ViewBag.MotivosLiberacion = lista;
                var validaResultBl = new ValidaResultBl();
                var validaciones = validaResultBl.GetValidaciones(Logueado.idUsuario, fechaRegistro, codigoOrdenF,
                    fechaDesdeA, fechaHastaA, nroOficioA, nroDocumentoA, EstablecimientoSeleccionado.IdEstablecimiento, int.Parse(estadoResultado), int.Parse(sEnfermedad), sExamen);

                Session["validaciones"] = validaciones;

                if (validaciones == null)
                {
                    validaciones = new List<ValidaResult>();
                }
                ViewBag.TotalRegistros = validaciones == null ? 0 : validaciones.Count;
                int maximaCantidadFilas = string.IsNullOrWhiteSpace(ConfigurationManager.AppSettings["BandejasMaxRows"]) ? validaciones.Count : int.Parse(ConfigurationManager.AppSettings["BandejasMaxRows"]);

                ViewBag.MostrarMensaje = validaciones.Count > maximaCantidadFilas;

                return View(validaciones.Take(maximaCantidadFilas).ToList());
                //return View(validaciones);
            }
            catch (Exception ex)
            {
                string test = ex.Message;
                //var usuariobl = new UsuarioBl();
                //usuariobl.RegistrarIntentoAccesoLog(Logueado.idUsuario, "ValidacionResultados-4-Index-post");
                
            }
            return View();
        }

        /// <summary>
        /// Descripción: Controlador para identificar si el registro ya tiene resultado verificado o esta listo para la impresion.
        /// Author: Terceros.
        /// Fecha Creacion: 01/01/2017
        /// Fecha Modificación: 02/02/2017.
        /// Modificación: Se agregaron comentarios.
        /// </summary>
        /// <param name="id"></param>
        /// <param name="tipoValidacion"></param>
        /// <returns></returns>
        [HttpPost]
        public ActionResult ValidarResultados(Guid id,string idOrdenExamen, string tipoValidacion)
        {
            ViewBag.IsSearch = true;

            var resultadotBl = new ResultadosBl();
            var idEstablecimiento = EstablecimientoSeleccionado.IdEstablecimiento;

            var orden = resultadotBl.GetOrdenById(id, idOrdenExamen,idEstablecimiento, Logueado.idUsuario);

            //orden.IdLaboratorioDestino = idEstablecimiento;

            if (tipoValidacion == "0")//TipoValidacionResultado.PorValidar)
            {
                orden.resultadosList = orden.resultadosList.Where(r => r.conforme == 0).ToList();

                return PartialView("ValidarResultadosPendientes", orden);
            }

            orden.resultadosList = orden.resultadosList.Where(r => r.conforme == 1).ToList();

            return PartialView("ValidarResultados", orden);
        }
        [HttpPost]
        public ActionResult ValidacionResultados(int? page, Guid id)
        {
            return null;

        }
        /// <summary>
        /// Descripción: Controlador para la mostrar el detalle de cada resultado
        /// Author: Terceros.
        /// Fecha Creacion: 01/01/2017
        /// Fecha Modificación: 02/02/2017.
        /// Modificación: Se agregaron comentarios.
        /// </summary>
        /// <param name="idOrdenExamen"></param>
        /// <returns></returns>
        [HttpPost]
        public ActionResult ListarDetalle(string[] idOrdenExamen)
        {
            ViewBag.IsSearch = true;
            ViewBag.EESSSeleccionado = EstablecimientoSeleccionado.IdEstablecimiento;
            var detalleanalitoBl = new DetalleAnalitoBl();
            var detalle = detalleanalitoBl.GetAnalitoByOrdenExamen(idOrdenExamen);

            return PartialView("DetalleAnalito", detalle);
        }
        /// <summary>
        /// Descripción: Controlador para la realizar la validacion del resultado y actualizar la tabla en bd.
        /// Author: Terceros.
        /// Fecha Creacion: 01/01/2017
        /// Fecha Modificación: 02/02/2017.
        /// Modificación: Se agregaron comentarios.
        /// </summary>
        /// <param name="idOrdenExamen"></param>
        /// <param name="comentario"></param>
        /// <param name="esConforme"></param>
        /// <returns></returns>
        public ActionResult Update(Guid idOrdenExamen, string comentario, int esConforme, string idOrden, string fechavalidacionstring, string OcultaResultado)
        {
            string corte = string.Empty;
            var resultadoBl = new ResultadosBl();
            //var fechavalidacion = DateTime.Now;
            //if (!string.IsNullOrWhiteSpace(fechavalidacionstring))
            //{
            //    var dtArray = fechavalidacionstring.Split(new[] { '/' }, StringSplitOptions.RemoveEmptyEntries).Select(s => int.Parse(s)).ToArray();
            //    fechavalidacion = new DateTime(dtArray[2], dtArray[1], dtArray[0]);
            //}

            resultadoBl.UpdateDatosResultados(idOrdenExamen, comentario, esConforme, Logueado.idUsuario, OcultaResultado);//, fechavalidacion);
            corte = "despues de resultadoBl.UpdateDatosResultados";
            string infoData = string.Format("idOrdenExamen: {0} - comentario: {1} - esConforme: {2} - idOrden: {3} - idUsuario: {4} - ", idOrdenExamen, comentario, esConforme, idOrden, Logueado.idUsuario);
            new bsPage().LogInfoValidacionResultados("ValidacionResultados.Update", "despues de resultadoBl.UpdateDatosResultados", infoData);
            if (esConforme == 1)
            {
                try
                {
                    var datos = resultadoBl.GetDatosCorreo(idOrdenExamen.ToString());
                    corte = "despues de GetDatosCorreo";
                    //if (datos.CorreoSolicitante != "")
                    //{
                    //    EnviarCorreo(datos);
                    //    corte = "despues de enviarCorreo()";
                    //}

                    //if (datos.Envio == 1 && datos.CelularPaciente != "")
                    //{
                    //    var sendSms = new EnvioCorreo();
                    //    string message = datos.Resultado;
                    //    string send = sendSms.NewSendAlertaPaciente(datos.CelularPaciente,message);
                    //    corte = "despues de SendAlertaPaciente - resultado: " + send;
                    //}
                    var cnn = ConfigurationManager.AppSettings["cnn"];
                    var apiDPVIH = ConfigurationManager.AppSettings["apiDPVIH"];
                    if (cnn == "DefaultConnectionProd")
                    {
                        //Enviar SIGTB
                        EnvioDatosSIGTB(idOrdenExamen);
                        //Envío para DPVIH
                        if (apiDPVIH == "1")
                        {
                            EnvioDatosDPVIH(idOrdenExamen);
                        }
                    }
                    //Interoperabilidad INS-CDC
                    var apiDengueCDC = ConfigurationManager.AppSettings["apiDengueCDC"];
                    if (apiDengueCDC == "1")
                    {
                        ResultadoDatoNotiwebNetlab(idOrdenExamen);
                    }

                    corte = "antes de ObtenerResultadosPorOrden";
                    //new NetLab.Extensions.Request.SendRquest().EnviarResultados(idOrden.ToString());
                    //var data = resultadoBl.ObtenerResultadoCovidPorOrden(Guid.Parse(idOrden));
                    
                }
                catch (Exception ex)
                {
                    new bsPage().LogErrorValidacionResultados(ex, "LogNetLab", "ValidacionResultados.Update.SIGTB", corte);
                }
                //
            }

            return View();
        }
        //public string SendAlertaPaciente(Mensaje m)
        //{
        //        string resul = string.Empty;            
        //        using (var client = new HttpClient())
        //        {
        //            //client.BaseAddress = new Uri("https://netlabv2pru.ins.gob.pe/WSnetlabv2prusms/api/send/result");
        //            //HTTP POST
        //            var postTask = client.PostAsJsonAsync<Mensaje>("https://netlabv2pru.ins.gob.pe/WSnetlabv2prusms/api/send/result", m);
        //            postTask.Wait();

        //            var result = postTask.Result;
        //            if (result.IsSuccessStatusCode)
        //            {
        //                resul="ok";
        //            }
        //        }
        //        //ModelState.AddModelError(string.Empty, "Server Error. Please contact administrator.");
        //    return resul;
        //}
        //public static async Task<string> SendSMS(string phone, string msg)
        //{
        //    string user = "INS-SMS";
        //    string pass = "f6k934y9r";

        //    var values = new Dictionary<string, string>
        //        {
        //        { "username", user },
        //        { "password", pass },
        //        { "phone", phone },
        //        { "message", msg },
        //        };

        //    var content = new FormUrlEncodedContent(values);
        //    var client = new HttpClient();

        //    var response = await client.PostAsync("https://loginsmsbulk.com:9912/rest/ws/json-sms", content);

        //    var responseString = await response.Content.ReadAsStringAsync();

        //    return responseString;

        //}

        /// Descripción: Metodo encargado del envío de correo informativo al solicitante de la Orden.
        /// Author: Marcos Mejia.
        /// Fecha Creacion: 30/04/2018
        //void EnviarCorreo(Guid idOrdenExamen)
        //{
        //    var resultadoBl = new ResultadosBl();
        //    var mail = resultadoBl.GetDatosCorreo(idOrdenExamen);
        //    if (mail != null)
        //    {
        //        var correo = new EnvioCorreo();
        //        string correoSol = mail.Solicitante.correo;
        //        if (correoSol != "")
        //        {
        //            string asunto = "Resultado informado de Paciente";
        //            string contenido = "Estimado(a) Dr(a): " + mail.Solicitante.Nombres + "\n" + "El resultado del paciente con Código de Orden N° " + mail.Orden.codigoOrden + " ya se encuentra ingresado en el Sistema Netlab v2.0";
        //            correo.EnviarCorreo(correoSol, asunto, contenido);
        //        }
        //    }
        //}
        void EnviarCorreo(EnvioAlerta datos)
        {
            var correo = new EnvioCorreo();
            string asunto = "Resultado informado de Paciente";
            string contenido = "Estimado(a) Dr(a): " + datos.Solicitante + "\n" + "El resultado del paciente con Código de Orden N° " + datos.CodigoOrden + " ya se encuentra ingresado en el Sistema Netlab v2.0";
            correo.EnviarCorreo(datos.CorreoSolicitante, asunto, contenido);
        }

        /// Descripción: Registro log de sms enviados.
        /// Author: Marcos Mejia.
        /// Fecha Creacion: 11/06/2018
        public void EnvioSMS(String phone, String message, int tipo)
        {
            var resultadoBL = new ResultadosBl();
            resultadoBL.RegistroEnvioSms(phone, message, tipo);
        }

        /// <summary>
        /// Descripción: Action que identifica una orden lista para el ingreso de resultados.
        /// Author: Sotero Bustamante.
        /// Fecha Creacion: 21/10/2017
        /// Fecha Modificación: 21/10/2017.
        /// Modificación: Se creo funcion para agregar Resultados bandeja de Verificador.
        /// </summary>
        /// <param name="id"></param>
        /// <returns></returns>
        public ActionResult SeleccionarAPVerificador(Guid id)
        {
            IngresoResultadosBl ordenBl = new IngresoResultadosBl();
            OrdenIngresarResultadoVd orden = ordenBl.GetAreaProcesamientoOrdenUsuario(id, Logueado.idUsuario, EstablecimientoSeleccionado.IdEstablecimiento);

            return PartialView("SeleccionarAPVerificador", orden);
        }
        /// <summary>
        /// Descripción: Action que identifica una orden lista para el ingreso de resultados.
        /// Author: Sotero Bustamante.
        /// Fecha Creacion: 21/10/2017
        /// Fecha Modificación: 21/10/2017.
        /// Modificación: Se creo funcion para agregar Resultados bandeja de Verificador.
        /// </summary>
        /// <param name="id"></param>
        /// <param name="idArea"></param>
        /// <returns></returns>
        public ActionResult IngresarResultadosVerificador(Guid id, Guid idOrdenExamen, int idArea)
        {
            var ordenBl = new IngresoResultadosBl();
            var orden = ordenBl.DatosOrden(id);
            var idEstablecimiento = EstablecimientoSeleccionado.IdEstablecimiento;
            var examenes = ordenBl.ExamenesResultadosAnalito(id, idOrdenExamen, idArea, Logueado.idUsuario, orden.EdadAnios, orden.Genero, idEstablecimiento);
            var fechaColeccion = DateTime.MinValue;
            Session["idGenero"] = orden.Genero.ToString();

            foreach (var item in examenes)
            {
                if (fechaColeccion < item.Muestra.fechaColeccion)
                {
                    fechaColeccion = item.Muestra.fechaColeccion;
                }
            }

            ViewBag.examenes = examenes;

            return PartialView("IngresarResultadosVerificador", orden);
        }

        /// <summary>
        /// Descripción: Action que identifica una orden lista para el ingreso de resultados.
        /// Author: Sotero Bustamante.
        /// Fecha Creacion: 21/10/2017
        /// Fecha Modificación: 21/10/2017.
        /// Modificación: Se creo funcion para agregar Resultados bandeja de Verificador.
        /// </summary>
        /// <param name="idOrden"></param>
        /// <param name="resultados"></param>
        /// <param name="idOrdenResultadoAnalito"></param>
        /// <param name="idAnalito"></param>
        /// <param name="resultado"></param>
        /// <param name="observacion"></param>
        /// <param name="metodo"></param>
        /// <param name="ordenExamen"></param>
        /// <param name="estatusOrdenExamen"></param>
        /// <returns></returns>
        [HttpPost]
        public ActionResult RegistroResultadosVerificador(Guid idOrden, Guid[] resultados, Guid[] idOrdenResultadoAnalito, Guid[] idAnalito,
            string[] resultado, string[] observacion, int[] metodo, Guid[] ordenExamen, int[] estatusOrdenExamen)
        {
            //List<Models.AnalitoValues> deserializedObject = JsonConvert.DeserializeObject<List<Models.AnalitoValues>>(Request.Form["jsonvalues"]);
            List<Model.AnalitoValues> deserializedObject = JsonConvert.DeserializeObject<List<Model.AnalitoValues>>(Request.Form["jsonvalues"]);
            List<ObservacionesValues> deserializedObservaciones = JsonConvert.DeserializeObject<List<ObservacionesValues>>(Request.Form["observacionesjsonvalues"]);
            List<MetodoPlataformaValues> deserializedMetodos = JsonConvert.DeserializeObject<List<MetodoPlataformaValues>>(Request.Form["metodosjsonvalues"]);
            List<ValorReferenciaValues> deserializedValorReferencia = JsonConvert.DeserializeObject<List<ValorReferenciaValues>>(Request.Form["valoresReferenciajsonvalues"]);

            List<AnalitoOpcionResultado> resul = null;
            string convResultado = "";
            string interpretacion = "";

            if (deserializedObject == null || !deserializedObject.Any())
            {
                return PartialView("Blank");
            }
            else
            {
                resul = new DetalleAnalitoDal().GetAnalitosbyIdAnalitoResultado(deserializedObject);
                convResultado = new OrdenDal().RetornaResultado(resul);
                interpretacion = InterpretacionResultado(ordenExamen, resul);
            }

            var ordenBl = new IngresoResultadosBl();
            var detalleAnalitoBl = new DetalleAnalitoBl();

            var disabledCount = 0;

            for (var i = 0; i < ordenExamen.Length; i++)
            {
                disabledCount = disabledCount + 1;

                if (!resultados.Contains(ordenExamen[i])) continue;

                var idExamenMetodo = 0;

                if (metodo != null && metodo[disabledCount - 1] > -1)
                    idExamenMetodo = metodo[disabledCount - 1];

                var ordenResultadoAnalito = ordenBl.GetOrdenResultadoAnalito(ordenExamen[i]);

                var lista = new List<Model.OrdenResultadoAnalito>();
                foreach (var item in deserializedObject.GroupBy(x => x.IdOrdenResultadoAnalito))
                {
                    string serializedObject = JsonConvert.SerializeObject(item.ToList());

                    var analito = new Model.OrdenResultadoAnalito
                    {
                        idOrdenResultadoAnalisis = item.Key,
                        resultado = serializedObject,
                        idExamenMetodo = deserializedMetodos.Any(x => x.IdOrdenResultadoAnalito == item.Key) ? deserializedMetodos.First(x => x.IdOrdenResultadoAnalito == item.Key).Metodo : 0,
                        observacion = deserializedObservaciones.Any(x => x.IdOrdenResultadoAnalito == item.Key) ? deserializedObservaciones.First(x => x.IdOrdenResultadoAnalito == item.Key).ObservacionContent : string.Empty,
                        convResultado = convResultado,
                        interpretacion = interpretacion,
                        Plataforma = deserializedMetodos.Any(x => x.IdOrdenResultadoAnalito == item.Key) ? deserializedMetodos.First(x => x.IdOrdenResultadoAnalito == item.Key).Plataforma : 0,
                        ValorReferencia = deserializedValorReferencia.Any(x => x.IdOrdenResultadoAnalito == item.Key) ? deserializedValorReferencia.First(x => x.IdOrdenResultadoAnalito == item.Key).ValorReferenciaContent : string.Empty
                    };

                    if (deserializedObservaciones.Any(x => x.IdOrdenResultadoAnalito == item.Key))
                    {
                        analito.observacion = deserializedObservaciones.First(x => x.IdOrdenResultadoAnalito == item.Key).ObservacionContent;
                    }
                    if (deserializedMetodos.Any(x => x.IdOrdenResultadoAnalito == item.Key))
                    {
                        analito.idExamenMetodo = deserializedMetodos.First(x => x.IdOrdenResultadoAnalito == item.Key).Metodo;
                        analito.Plataforma = deserializedMetodos.First(x => x.IdOrdenResultadoAnalito == item.Key).Plataforma;
                    }
                    if (deserializedValorReferencia.Any(x => x.IdOrdenResultadoAnalito == item.Key))
                    {
                        analito.ValorReferencia = deserializedValorReferencia.First(x => x.IdOrdenResultadoAnalito == item.Key).ValorReferenciaContent;
                    }

                    lista.Add(analito);
                }

                ordenBl.RegistrarResultadosOrdenAnalito(lista, Logueado.idUsuario, EstablecimientoSeleccionado.IdEstablecimiento);

                var detalle = new List<Model.OrdenResultadoAnalito>();
                Model.OrdenResultadoAnalito analitoDetalle = null;

                foreach (var item in resul)
                {
                    if (item.idAnalitoCabeceraVariable != 0)
                    {
                        analitoDetalle = new Model.OrdenResultadoAnalito
                        {
                            idOrdenResultadoAnalisis = ordenResultadoAnalito[0],
                            idAnalisis = item.idAnalitoCabeceraVariable,
                            idSecuencia = 2,
                            convResultado = (item.idAnalitoCabeceraVariable == 1 || item.idAnalitoCabeceraVariable == 2) ? convResultado : item.Glosa
                        };
                        detalle.Add(analitoDetalle);
                    }
                }

                ordenBl.RegistoResultadoAnalitoDetalle(detalle);
            }

            try
            {
                //Remitir correo al solcitante con el aviso de la modificación del resultado
                var ordenSolicitante = new OrdenBl().GetOrdenById(idOrden);
                var correo = new EnvioCorreo();
                string destinatario = ordenSolicitante.correo;
                string asunto = "Aviso de Edición de Resultado - Neltab";
                string contenido = "Estimado(a) Solicitante: " + ordenSolicitante.solicitante + "\n" + "Se realizó la edición del resultado correspondiente al codigo de Orden N° " + ordenSolicitante.codigoOrden +
                    ", para mayor detalle realizar la descarga del nuevo resultado en Netlabv2";

                correo.EnviarCorreo(destinatario, asunto, contenido, "soportenetlabv2@ins.gob.pe");
            }
            catch (Exception)
            {

                throw;
            }
           
            return PartialView("Blank");
        }

        public string InterpretacionResultado(Guid[] idOrdenExamen, List<AnalitoOpcionResultado> resul)
        {
            BusinessLayer.Reportes.ReporteResultadosBl resultado = new BusinessLayer.Reportes.ReporteResultadosBl();
            var datosInterpretacion = resultado.GetInterpretacionExamen(idOrdenExamen);

            string interpretacion = "";
            string intp = "";
            List<string> lista = new List<string>();
            foreach (var opcion in resul.OrderBy(a => a.IdAnalitoOpcionParent).ToList())

            {
                foreach (var i in datosInterpretacion)
                {
                    if (opcion.GlosaParent == i.GlosaParent && opcion.Glosa == i.Glosa)
                    {
                        intp = i.Interpretacion;
                        lista.Add(intp);
                    }
                }
            }
            if (lista.Count > 0)
            {
                var repetido = lista.GroupBy(x => x).OrderByDescending(x => x.Count()).First().ToList();

                if (repetido.Count != 0)
                {
                    interpretacion = repetido[0].ToString();
                }
                else
                {
                    interpretacion = lista[0].ToString();
                }
            }
            return interpretacion;
        }

        /// <summary>
        /// Descripción: Action para mostrar el detalle de la prueba seleccionada.
        /// Author: Sotero Bustamante.
        /// Fecha Creacion: 21/10/2017
        /// Fecha Modificación: 21/10/2017.
        /// Modificación: Se agregaron comentarios.
        /// </summary>
        /// <param name="idOrdenExamen"></param>
        /// <returns></returns>
        [HttpPost]
        public ActionResult ListarDetalleVerificador(string[] idOrdenExamen)
        {
            var genero = int.Parse(Session["idGenero"].ToString());

            var detalleanalitoBl = new DetalleAnalitoBl();
            var detalle = detalleanalitoBl.GetAnalitoByOrdenExamenAndGenero(idOrdenExamen, genero);

            return PartialView("DetalleResultadoAnalisis", detalle);
        }

        /// <summary>
        /// Descripción: Action que solicita orden para el ingreso de resultados.
        /// Author: Sotero Bustamante.
        /// Fecha Creacion: 21/10/2017
        /// Fecha Modificación: 21/10/2017.
        /// Modificación: Se creo funcion para agregar Resultados bandeja de Verificador.
        /// </summary>
        /// <param name="id"></param>
        /// <returns></returns>
        public ActionResult SolicitaAUVerificador(Guid id, int estatusSol, string motivo, string otromotivo, string comentarioadicional)
        {
            try
            {
                var motivoarray = JsonConvert.DeserializeObject<List<int>>(motivo);
                IngresoResultadosBl ordenBl = new IngresoResultadosBl();
                ordenBl.SolicitaIngresoNvoResultados(id, Logueado.idUsuario, estatusSol, motivoarray, otromotivo, comentarioadicional);
                var liberador = ObtenerDatosUsuarioLiberador(id.ToString());

                var send = new EnvioCorreo();
                string asunto = "Solicitud de Edición de Resultado";
                string contenido = "";
                foreach (var item in liberador)
                {
                    contenido += "Estimado(a) " + item.Nombre + ", tiene una solicitud de edición de resultado con código de muestra ";
                    contenido += item.codigoMuestra + " para el examen " + item.nombreExamen;
                    send.EnviarCorreo(item.Correo, asunto, contenido,"soportenetlabv2@ins.gob.pe");
                }
            }
            catch (Exception ex)
            {
                new bsPage().LogError(ex,Logueado.login);
            }
            
            return RedirectToAction("Index");
        }

        /// <summary>
        /// Descripción: Recepcion masiva de muestras.
        /// Author: Terceros.
        /// Fecha Creacion: 26/11/2017
        /// Fecha Modificación: 12-08-2019
        /// Modificación: se cambia para que recepcione una entidad tipada - jmuga.
        /// </summary>
        /// <param name="comentarioList"></param>
        /// <returns></returns>
        public string ValidarMuestrasMasivo(List<ValidaResultadoMasivo> comentarioList)
        {
            string rpta = "";
            var ordenMuestraBl = new OrdenMuestraBl();
            int idUsuario = Logueado.idUsuario;
            string corte = string.Empty;
            string infoData = "ValidarMuestrasMasivo - ";
            new bsPage().LogInfoValidacionResultados("ValidacionResultados.ValidarMuestrasMasivo", $" - Masivo - comienzo validacion - {comentarioList.Count} registros", infoData);
            var watch = Stopwatch.StartNew();
            try
            {
                if (comentarioList != null)
                {
                    if (ordenMuestraBl.VerificarMuestrasMasivo(comentarioList, idUsuario))
                    {
                        watch.Stop();
                        new bsPage().LogInfoValidacionResultados("ValidacionResultados.ValidarMuestrasMasivo", $" - Masivo - fin VerificarMuestrasMasivo - {watch.ElapsedMilliseconds} ms", infoData);
                        for (int i = 0; i < comentarioList.Count(); i++)
                        {
                            var watch2 = Stopwatch.StartNew();
                            new bsPage().LogInfoValidacionResultados("ValidacionResultados.ValidarMuestrasMasivo", $" - Masivo - inicio envio alerta - indice registro: {i} ", infoData);
                            var resultadoBl = new ResultadosBl();
                            var datos = resultadoBl.GetDatosCorreo(comentarioList[i].idOrdenExamen);
                            if (datos.CorreoSolicitante != "")
                            {
                                EnviarCorreo(datos);
                            }

                            if (datos.Envio == 1 && datos.CelularPaciente != "")
                            {
                                var sendSms = new EnvioCorreo();
                                string message = datos.Resultado;
                                new bsPage().LogInfoValidacionResultados("ValidacionResultados.ValidarMuestrasMasivo", $" - Masivo - inicio sms - indice registro: {i} ", infoData);
                                string send = sendSms.NewSendAlertaPaciente(datos.CelularPaciente, message);
                                corte = " Envio sms " + send;
                                watch2.Stop();
                                var ms = watch2.ElapsedMilliseconds;
                                watch2.Restart();
                                new bsPage().LogInfoValidacionResultados("ValidacionResultados.ValidarMuestrasMasivo", $" - Masivo - fin sms - indice registro: {i} -tiempo transcurrido: {ms} ms ", infoData);
                            }

                            //var data = resultadoBl.ObtenerResultadoCovidPorOrdenExamen(Guid.Parse(comentarioList[i].idOrdenExamen));
                            var data = resultadoBl.ResultadoPacienteSIGTB(Guid.Parse(comentarioList[i].idOrdenExamen));
                            if (data.validacion.codigoerror == 0)
                            {
                                corte = " Masivo - despues de ObtenerResultadoCovidPorOrden";
                                new SendRquest().EnviarResultadosSIGTB(data);
                            }
                        }

                        rpta = "ok";
                    }
                }
            }
            catch (Exception ex)
            {
                new bsPage().LogErrorValidacionResultados(ex, "LogNetLab", "ValidacionResultados.ValidarMuestrasMasivo", corte);
            }

            watch.Stop();
            new bsPage().LogInfoValidacionResultados("ValidacionResultados.ValidarMuestrasMasivo", $" - Masivo - fin validacion - {comentarioList.Count} - tiempo transcurrido: {watch.ElapsedMilliseconds} ms ", infoData);
            return rpta;
        }

        /// <summary>
        /// Descripción: Action que actualiza el resultado para verificarlo automáticamente.
        /// Author: Juan Muga.
        /// Fecha Creacion: 06/11/2017
        /// Fecha Modificación:  
        /// Modificación: 
        /// </summary>
        /// <param name="idOrdenExamen"></param>
        /// <returns></returns>
        public int UpdatePruebaRapida(string[] idOrdenExamen)
        {
            var resultadoBl = new ResultadosBl();
            string sIdOrden = string.Empty;
            foreach (var element in idOrdenExamen)
            {
                sIdOrden = resultadoBl.UpdateResultadoPruebaRapida(Guid.Parse(element), "Registro prueba rápida.", 1, Logueado.idUsuario);
                var apiDengueCDC = ConfigurationManager.AppSettings["apiDengueCDC"];
                if (apiDengueCDC == "1")
                {
                    ResultadoDatoNotiwebNetlab(Guid.Parse(element));
                }
            }
            var datos = resultadoBl.GetDatosCorreo(idOrdenExamen[0].ToString());
            if (datos.CorreoSolicitante != "")
            {
                EnviarCorreo(datos);
            }

            //if (datos.Envio == 1 && datos.CelularPaciente != "")
            //{
            //    var sendSms = new EnvioCorreo();
            //    string message = datos.Resultado;
            //    string send = sendSms.NewSendAlertaPaciente(datos.CelularPaciente, message);
            //}

            int idLaboratorio = Convert.ToInt32(sIdOrden);
            return idLaboratorio;
            /////////
        }

        public List<UsuarioEnvioSms> ObtenerDatosUsuarioLiberador(string id)
        {
            return new OrdenMuestraDal().ObtenerDatosUsuarioLiberador(id);
        }

        public DataTable ConvertToDataTable<T>(IList<T> data)
        {
            PropertyDescriptorCollection properties =
               TypeDescriptor.GetProperties(typeof(T));
            DataTable table = new DataTable();
            foreach (PropertyDescriptor prop in properties)
                table.Columns.Add(prop.Name, Nullable.GetUnderlyingType(prop.PropertyType) ?? prop.PropertyType);
            foreach (T item in data)
            {
                DataRow row = table.NewRow();
                foreach (PropertyDescriptor prop in properties)
                    row[prop.Name] = prop.GetValue(item) ?? DBNull.Value;
                table.Rows.Add(row);
            }
            return table;

        }

        public ActionResult ExportarExcel()
        {
            List<ValidaResult> lista = new List<ValidaResult>();
            if (this.Session["validaciones"] != null)
            {
                lista = (List<ValidaResult>)this.Session["validaciones"];
            }

            DataTable dtlista = new DataTable("dtlista");
            dtlista = ConvertToDataTable(lista);
            dtlista.Columns.Remove("idOrden");
            dtlista.Columns.Remove("idUsuarioIngreso");
            dtlista.Columns.Remove("idLaboratorio");
            dtlista.Columns.Remove("NomLab");
            dtlista.Columns.Remove("fechaSolicitud");
            dtlista.Columns.Remove("genero");
            dtlista.Columns.Remove("validado");
            dtlista.Columns.Remove("EXISTE_PENDIENTE");
            dtlista.Columns.Remove("EXISTE_VALIDADO");
            dtlista.Columns.Remove("SOLICITA_INGRESO");
            dtlista.Columns.Remove("SOLICITA_OK");
            dtlista.Columns.Remove("SOLICITA_NO");
            dtlista.Columns.Remove("idProyecto");
            dtlista.Columns.Remove("idExamen");
            dtlista.Columns.Remove("idOrdenExamen");
            dtlista.Columns.Remove("celular");
            dtlista.Columns.Remove("ExamenComun");
            dtlista.TableName = "Verificacion de Resultados";
            dtlista.Columns[0].ColumnName = "Establecimiento Origen";
            dtlista.Columns[1].ColumnName = "Codigo Orden";
            dtlista.Columns[2].ColumnName = "Numero Documento";
            dtlista.Columns[3].ColumnName = "Fecha Registro";
            dtlista.Columns[4].ColumnName = "Oficio";
            dtlista.Columns[5].ColumnName = "Paciente";
            dtlista.Columns[6].ColumnName = "Fecha Nacimiento";
            dtlista.Columns[7].ColumnName = "Tipo Documento";
            dtlista.Columns[8].ColumnName = "Examen";
            dtlista.Columns[9].ColumnName = "Resultado";
            dtlista.Columns[10].ColumnName = "Estado";
            dtlista.Columns[11].ColumnName = "Comentario";
            dtlista.Columns[12].ColumnName = "Codigo Muestra";
            dtlista.Columns[13].ColumnName = "Fecha Obtención de Muestra";

            using (XLWorkbook wb = new XLWorkbook())
            {
                wb.Worksheets.Add(dtlista);
                wb.Style.Alignment.Horizontal = XLAlignmentHorizontalValues.Center;
                wb.Style.Font.Bold = true;

                return new ExcelResult(wb, "Resultados Verificados");
            }
        }

        //public ActionResult ValidarPorImportacion()
        //{
        //    return View();
        //}

        //public ActionResult CargarPanelExcel(FormCollection form)
        //{
        //    string rutaArchivo = string.Empty;
        //    foreach (string inputTagName in Request.Files)
        //    {
        //        HttpPostedFileBase file = Request.Files[inputTagName];
        //        if (file.ContentLength > 0)
        //        {
        //            string fileName = string.Format("tmp_{0}.xls", DateTime.Now.ToFileTimeUtc());
        //            rutaArchivo = Path.Combine(HttpContext.Request.MapPath("~/ValidacionPorImportacion"), fileName);
        //            file.SaveAs(rutaArchivo);
        //        }
        //    }

        //    //.CargarPanelDesdeExcel(rutaArchivo, Logueado.idUsuario);

        //    return View("ValidarPorImportacion");
        //}
        public string ValidarMuestrasMasivoNuevo(List<ValidaResultadoMasivo> comentarioList)
        {
            string rpta = "";
            var ordenMuestraBl = new OrdenMuestraBl();
            string corte = string.Empty;
            string infoData = "ValidarMuestrasMasivo - ";
            new bsPage().LogInfoValidacionResultados("ValidacionResultados.ValidarMuestrasMasivoNuevo", $" - Masivo - comienzo validacion - {comentarioList.Count} registros", infoData);
            var watch = Stopwatch.StartNew();
            try
            {
                if (comentarioList != null)
                {
                    var datosEnvio = ordenMuestraBl.VerificarMuestrasObtieneDatosCorreo(comentarioList, Logueado.idUsuario);
                    watch.Stop();
                    new bsPage().LogInfoValidacionResultados("ValidacionResultados.ValidarMuestrasMasivoNuevo", $" - Masivo - fin VerificarMuestrasMasivo - {watch.ElapsedMilliseconds} ms", infoData);
                    int i = 0;
                    foreach (var datos in datosEnvio)
                    {
                        var watch2 = Stopwatch.StartNew();
                        new bsPage().LogInfoValidacionResultados("ValidacionResultados.ValidarMuestrasMasivoNuevo", $" - Masivo - inicio envio alerta - indice registro: {i} ", infoData);
                        var resultadoBl = new ResultadosBl();
                        if (!string.IsNullOrWhiteSpace(datos.CorreoSolicitante))
                        {
                            EnviarCorreo(datos);
                        }

                        if (datos.Envio == 1 && !string.IsNullOrWhiteSpace(datos.CelularPaciente))
                        {
                            var sendSms = new EnvioCorreo();
                            string message = datos.Resultado;
                            new bsPage().LogInfoValidacionResultados("ValidacionResultados.ValidarMuestrasMasivoNuevo", $" - Masivo - inicio sms - indice registro: {i} ", infoData);
                            string send = sendSms.NewSendAlertaPaciente(datos.CelularPaciente, message);
                            corte = " Envio sms " + send;
                            watch2.Stop();
                            var ms = watch2.ElapsedMilliseconds;
                            watch2.Restart();
                            new bsPage().LogInfoValidacionResultados("ValidacionResultados.ValidarMuestrasMasivoNuevo", $" - Masivo - fin sms - indice registro: {i} -tiempo transcurrido: {ms} ms ", infoData);
                        }

                        //var data = resultadoBl.ObtenerResultadoCovidPorOrdenExamen(Guid.Parse(comentarioList[i].idOrdenExamen));
                        //if (!string.IsNullOrWhiteSpace(data.tip_prueba))
                        //{
                        //    corte = " Masivo - despues de ObtenerResultadoCovidPorOrden";
                        //    var enviocorrecto = new SendRquest().EnviarResultadosCovid(data);
                        //    corte = " Masivo - resultado de envio webservice: " + enviocorrecto;
                        //    if (!string.IsNullOrWhiteSpace(enviocorrecto))
                        //    {
                        //        corte = " Masivo - antes de InsertarResultadoCovidFallido";
                        //        resultadoBl.InsertarResultadoCovidFallido(data, Logueado.idUsuario, enviocorrecto);
                        //        corte = " Masivo - despues de InsertarResultadoCovidFallido";
                        //    }
                        //    else
                        //    {
                        //        infoData = string.Format("{0} -  Masivo - EnvioCorrecto a WebService MINSA", infoData);
                        //        new bsPage().LogInfoValidacionResultados("ValidacionResultados.ValidarMuestrasMasivoNuevo", " - Masivo - envio correcto SendRquest().EnviarResultadosCovid", infoData);
                        //    }
                        //}
                        var cnn = ConfigurationManager.AppSettings["cnn"];
                        var apiDPVIH = ConfigurationManager.AppSettings["apiDPVIH"];
                        var apiDengueCDC = ConfigurationManager.AppSettings["apiDengueCDC"];
                        if (cnn == "DefaultConnectionProd")
                        {
                            EnvioDatosSIGTB(Guid.Parse(comentarioList[i].idOrdenExamen));
                            //Envío para DPVIH
                            if (apiDPVIH == "1")
                            {
                                EnvioDatosDPVIH(Guid.Parse(comentarioList[i].idOrdenExamen));
                            }          
                        }

                        if (apiDengueCDC == "1")
                        {
                            ResultadoDatoNotiwebNetlab(Guid.Parse(comentarioList[i].idOrdenExamen));
                        }
                        i++;
                    }

                    rpta = "ok";
                }
            }
            catch (Exception ex)
            {
                new bsPage().LogErrorValidacionResultados(ex, "LogNetLab", "ValidacionResultados.ValidarMuestrasMasivoNuevo", corte);
            }

            watch.Stop();
            new bsPage().LogInfoValidacionResultados("ValidacionResultados.ValidarMuestrasMasivoNuevo", $" - Masivo - fin validacion - {comentarioList.Count} - tiempo transcurrido: {watch.ElapsedMilliseconds} ms ", infoData);
            return rpta;
        }

        public ActionResult EditarEESSOrigen(Guid idOrden, Guid idOrdenExamen)
        {
            var bl = new IngresoResultadosBl();
            var orden = bl.DatosOrden(idOrden);
            orden.idOrdenExamen = idOrdenExamen;
            return PartialView("_EditarEESSOrigen", orden);
        }

        //[HttpPost]
        public ActionResult GuardarNuevoEESSOrigen(Guid idOrden, Guid idOrdenExamen, int idEstablecimiento)
        {
            var bl = new OrdenBl();
            bl.UpdateEESSorigenOrden(idOrden, idOrdenExamen, idEstablecimiento, Logueado.idUsuario);
            return new EmptyResult();
        }
        public ActionResult EditarPaciente(Model.Paciente paciente)
        {
            var bl = new OrdenBl();
            bl.UpdatePaciente(paciente);
            return new EmptyResult();
        }

        public ActionResult EditarExamenTipoMuestra(Guid idOrden, Guid idOrdenExamen, Guid IdExamen, int IdTipoMuestra)
        {
            var bl = new OrdenBl();
            bl.UpdateExamenMuestraOrdenLiberada(idOrden, idOrdenExamen, IdExamen, IdTipoMuestra, Logueado.idUsuario);
            return new EmptyResult();
        }
        //public ActionResult EditarFechaNacimiento(Guid idOrden, Guid idOrdenExamen, int tipo)
        //{
        //    var orden = new IngresoResultadosBl().DatosOrden(idOrden);
        //    orden.idOrdenExamen = idOrdenExamen;
        //    ViewBag.tipo = (int)tipo;
        //    return PartialView("_EditarDatosPaciente", orden);
        //}
        //public ActionResult EditarFechaMuestra(Guid idOrden, Guid idOrdenExamen, int tipo)
        //{
        //    var orden = new IngresoResultadosBl().DatosOrden(idOrden);
        //    orden.idOrdenExamen = idOrdenExamen;
        //    var ordenMuestra = new IngresoResultadosBl().GetFechaHoraMuestra(idOrdenExamen);
        //    orden.fechaColeccion = ordenMuestra.fechaColeccion;
        //    orden.horaColeccion = ordenMuestra.horaColeccion;
        //    ViewBag.tipo = (int)tipo;
        //    return PartialView("_EditarFechaMuestra", orden);
        //}
        //public ActionResult GuardarNuevoFechaMuestra(Guid idOrdenExamen, string FechaMuestra, string HoraMuestra)
        //{
        //    var bl = new OrdenBl();
        //    var _FechaMuestra = DateTime.Parse(FechaMuestra);
        //    //var _HoraMuestra = DateTime.Parse(HoraMuestra);
        //    bl.UpdateFechaHoraMuestra(idOrdenExamen, _FechaMuestra, HoraMuestra, Logueado.idUsuario);
        //    return new EmptyResult();
        //}

        //public ActionResult EditarTipoMuestra(Guid idOrden, Guid idOrdenExamen, int tipo)
        //{
        //    var orden = new IngresoResultadosBl().DatosOrden(idOrden);
        //    orden.idOrdenExamen = idOrdenExamen;
        //    ViewBag.tipo = (int)tipo;
        //    return PartialView("_EditarDatosPaciente", orden);
        //}
        //[HttpPost]
        //public ActionResult GuardarNuevoPaciente(Guid idOrden, Guid idOrdenExamen, string ApellidoPaterno, string ApellidoMaterno, string Nombre, Guid idOrdenResultado)
        //{
        //    new OrdenBl().UpdatePaciente(idOrden, idOrdenExamen, ApellidoPaterno, ApellidoMaterno, Nombre, Logueado.idUsuario, idOrdenResultado);
        //    return new EmptyResult();
        //}
        //public ActionResult EditarFechaRecepcionRom(Guid idOrden, Guid idOrdenExamen, int tipo)
        //{
        //    var orden = new IngresoResultadosBl().DatosOrden(idOrden);
        //    orden.idOrdenExamen = idOrdenExamen;
        //    var ordenMuestraRecepcion = new IngresoResultadosBl().GetFechaHoraRecepcionMuestra(idOrdenExamen);
        //    orden.fechaRecepcion = ordenMuestraRecepcion.FechaRegistro; 
        //    orden.ConHoraRecepcionROM = ordenMuestraRecepcion.horaRecepcionStr;
        //    ViewBag.tipo = (int)tipo;
        //    return PartialView("_EditarFechaRecepcionMuestra", orden);
        //}
        //public ActionResult GuardarNuevoFechaRecepcionMuestra(Guid idOrdenExamen, string FechaRecepcionMuestra, string HoraRecepcionMuestra)
        //{
        //    var _FechaRecepcionMuestra = DateTime.Parse(FechaRecepcionMuestra);
        //    new OrdenBl().UpdateFechaHoraRecepcionMuestra(idOrdenExamen, _FechaRecepcionMuestra, HoraRecepcionMuestra, Logueado.idUsuario);
        //    return new EmptyResult();
        //}
        public void EnvioDatosSIGTB(Guid idOrdenExamen)
        {
            try
            {
                var resultadoBl = new ResultadosBl();
                var data = resultadoBl.ResultadoPacienteSIGTB(idOrdenExamen);

                if (data.validacion.codigoerror == 0)
                {
                    new SendRquest().EnviarResultadosSIGTB(data);
                }
            }
            catch (Exception ex)
            {
                new bsPage().LogInfoValidacionResultados("ValidacionResultados.EnvioDatosSIGTB", "1005",ex.Message);
            }
            
        }
        public void EnvioDatosDPVIH(Guid idOrdenExamen)
        {
            try
            {
                var resultadoBl = new ResultadosBl();
                var data = resultadoBl.ResultadoPacienteDPVIH(idOrdenExamen);

                if (data.validacion.codigoerror == 0)
                {
                    new SendRquest().EnviarResultadosDPVIH(data);
                }
            }
            catch (Exception ex)
            {
                new bsPage().LogInfoValidacionResultados("ValidacionResultados.EnvioDatosDPVIH", "1005", ex.Message);
            }

        }

        public void ResultadoDatoNotiwebNetlab(Guid idOrdenExamen)
        {
            try
            {
                var resultadoBl = new ResultadosBl();
                var data = resultadoBl.ResultadoDatoNotiwebNetlab(idOrdenExamen);
                string respuesta = "";

                if (data.datoNotiwebNetlab != null)
                {
                    //Envio datos ficha Netlab a Notiweb
                    if (string.IsNullOrEmpty(data.datoNotiwebNetlab.codigo_cdc))
                    {
                        //Envio data a API URLRegistraFicha (fichaIndividual)
                        data.datoNotiwebNetlab.codigo_cdc = new SendRquest().EnviarDatosFichaCDCDengue(data.datoNotiwebNetlab, Logueado.idUsuario);
                        if (!string.IsNullOrEmpty(data.datoNotiwebNetlab.codigo_cdc))
                        {
                            data.datoResultadoNotiwebNetlab.codigo_cdc = data.datoNotiwebNetlab.codigo_cdc;
                            resultadoBl.UpdateCodigoCDCInteriperabilidad(data.datoNotiwebNetlab.codigo_cdc, data.datoNotiwebNetlab.codigo_Extrerno);
                            respuesta = new SendRquest().EnviarResultadosCDCDengue(data.datoResultadoNotiwebNetlab, Logueado.idUsuario);
                        }
                    }
                    else
                    {
                        respuesta = new SendRquest().EnviarResultadosCDCDengue(data.datoResultadoNotiwebNetlab, Logueado.idUsuario);
                    }

                    if (respuesta == "OK")
                    {
                        resultadoBl.UpdateEstadoInteroperabilidad(data.datoResultadoNotiwebNetlab.codigo_cdc);
                    }
                }
            }
            catch (Exception ex)
            {
                new bsPage().LogInfoValidacionResultados("ValidacionResultados.EnvioDatosNotiwebDengue", "1005", ex.Message);
            }
            
        }

        public ActionResult Editar(Guid idOrden, Guid idOrdenExamen, Guid idPaciente, List<string> tipoEdicion)
        {
            ViewBag.tipoEdicion = tipoEdicion;
            var ordenBl = new IngresoResultadosBl();
            PacienteBl pacienteBl = new PacienteBl();
            var areaProcesamiento = ordenBl.GetAreaProcesamientoOrdenUsuario(idOrdenExamen, Logueado.idUsuario, EstablecimientoSeleccionado.IdEstablecimiento);
            int IdAreaProcesamiento = Convert.ToInt32(areaProcesamiento.areas.FirstOrDefault().IdAreaProcesamiento);

            EditaOrdenLiberado _orden = new EditaOrdenLiberado()
            {
                orden = ordenBl.DatosOrden(idOrden),
                resultado = ordenBl.ExamenesResultadosAnalito(idOrden, idOrdenExamen, IdAreaProcesamiento, Logueado.idUsuario, 0, 0, EstablecimientoSeleccionado.IdEstablecimiento),
                paciente = pacienteBl.getPacienteById(idPaciente),
                ListExamenTipoMuestra = ordenBl.GetExamenTipoMuestra(idOrdenExamen)
            };
            ViewBag.examenes = _orden.resultado;
            Session["idGenero"] = _orden.orden.Genero.ToString();

            ListaBl listaBl = new ListaBl();
            List<SelectListItem> tipoDocumentoList = new List<SelectListItem>();
            foreach (ListaDetalle itemDetalle in listaBl.GetListaByOpcion(BusinessLayer.Compartido.Enums.OpcionLista.TipoDocumento).ListaDetalle)
                tipoDocumentoList.Add(new SelectListItem { Text = itemDetalle.Glosa, Value = Convert.ToString(itemDetalle.IdDetalleLista) });
            ViewBag.tipoDocumentoList = tipoDocumentoList.Where(x => x.Value != "0").ToList();

            List<SelectListItem> generoList = new List<SelectListItem>();
            foreach (ListaDetalle itemDetalle in listaBl.GetListaByOpcion(BusinessLayer.Compartido.Enums.OpcionLista.GeneroPersona).ListaDetalle)
                generoList.Add(new SelectListItem { Text = itemDetalle.Glosa, Value = Convert.ToString(itemDetalle.IdDetalleLista) });
            ViewBag.generoList = generoList;

            return PartialView("_EditarOrdenLiberada", _orden);
        }
    }
}