using BusinessLayer;
using BusinessLayer.Interfaces;
using Core.Modelo;
using DataLayer;
using DocumentFormat.OpenXml.Drawing.Charts;
using Model;
using Model.Entidades;
using Newtonsoft.Json;
using Newtonsoft.Json.Linq;
using System;
using System.Collections;
using System.Collections.Generic;
using System.Configuration;
using System.Diagnostics;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Net.Http.Headers;
using System.Text;
using System.Threading.Tasks;
using System.Web;
using System.Web.UI.WebControls;
using static Model.ResultadoWebService;

namespace NetLab.Extensions.Request
{
    public class SendRquest
    {
        public void EnviarResultados(string CodigoOrden)
        {
            //Enviar Resultados MINSA EQHALI
            //
            try
            {
                var request = new Request();
                var dato = new Resultado();
                var OrdenBL = new OrdenBl();
                HttpWebResponse response = null;
                var lista = OrdenBL.GetTramaResultadobyCodigoOrden(CodigoOrden);
                foreach (var item in lista)
                {
                    response = (HttpWebResponse)request.Execute("http://dlaboratorio.minsa.gob.pe/api/v1/laboratorio/recepcion-resultados", item, "POST");
                    if (HttpStatusCode.OK == response.StatusCode)
                    {
                        //Update Estado = Enviado
                        new OrdenBl().UpdateTRamaResultadobyCodigoOrden(CodigoOrden);
                    }
                }
            }
            catch (Exception)
            {
                throw;
            }
        }

        public class TokenObj
        {
            public string Access_Token { get; set; }
            public string Refresh_Token { get; set; }
            public string Scope { get; set; }
            public string Token_Type { get; set; }
        }

        public class RespuestaObj
        {
            public string codigo { get; set; }
            public string mensaje { get; set; }
            public string datos { get; set; }
        }

        public string generartoken()
        {
            try
            {
                string URL = ConfigurationManager.AppSettings["URLGenerarToken"].ToString();
                string authorizationHeader = ConfigurationManager.AppSettings["GenerateTokenAuthorizationHeader"].ToString();
                string token = string.Empty;
                //string URL = "https://apimanager.minsa.gob.pe:8243/token";
                HttpClient client = new HttpClient();
                var parameters = new Dictionary<string, string>();
                parameters.Add("username", "usr_ins_siscovid");
                parameters.Add("password", "M1ns4$s1scov1d");
                parameters.Add("grant_type", "password");
                string urlParameters = "?username=usr_ins_siscovid&password=M1ns4$s1scov1d&grant_type=password";
                //string authorizationHeader = "eWQ1Z0VhTFJHOW5FWGpmbzJaSjFPOHNXemJzYTpta21OaWhrN1htVHR2ak52M19GaEpzNVJNZEVh";
                //string authorizationHeader = "ZlA2Y2FOdHZheE82NklrMmsxUU1ieGh1VVFJYTpQRUNZZEo3eWtQZWUwRktCbHlYYWZ6YzRBNlFh";
                client.BaseAddress = new Uri(URL);
                client.DefaultRequestHeaders.Accept.Add(new MediaTypeWithQualityHeaderValue("application/json"));
                client.DefaultRequestHeaders.Authorization = new AuthenticationHeaderValue("Basic", authorizationHeader);
                ServicePointManager.ServerCertificateValidationCallback = delegate { return true; };
                HttpResponseMessage response = client.PostAsync(urlParameters, new FormUrlEncodedContent(parameters)).Result;
                if (response.IsSuccessStatusCode)
                {

                    string resultContent = response.Content.ReadAsStringAsync().Result;
                    var jsonobj = JsonConvert.DeserializeObject<TokenObj>(resultContent);
                    token = jsonobj.Access_Token;
                }

                return token;
            }
            catch (Exception ex)
            {
                //throw ex;
                return string.Empty;
            }
        }

        public string EnviarResultadosCovid(ResultadoCovidPaciente data)
        {
            var response = MainAsync(data);
            if (response.IsSuccessStatusCode)
            {
                string resultContent = response.Content.ReadAsStringAsync().Result;
                //ESTA RETORNANDO VACIO
                //var jsonobj = JsonConvert.DeserializeObject<RespuestaObj>(resultContent);
                //if (string.IsNullOrWhiteSpace(jsonobj.Cod_Respuesta) && string.IsNullOrWhiteSpace(jsonobj.Des_Respuesta))
                //{
                //    return "Error en Registro - retorna objeto vacio";
                //}
                //else
                //{
                return string.Empty;
                //}
            }
            else
            {
                return "Error en Registro - no exitoso";
            }
        }

        public string GetQueryString(object obj)
        {
            var properties = from p in obj.GetType().GetProperties()
                             where p.GetValue(obj, null) != null
                             select p.Name + "=" + HttpUtility.UrlEncode(p.GetValue(obj, null).ToString());

            return string.Format("{0}{1}", "?", String.Join("&", properties.ToArray()));
        }

        static HttpResponseMessage MainAsync(ResultadoCovidPaciente data)
        {
            try
            {
                using (var client = new HttpClient())
                {
                    System.Net.ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls12 | SecurityProtocolType.Tls11 | SecurityProtocolType.Tls | SecurityProtocolType.Ssl3;
                    string uribase = ConfigurationManager.AppSettings["RegistrarPruebaUriBase"].ToString();
                    string requesturi = ConfigurationManager.AppSettings["RegistrarPruebaRequestUri"].ToString();
                    client.BaseAddress = new Uri(uribase);
                    client.DefaultRequestHeaders.Accept.Add(new MediaTypeWithQualityHeaderValue("application/json"));
                    //var content = new FormUrlEncodedContent(new[]
                    //{
                    //    new KeyValuePair<string, string>("tip_documento", data.tip_documento),
                    //    new KeyValuePair<string, string>("nro_documento", data.nro_documento),
                    //    new KeyValuePair<string, string>("nombres", data.nombres),
                    //    new KeyValuePair<string, string>("ape_paterno", data.ape_paterno),
                    //    new KeyValuePair<string, string>("ape_materno", data.ape_materno),
                    //    new KeyValuePair<string, string>("nro_celular", data.nro_celular),
                    //    new KeyValuePair<string, string>("email", data.email),
                    //    new KeyValuePair<string, string>("ubigeo", data.ubigeo),
                    //    new KeyValuePair<string, string>("des_departamento", data.des_departamento),
                    //    new KeyValuePair<string, string>("des_provincia", data.des_provincia),
                    //    new KeyValuePair<string, string>("des_distrito", data.des_distrito),
                    //    new KeyValuePair<string, string>("direccion", data.direccion),
                    //    new KeyValuePair<string, string>("fec_coleccion", data.fec_coleccion),
                    //    new KeyValuePair<string, string>("hor_coleccion", data.hor_coleccion),
                    //    new KeyValuePair<string, string>("fec_validacion", data.fec_validacion),
                    //    new KeyValuePair<string, string>("rest_prueba", data.rest_prueba),
                    //    new KeyValuePair<string, string>("tip_prueba", data.tip_prueba)
                    //});

                    var payload = JsonConvert.SerializeObject(data);
                    HttpContent c = new StringContent(payload, Encoding.UTF8, "application/json");
                    var result = client.PostAsync(requesturi, c);
                    var resultContent = result.Result;
                    return resultContent;
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
        static HttpResponseMessage MainAsyncSIGTB(ResultadoPacienteTBC data, string Token)
        {
            try
            {
                using (var client = new HttpClient())
                {
                    System.Net.ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls12 | SecurityProtocolType.Tls11 | SecurityProtocolType.Tls | SecurityProtocolType.Ssl3;
                    string uribase = ConfigurationManager.AppSettings["RegistrarPruebaUriBaseSIGTB"].ToString();
                    string requesturi = ConfigurationManager.AppSettings["RegistrarPruebaRequestUriSIGTB"].ToString();
                    client.BaseAddress = new Uri(uribase);
                    client.DefaultRequestHeaders.Accept.Add(new MediaTypeWithQualityHeaderValue("*/*"));
                    
                    client.DefaultRequestHeaders.Authorization = new AuthenticationHeaderValue("Bearer", Token);
                    client.DefaultRequestHeaders.Connection.Add("keep-live");
                    client.DefaultRequestHeaders.Add("ipclient", "110.110.12.1783");
                    client.DefaultRequestHeaders.Add("username", "usr_ins_sigtb");


                    var payload = JsonConvert.SerializeObject(data);
                    StringContent c = new StringContent(payload, Encoding.UTF8, "application/json");
                    var result = client.PostAsync(requesturi, c);
                    var resultContent = result.Result;

                    return resultContent;
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
        public void EnviarResultadosSIGTB(ResultadoPacienteTBC xResultadoPacienteTBC)
        {
            var resultadoBl = new ResultadosBl();
            string Token = generartokenSIGTB();

            //Inicio Registro LOG
            int idTrama = resultadoBl.RegistrarTramaAuditoria(new TramaLog
            {
                IdEnfermedadTrama = 1005634,//TB
                IdEstadoTrama = 0,//Primer Registro - Registro Temporal
                IdOrigenTrama = 2,//INS - NETLABv2
                CodigoOrden = xResultadoPacienteTBC.codigo_prueba_resultado,
                Num_solicitud = xResultadoPacienteTBC.codigo_prueba_resultado,
                Trama = JsonConvert.SerializeObject(xResultadoPacienteTBC)
            });
            //FIN
            if (!string.IsNullOrEmpty(Token))
            {
                //Envio 
                var response = MainAsyncSIGTB(xResultadoPacienteTBC, Token);
                if (response.IsSuccessStatusCode)
                {
                    string resultContent = response.Content.ReadAsStringAsync().Result;
                    var jsonobj = JsonConvert.DeserializeObject<RespuestaObj>(resultContent);
                    if (jsonobj.codigo == "0000")
                    {
                        resultadoBl.ActualizarTramaAuditoria(new TramaLog
                        {
                            IdEstadoTrama = 1,//Data Enviada
                            Num_solicitud = xResultadoPacienteTBC.codigo_prueba_resultado,
                            IdTrama = idTrama,
                            CodigoOrden = xResultadoPacienteTBC.codigo_prueba_resultado
                        });
                    }
                    else
                    {
                        resultadoBl.RegistrarTramaError(new TramaErrorExecption
                        {
                            IdError = int.Parse(jsonobj.codigo),
                            IdTrama = idTrama,
                            MensajeExcepcion = jsonobj.mensaje,
                            StackTrace = jsonobj.datos,
                            TipoExecption = "Error SIGTB"
                        });
                    }
                }
                else
                {
                    resultadoBl.RegistrarTramaError(new TramaErrorExecption
                    {
                        IdError = -500,//ERROR DE VALIDACION CON RENIEC
                        IdTrama = idTrama,
                        MensajeExcepcion = "Error no contrlado",
                        StackTrace = "Error no contrlado",
                        TipoExecption = "Error SIGTB"
                    });
                }
            }
            else
            {
                resultadoBl.RegistrarTramaError(new TramaErrorExecption
                {
                    IdError = -501,//
                    IdTrama = idTrama,
                    MensajeExcepcion = "Error: Token no generado",
                    StackTrace = "Error no contrlado",
                    TipoExecption = "Error SIGTB"
                });
            }
        }
        public string generartokenSIGTB()
        {
            try
            {
                string URL = ConfigurationManager.AppSettings["URLGenerarTokenSITB"].ToString();
                string authorizationHeader = ConfigurationManager.AppSettings["GenerateTokenAuthorizationHeaderSIGTB"].ToString();
                string token = string.Empty;
                //string URL = "https://apimanager.minsa.gob.pe:8243/token";
                HttpClient client = new HttpClient();
                var parameters = new Dictionary<string, string>();
                parameters.Add("username", "usr_ins_sigtb");
                parameters.Add("password", "M1ns4$20241n5");
                parameters.Add("grant_type", "password");
                string urlParameters = "?username=usr_ins_sigtb&password=M1ns4$20241n5&grant_type=password";

                client.BaseAddress = new Uri(URL);
                client.DefaultRequestHeaders.Accept.Add(new MediaTypeWithQualityHeaderValue("application/json"));
                client.DefaultRequestHeaders.Authorization = new AuthenticationHeaderValue("Basic", authorizationHeader);
                ServicePointManager.ServerCertificateValidationCallback = delegate { return true; };
                HttpResponseMessage response = client.PostAsync(urlParameters, new FormUrlEncodedContent(parameters)).Result;
                if (response.IsSuccessStatusCode)
                {

                    string resultContent = response.Content.ReadAsStringAsync().Result;
                    var jsonobj = JsonConvert.DeserializeObject<TokenObj>(resultContent);
                    token = jsonobj.Access_Token;
                }

                return token;
            }
            catch (Exception ex)
            {
                //throw ex;
                return string.Empty;
            }
        }

        #region Envio DPVIH
        public void EnviarResultadosDPVIH(ResultadoGeneralDPVIH dato)
        {
            var resultadoBl = new ResultadosBl();
            string codigoOrden = dato.pacienteResultados.First().resultadoExamen.First().codigOrden;
            string codigoMuestra = dato.pacienteResultados.First().resultadoExamen.First().codigoMuestra;

            //Inicio Registro LOG
            int idTrama = resultadoBl.RegistrarTramaAuditoria(new TramaLog
            {
                IdEnfermedadTrama = 1005633,//VIH
                IdEstadoTrama = 0,//Primer Registro - Registro Temporal
                IdOrigenTrama = 2,//INS - NETLABv2
                CodigoOrden = codigoOrden,
                Num_solicitud = codigoMuestra,
                Trama = JsonConvert.SerializeObject(dato)
            });
            //FIN
            //Envio  
            var response = MainAsyncDPVIH(dato);
            if (response.IsSuccessStatusCode)
            {
                string resultContent = response.Content.ReadAsStringAsync().Result;
                var jsonobj = JsonConvert.DeserializeObject<RespuestaObj>(resultContent);
                if (jsonobj.codigo == "0000")
                {
                    resultadoBl.ActualizarTramaAuditoria(new TramaLog
                    {
                        IdEstadoTrama = 1,//Data Enviada
                        Num_solicitud = codigoMuestra,
                        IdTrama = idTrama,
                        CodigoOrden = codigoOrden
                    });
                }
                else
                {
                    resultadoBl.RegistrarTramaError(new TramaErrorExecption
                    {
                        IdError = int.Parse(jsonobj.codigo),
                        IdTrama = idTrama,
                        MensajeExcepcion = jsonobj.mensaje,
                        StackTrace = jsonobj.datos,
                        TipoExecption = "Error DPVIH"
                    });
                }
            }
            else
            {
                resultadoBl.RegistrarTramaError(new TramaErrorExecption
                {
                    IdError = -500,
                    IdTrama = idTrama,
                    MensajeExcepcion = "Error no contrlado",
                    StackTrace = "Error no contrlado",
                    TipoExecption = "Error DPVIH"
                });
            }
        }
        static HttpResponseMessage MainAsyncDPVIH(ResultadoGeneralDPVIH data)
        {
            try
            {
                using (var client = new HttpClient())
                {
                    System.Net.ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls12 | SecurityProtocolType.Tls11 | SecurityProtocolType.Tls | SecurityProtocolType.Ssl3;
                    string uribase = "https://servicios.minsa.gob.pe";
                    string requesturi = "/mcs-servicios-vih-netlab/servicio/v1.0.0/registroTrama";
                    client.BaseAddress = new Uri(uribase);
                    client.DefaultRequestHeaders.Accept.Add(new MediaTypeWithQualityHeaderValue("*/*"));
                                        
                    client.DefaultRequestHeaders.Connection.Add("keep-live");
                    //Falta comprobar el IP, generar reunion con OGTI 
                    client.DefaultRequestHeaders.Add("ipclient", "168.121.222.39");
                    client.DefaultRequestHeaders.Add("username", "usr_ins_sigtb");


                    var load = JsonConvert.SerializeObject(data);
                    StringContent c = new StringContent(load, Encoding.UTF8, "application/json");
                    var result = client.PostAsync(requesturi, c);
                    var resultContent = result.Result;

                    return resultContent;
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
        #endregion
        #region EnvioDengueCDC
        public string EnviarResultadosCDCDengue(DatoResultadoNotiwebNetlab data, int IdUsuario)
        {
            var resultadosBl = new ResultadosBl();
            var response = new HttpResponseMessage();
            int idTrama = resultadosBl.RegistrarTramaAuditoria(new TramaLog
            {
                IdEnfermedadTrama = 1005683,//Arbovirosis
                IdEstadoTrama = 0,//Primer Registro - Registro Temporal
                IdOrigenTrama = 3,//Interoperabilidad Dengue
                CodigoOrden = "0",
                Num_solicitud = data.codigo_INS,
                Trama = JsonConvert.SerializeObject(data)
            });
            string respuesta = string.Empty;
            string token = TokenCDC();
            if (!string.IsNullOrEmpty(token))
            {
                var stopwatch = Stopwatch.StartNew();
                //respuesta = MainAsyncDengueCDC(data, token);
                response = MainAsyncDengueCDC(data,token);
                stopwatch.Stop();
                var time = stopwatch.ElapsedMilliseconds;

                string jsonResponse = response.Content.ReadAsStringAsync().Result;
                var result = LeerRespuestaCdc(jsonResponse);
                
                if (result.statusCode == 200)
                {
                    resultadosBl.ActualizarTramaAuditoria(new TramaLog
                    {
                        IdEstadoTrama = 1,//Data Enviada
                        Num_solicitud = data.codigo_INS,
                        IdTrama = idTrama,
                        CodigoOrden = "0",
                        Time = time
                    });
                    respuesta = response.StatusCode.ToString();
                }
                else
                {
                    resultadosBl.RegistrarTramaError(new TramaErrorExecption
                    {
                        IdError = (int)response.StatusCode,
                        IdTrama = idTrama,
                        MensajeExcepcion = "Error:" + result.errors + " Codigo_INS: " + data.codigo_INS,
                        StackTrace = jsonResponse,
                        TipoExecption = "Error Resultado INSCDC"
                    });
                }
            }
            else
            {
                resultadosBl.RegistrarTramaError(new TramaErrorExecption
                {
                    IdError = 500,
                    IdTrama = idTrama,
                    MensajeExcepcion = "Error al generar token. IdUsuario: " + IdUsuario,
                    StackTrace = "Error no controlado",
                    TipoExecption = "Error Token"
                });
            }
            return respuesta;
        }
        public string TokenCDC()
        {
            ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls12 | SecurityProtocolType.Tls11 | SecurityProtocolType.Tls | SecurityProtocolType.Ssl3;
            string uribase = ConfigurationManager.AppSettings["CdcUriBase"].ToString();
            string URLGeneraTokenCDC = ConfigurationManager.AppSettings["URLGeneraTokenCDC"].ToString();
            var cliente = new HttpClient();
            cliente.BaseAddress = new Uri(uribase);
            var credenciales = new Dictionary<string, string>();
            credenciales.Add("grant_type", "client_credentials");
            credenciales.Add("client_id", "84406654242040B9C395679F2BBC935B");
            credenciales.Add("client_secret", "C1B49432A0C269AA92FCEDE8D937$.072E6716D4CBB5F0009EC27DF7BF46E7D68D");
            string token = string.Empty;
            var content = new StringContent(JsonConvert.SerializeObject(credenciales), Encoding.UTF8, "application/json");
            HttpResponseMessage response = cliente.PostAsync(URLGeneraTokenCDC, content).Result;
            if (response.IsSuccessStatusCode)
            {
                string resultContent = response.Content.ReadAsStringAsync().Result;
                ApiResponseTokenCDC objToken = JsonConvert.DeserializeObject<ApiResponseTokenCDC>(resultContent);
                token = objToken.data.token;
            }
            return token;
        }
        static HttpResponseMessage MainAsyncDengueCDC(DatoResultadoNotiwebNetlab data, string token)
        {
            try
            {
                using (var client = new HttpClient())
                {
                    ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls12 | SecurityProtocolType.Tls11 | SecurityProtocolType.Tls | SecurityProtocolType.Ssl3;
                    string uribase = ConfigurationManager.AppSettings["CdcUriBase"].ToString();
                    string URLRegistraResultado = ConfigurationManager.AppSettings["URLRegistraResultado"].ToString();
                    var cliente = new HttpClient();
                    cliente.BaseAddress = new Uri(uribase);
                    cliente.DefaultRequestHeaders.Authorization = new AuthenticationHeaderValue("Bearer", token);
                    var _data = JsonConvert.SerializeObject(data);
                    var content = new StringContent(_data, Encoding.UTF8, "application/json");
                    var response = cliente.PostAsync(URLRegistraResultado, content).Result;
                    return response;
                    //return response.StatusCode.ToString();
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }

        public string EnviarDatosFichaCDCDengue(DatoNotiwebNetlab data, int IdUsuario)
        {
            var resultadosBl = new ResultadosBl();
            var response = new HttpResponseMessage();
            int idTrama = resultadosBl.RegistrarTramaAuditoria(new TramaLog
            {
                IdEnfermedadTrama = 1005683,//Arbovirosis
                IdEstadoTrama = 0,//Primer Registro - Registro Temporal
                IdOrigenTrama = 3,//Interoperabilidad Dengue
                CodigoOrden = data.codigoOrden,
                Num_solicitud = data.codigo_Extrerno,
                Trama = JsonConvert.SerializeObject(data)
            });
            string respuesta = string.Empty;
            string token = TokenCDC();
            if (!string.IsNullOrEmpty(token))
            {
                var stopwatch = Stopwatch.StartNew();
                //respuesta = FichaIndividualDengueNetlabNotiweb(data, token);
                response = FichaIndividualDengueNetlabNotiweb(data, token);
                stopwatch.Stop();
                var time = stopwatch.ElapsedMilliseconds;

                string jsonResponse = response.Content.ReadAsStringAsync().Result;               
                var result = LeerRespuestaCdc(jsonResponse);

                if (result.statusCode == 200)
                {
                    resultadosBl.ActualizarTramaAuditoria(new TramaLog
                    {
                        IdEstadoTrama = 1,//Data Enviada
                        Num_solicitud = data.codigo_Extrerno,
                        IdTrama = idTrama,
                        CodigoOrden = data.codigoOrden,
                        Time = time
                    });
                    respuesta = result.data?.FirstOrDefault()?.codigo_cdc;
                }
                else
                {
                    resultadosBl.RegistrarTramaError(new TramaErrorExecption
                    {
                        IdError = (int)response.StatusCode,
                        IdTrama = idTrama,
                        MensajeExcepcion = "Error:" + result.errors + " Codigo_INS: " + data.codigo_Extrerno,
                        StackTrace = jsonResponse,
                        TipoExecption = "Error Ficha INSCDC"
                    });
                }
            }
            else
            {
                resultadosBl.RegistrarTramaError(new TramaErrorExecption
                {
                    IdError = 500,
                    IdTrama = idTrama,
                    MensajeExcepcion = "Error al generar token. IdUsuario: " + IdUsuario,
                    StackTrace = "Error no controlado",
                    TipoExecption = "Error Token"
                });
            }
            return respuesta;
        }

        static HttpResponseMessage FichaIndividualDengueNetlabNotiweb(DatoNotiwebNetlab data, string token)
        {
            try
            {
                using (var client = new HttpClient())
                {
                    ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls12 | SecurityProtocolType.Tls11 | SecurityProtocolType.Tls | SecurityProtocolType.Ssl3;
                    string uribase = ConfigurationManager.AppSettings["CdcUriBase"].ToString();
                    string URLRegistraFicha = ConfigurationManager.AppSettings["URLRegistraFicha"].ToString();
                    var cliente = new HttpClient();
                    cliente.BaseAddress = new Uri(uribase);
                    cliente.DefaultRequestHeaders.Authorization = new AuthenticationHeaderValue("Bearer", token);
                    var _data = JsonConvert.SerializeObject(data);
                    var content = new StringContent(_data, Encoding.UTF8, "application/json");
                    var response = cliente.PostAsync(URLRegistraFicha, content).Result;
                    //var jsonResponse = response.Content.ReadAsStringAsync().Result;
                    //if (!response.IsSuccessStatusCode)
                    //    throw new Exception($"Error HTTP: {response.StatusCode} - {jsonResponse}");

                    //dynamic result = JsonConvert.DeserializeObject(jsonResponse);
                    //string codigoCdc = result?.data?.codigo_cdc;
                    //return codigoCdc;
                    return response;
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }

        static HttpResponseMessage FichaIndividualNotiweb(DatoNotiwebInput data, string token)
        {
            try
            {
                ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls12;

                string uriBase = ConfigurationManager.AppSettings["CdcUriBase"];
                string urlRegistro = ConfigurationManager.AppSettings["URLGetRegistroNotiweb"];

                using (var cliente = new HttpClient())
                {
                    cliente.BaseAddress = new Uri(uriBase);

                    cliente.DefaultRequestHeaders.Authorization =
                        new AuthenticationHeaderValue("Bearer", token);

                    string url = string.Format(
                        "{0}?semana_diag={1}&anio_diag={2}&cod_e_salud={3}&cod_diag={4}&cod_tipo_doc_pac={5}&nro_doc_pac={6}",
                        urlRegistro,
                        Uri.EscapeDataString(data.semana_diag ?? ""),
                        Uri.EscapeDataString(data.anio_diag ?? ""),
                        Uri.EscapeDataString(data.cod_e_salud ?? ""),
                        Uri.EscapeDataString(data.cod_diag ?? ""),
                        Uri.EscapeDataString(data.cod_tipo_doc_pac ?? ""),
                        Uri.EscapeDataString(data.nro_doc_pac ?? ""));

                    return cliente.GetAsync(url).Result;
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }

        private static ResponseDatoNotiwebNetlab LeerRespuestaCdc(string json)
        {
            return JsonConvert.DeserializeObject<ResponseDatoNotiwebNetlab>(json, new FichasCdcConverter());
        }

        // "data" llega como lista al consultar fichas; otros servicios pueden devolver un solo objeto
        private class FichasCdcConverter : JsonConverter
        {
            public override bool CanWrite { get { return false; } }

            public override bool CanConvert(Type objectType)
            {
                return objectType == typeof(List<DatoNotiwebNetlab>);
            }

            public override object ReadJson(JsonReader reader, Type objectType, object existingValue, JsonSerializer serializer)
            {
                var token = Newtonsoft.Json.Linq.JToken.Load(reader);
                if (token.Type == Newtonsoft.Json.Linq.JTokenType.Array)
                    return token.Children().Select(x => x.ToObject<DatoNotiwebNetlab>()).ToList();
                if (token.Type == Newtonsoft.Json.Linq.JTokenType.Object)
                    return new List<DatoNotiwebNetlab> { token.ToObject<DatoNotiwebNetlab>() };
                return new List<DatoNotiwebNetlab>();
            }

            public override void WriteJson(JsonWriter writer, object value, JsonSerializer serializer)
            {
                throw new NotSupportedException();
            }
        }

        // Fichas del CDC filtradas solo por tipo y número de documento
        public List<DatoNotiwebNetlab> GetListaFichasCDC(string tipoDocumento, string nroDocumento, int idUsuario, out string mensaje)
        {
            mensaje = null;
            var lista = new List<DatoNotiwebNetlab>();
            var resultadosBl = new ResultadosBl();
            int idTrama = 0;
            try
            {
                // Misma auditoría de trama que GetDatosFichaCDC
                idTrama = resultadosBl.RegistrarTramaAuditoria(new TramaLog
                {
                    IdEnfermedadTrama = 1005683,//Arbovirosis: al consultar aún no se conoce el diagnóstico
                    IdEstadoTrama = 0,//Primer Registro - Registro Temporal
                    IdOrigenTrama = 3,//Interoperabilidad Dengue
                    CodigoOrden = "0",
                    Num_solicitud = "0",
                    Trama = JsonConvert.SerializeObject(new { cod_tipo_doc_pac = tipoDocumento, nro_doc_pac = nroDocumento })
                });
                string token = TokenCDC();
                if (string.IsNullOrEmpty(token))
                {
                    mensaje = "No se pudo obtener el token del CDC.";
                    resultadosBl.RegistrarTramaError(new TramaErrorExecption
                    {
                        IdError = 500,
                        IdTrama = idTrama,
                        MensajeExcepcion = "Error al generar token. IdUsuario: " + idUsuario,
                        StackTrace = "Error no controlado",
                        TipoExecption = "Error Token"
                    });
                    return lista;
                }
                ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls12;
                using (var cliente = new HttpClient())
                {
                    cliente.BaseAddress = new Uri(ConfigurationManager.AppSettings["CdcUriBase"]);
                    cliente.DefaultRequestHeaders.Authorization = new AuthenticationHeaderValue("Bearer", token);
                    string url = string.Format("{0}?cod_tipo_doc_pac={1}&nro_doc_pac={2}",
                        ConfigurationManager.AppSettings["URLGetListaNotiweb"]
                            ?? ConfigurationManager.AppSettings["URLGetRegistroNotiweb"],
                        Uri.EscapeDataString(tipoDocumento), Uri.EscapeDataString(nroDocumento));
                    var stopwatch = System.Diagnostics.Stopwatch.StartNew();
                    var response = cliente.GetAsync(url).Result;
                    stopwatch.Stop();
                    string jsonResponse = response.Content.ReadAsStringAsync().Result;
                    // Si no llega un objeto JSON (ruta errada, sin autorización, página de error) se informa el estado HTTP
                    var result = jsonResponse.TrimStart().StartsWith("{") ? LeerRespuestaCdc(jsonResponse) : null;

                    if (response.IsSuccessStatusCode && result != null && result.success)
                    {
                        lista = result.data ?? lista;
                        resultadosBl.ActualizarTramaAuditoria(new TramaLog
                        {
                            IdEstadoTrama = 1,//Data Enviada
                            IdTrama = idTrama,
                            Time = stopwatch.ElapsedMilliseconds
                        });
                    }
                    else
                    {
                        mensaje = result != null && !string.IsNullOrEmpty(result.message)
                            ? result.message
                            : "El CDC respondió HTTP " + (int)response.StatusCode + " sin los datos esperados.";
                        resultadosBl.RegistrarTramaError(new TramaErrorExecption
                        {
                            IdError = (int)response.StatusCode,
                            IdTrama = idTrama,
                            MensajeExcepcion = "Error:" + (result == null ? mensaje : result.errors),
                            StackTrace = jsonResponse,
                            TipoExecption = "Error Ficha INSCDC"
                        });
                    }
                }
            }
            catch (Exception ex)
            {
                new Utilitario.bsPage().LogError(ex, "LogNetLab", " - idUsuario: " + idUsuario, "GetListaFichasCDC");
                mensaje = "No se pudo consultar el CDC.";
                if (idTrama > 0)
                {
                    try
                    {
                        resultadosBl.RegistrarTramaError(new TramaErrorExecption
                        {
                            IdError = 500,
                            IdTrama = idTrama,
                            MensajeExcepcion = ex.Message,
                            StackTrace = ex.StackTrace,
                            TipoExecption = "Error Ficha INSCDC"
                        });
                    }
                    catch (Exception exTrama)
                    {
                        new Utilitario.bsPage().LogError(exTrama, "LogNetLab", " - idUsuario: " + idUsuario, "GetListaFichasCDC");
                    }
                }
            }
            return lista;
        }

        public ResponseDatoNotiwebNetlab GetDatosFichaCDC(DatoNotiwebInput data, RecepcionCdc recepcionCdc, int IdUsuario)
        {
            ResponseDatoNotiwebNetlab result = null;
            var resultadosBl = new ResultadosBl();
            var response = new HttpResponseMessage();
            int idTrama = resultadosBl.RegistrarTramaAuditoria(new TramaLog
            {
                IdEnfermedadTrama = recepcionCdc.IdEnfermedad,//Arbovirosis
                IdEstadoTrama = 0,//Primer Registro - Registro Temporal
                IdOrigenTrama = 3,//Interoperabilidad Dengue
                CodigoOrden = "0",
                Num_solicitud = "0",
                Trama = JsonConvert.SerializeObject(data)
            });
            string respuesta = string.Empty;
            string token = TokenCDC();
            if (!string.IsNullOrEmpty(token))
            {
                var stopwatch = Stopwatch.StartNew();
                //respuesta = FichaIndividualDengueNetlabNotiweb(data, token);
                response = FichaIndividualNotiweb(data, token);
                stopwatch.Stop();
                var time = stopwatch.ElapsedMilliseconds;

                string jsonResponse = response.Content.ReadAsStringAsync().Result;
                result = LeerRespuestaCdc(jsonResponse);

                if (result.statusCode == 200)
                {
                    resultadosBl.ActualizarTramaAuditoria(new TramaLog
                    {
                        IdEstadoTrama = 1,//Data Enviada
                        IdTrama = idTrama,
                        Time = time
                    });
                }
                else
                {
                    resultadosBl.RegistrarTramaError(new TramaErrorExecption
                    {
                        IdError = (int)response.StatusCode,
                        IdTrama = idTrama,
                        MensajeExcepcion = "Error:" + result.errors,
                        StackTrace = jsonResponse,
                        TipoExecption = "Error Ficha INSCDC"
                    });
                }
            }
            else
            {
                resultadosBl.RegistrarTramaError(new TramaErrorExecption
                {
                    IdError = 500,
                    IdTrama = idTrama,
                    MensajeExcepcion = "Error al generar token. IdUsuario: " + IdUsuario,
                    StackTrace = "Error no controlado",
                    TipoExecption = "Error Token"
                });
            }
            return result;
        }

        #endregion

    }
}