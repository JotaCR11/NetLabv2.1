using Model;
using Newtonsoft.Json;
using System;
using System.Configuration;
using System.Net;
using System.Net.Http;
using System.Net.Http.Headers;
using System.Text;

namespace BusinessLayer.Helpers
{
    public class Sender
    {
        public string EnviarResultadosCovid(ResultadoCovidPaciente data)
        {
            var response = MainAsync(data);
            if (response.IsSuccessStatusCode)
            {
                //string resultContent = response.Content.ReadAsStringAsync().Result;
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
    }
}
