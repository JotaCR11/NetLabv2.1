using BusinessLayer.Helpers;
using Hangfire;
using Model;
using Utilitario;

namespace BusinessLayer.Hangfire
{
    public class Encolador
    {
        [Queue("validacionresultados")]
        public void EnviarResultadosaMINSA()
        {
            //new bsPage().LogInfoPruebaHangfireActivo();
            ResultadosBl bl = new ResultadosBl();
            var resultados = bl.ObtenerResultadosValidadosNoEnviados();
            resultados.ForEach(resultado =>
            {
                ResultadoCovidPaciente data = new ResultadoCovidPaciente
                {
                    ape_materno = resultado.ape_materno,
                    ape_paterno = resultado.ape_paterno,
                    des_departamento = resultado.des_departamento,
                    des_distrito = resultado.des_distrito,
                    des_provincia = resultado.des_provincia,
                    direccion = resultado.direccion,
                    email = resultado.email,
                    fec_coleccion = resultado.fec_coleccion,
                    fec_validacion = resultado.fec_validacion,
                    hor_coleccion = resultado.hor_coleccion,
                    nombres = resultado.nombres,
                    nro_celular = resultado.nro_celular,
                    nro_documento = resultado.nro_documento,
                    rest_prueba = resultado.rest_prueba,
                    tip_documento = resultado.tip_documento,
                    tip_prueba = resultado.tip_prueba,
                    ubigeo = resultado.ubigeo
                };

                if (!string.IsNullOrWhiteSpace(data.tip_prueba))
                {
                    var enviocorrecto = new Sender().EnviarResultadosCovid(data);
                    if (!string.IsNullOrWhiteSpace(enviocorrecto))
                    {
                        bl.InsertarResultadoCovidFallido(data, 0, enviocorrecto);
                    }
                    else
                    {
                        string infoData = " EnvioCorrecto a WebService MINSA";
                        new bsPage().LogInfoValidacionResultados("ValidacionResultados.Update", "envio correcto SendRquest().EnviarResultadosCovid", infoData);
                        bl.ActualizarRegistroResultadoCovidEnviado(resultado.id);
                    }
                }
            });

            BackgroundJob.Enqueue(() => EliminarRegistrosEnviados());
        }

        [Queue("validacionresultados")]
        public void EliminarRegistrosEnviados()
        {
            ResultadosBl bl = new ResultadosBl();
            bl.EliminarResultadosValidadosEnviados();
        }

        [Queue("reniec")]
        public void ActivarValidacionReniec()
        {
            HangfireBl bl = new HangfireBl();
            bl.ActivarValidacionReniec();
        }

        [Queue("reniec")]
        public void DesactivarValidacionReniec()
        {
            HangfireBl bl = new HangfireBl();
            bl.DesactivarValidacionReniec();
        }
    }
}
