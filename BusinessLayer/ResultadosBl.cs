using DataLayer;
using System;
using Model;
using System.Collections.Generic;
using BusinessLayer.DatoClinico;
using System.Linq;
using Newtonsoft.Json;
using System.Globalization;
using Encriptacion.Utilitario;
namespace BusinessLayer
{
    public class ResultadosBl
    {
        /// <summary>
        /// Descripción: Obtiene informacion de la orden y la prueba.
        /// Author: Terceros.
        /// Fecha Creacion: 01/01/2017
        /// Fecha Modificación: 02/02/2017.
        /// Modificación: Se agregaron comentarios.
        /// </summary>
        /// <param name="idOrden"></param>
        /// <param name="idLaboratorioUsuario"></param>
        /// <returns></returns>
        public Orden GetOrdenById(Guid idOrden, string idOrdenExamen, int idLaboratorioUsuario, int idusuario)
        {
            Orden orden;

            using (var resultadoDal = new ResultadosDal())
            {
                orden = resultadoDal.GetOrdenById(idOrden, idOrdenExamen, idLaboratorioUsuario, idusuario);
            }

            return orden;
        }
        /// Descripción: Obtiene informacion del solicitante y paciente de la Orden.
        /// Author: Marcos Mejia.
        /// Fecha Creacion: 30/04/2018
        public EnvioAlerta GetDatosCorreo(string idOrdenExamen)
        {
            EnvioAlerta alerta;
            using (var correoDal = new ResultadosDal())
            {
                alerta = correoDal.GetDatosCorreo(idOrdenExamen);
            }
            return alerta;
        }
        /// <summary>
        /// Descripción: Ejecuta la transaccion para la actualizacion y validacion de resultados.
        /// Author: Terceros.
        /// Fecha Creacion: 01/01/2017
        /// Fecha Modificación: 02/02/2017.
        /// Modificación: Se agregaron comentarios.
        /// </summary>
        /// <param name="idOrdenExamen"></param>
        /// <param name="comentario"></param>
        /// <param name="esConforme"></param>
        /// <param name="idUsuario"></param>
        public void UpdateDatosResultados(Guid idOrdenExamen, string comentario, int esConforme, int idUsuario, string OcultaResultado)
        {
            using (var resultadosDal = new ResultadosDal())
            {
                resultadosDal.UpdateResultado(idOrdenExamen, comentario, esConforme, idUsuario, OcultaResultado);
            }
        }

        public string UpdateResultadoPruebaRapida(Guid idOrdenExamen, string comentario, int esConforme, int idUsuario)
        {
            using (var resultadosDal = new ResultadosDal())
            {
                return resultadosDal.UpdateResultadoPruebaRapida(idOrdenExamen, comentario, esConforme, idUsuario);
            }
        }

        public void RegistroEnvioSms(string phone, string message, int tipo)
        {
            using (var resultadosDal = new ResultadosDal())
            {
                resultadosDal.EnvioSMS(phone, message, tipo);
            }
        }
        /// <summary>
        /// Descripción: Obtiene informacion de las ordenes
        /// Author: Juan Muga.
        /// Fecha Creacion: 25/07/2018
        /// </summary>
        /// <param name="codigoOrden"></param>
        /// <param name="muestra"></param>
        /// <param name="TipoMuestra"></param>
        /// <param name="idEstablecimientoDestino"></param>
        /// <returns></returns>
        public ResultAnalito OrdenAnalitoResultadobyCodigoOrden(string codigoOrden, string muestra, string TipoMuestra, int idEstablecimientoDestino, string NombreExamen = null)
        {
            using (var resultadosDal = new ResultadosDal())
            {
                return resultadosDal.OrdenAnalitoResultadobyCodigoOrden(codigoOrden, muestra, TipoMuestra, idEstablecimientoDestino, NombreExamen);
            }
        }

        public string ProcesoMasivoLabCodigoMuestra(int tipoProcesoMasivo, string muestraCodificacion, int idestablecimiento, int idUsuario, string UsuarioRom, string metodoKit, string nroSolicitud)
        {
            using (var resultadosDal = new ResultadosDal())
            {
                if (tipoProcesoMasivo == 1)
                {
                    return resultadosDal.RecepcionarCodigoMuestra(muestraCodificacion, idestablecimiento, idUsuario, UsuarioRom, nroSolicitud);
                }
                if (tipoProcesoMasivo == 2)
                {
                    return resultadosDal.ValidarCodigoMuestra(muestraCodificacion, idestablecimiento, idUsuario, metodoKit);
                }
                if (tipoProcesoMasivo == 3)
                {
                    return resultadosDal.RecepcionarValidarCodigoMuestra(muestraCodificacion, idestablecimiento, idUsuario, metodoKit);
                }
                else
                {
                    return null;
                }
            }
        }
        public ResultAnalito getOrdenAnalitoResultadobyCodigoExamen(string codigoExamenNetLab, string idExamen)
        {
            using (var resultadosDal = new ResultadosDal())
            {
                return resultadosDal.getOrdenAnalitoResultadobyCodigoExamen(codigoExamenNetLab, idExamen);
            }
        }

        public ResultadoCovidPaciente ObtenerResultadoCovidPorOrden(Guid idOrden)
        {
            using (var resultadosDal = new ResultadosDal())
            {
                return resultadosDal.ObtenerResultadoCovidPorOrden(idOrden);
            }
        }

        public void InsertarResultadoCovidFallido(ResultadoCovidPaciente datos, int idUsuario, string motivofalla)
        {
            using (var resultadosDal = new ResultadosDal())
            {
                resultadosDal.InsertarResultadoCovidFallido(datos, idUsuario, motivofalla);
            }
        }

        public ResultadoCovidPaciente ObtenerResultadoCovidPorOrdenExamen(Guid idOrdenExamen)
        {
            using (var resultadosDal = new ResultadosDal())
            {
                return resultadosDal.ObtenerResultadoCovidPorOrdenExamen(idOrdenExamen);
            }
        }
        public List<Protocolo> ValidaCodigoLinealProtocolo(string codigoMuestra)
        {
            using (var resultadosDal = new ResultadosDal())
            {
                return resultadosDal.ValidaCodigoLinealProtocolo(codigoMuestra);
            }
        }
        public void RegistraCodigoLinealProtocoloMASED(List<Protocolo> lstProtocolo, int idUsuario)
        {
            using (var resultadosDal = new ResultadosDal())
            {
                foreach (var item in lstProtocolo)
                {
                    if (item.muestra_con_resultado == "SI")
                    {
                        item.observacion = "muestra_con_resultado";
                    }
                    else
                    {
                        if (item.muestra_sin_recepcionar == "SI")
                        {
                            item.observacion = "muestra_sin_recepcionar";
                        }
                    }
                    resultadosDal.RegistraCodigoLinealProtocoloMASED(item, idUsuario);
                }

            }
        }

        //public void CargarPanelDesdeExcel(string rutaarchivo, int idusuarioregistro)
        //{
        //    List<string> keysOrder = new List<string>();
        //    List<string> allRowsDict = new List<string>();
        //    using (var stream = System.IO.File.Open(rutaarchivo, FileMode.Open, FileAccess.Read))
        //    {
        //        using (var reader = ExcelReaderFactory.CreateReader(stream))
        //        {
        //            do
        //            {
        //                //if (reader.Name.ToLower() == "codigos")//nombre de hoja
        //                //{
        //                int columnsCount = reader.FieldCount;
        //                while (reader.Read())
        //                {
        //                    if (reader.Depth == 0)
        //                    {
        //                        for (int i = 0; i < columnsCount; i++)
        //                        {
        //                            keysOrder.Add(reader.GetString(i));
        //                        }
        //                    }
        //                    if (reader.Depth > 0)
        //                    {
        //                        //Dictionary<string, string> rowsValuesDict = new Dictionary<string, string>();
        //                        //for (int i = 0; i < columnsCount; i++)
        //                        //{
        //                            string svalue = string.Empty;
        //                            if (!reader.IsDBNull(0))
        //                            {
        //                                svalue = reader.GetValue(0).ToString();
        //                            }

        //                            //rowsValuesDict.Add(keysOrder[i], svalue);
        //                        //}

        //                        allRowsDict.Add(svalue);
        //                    }
        //                }
        //                //}
        //            } while (reader.NextResult());
        //        }
        //    }

        //    List<string> materiales = new List<string>();
        //    int orden = 0;

        //    foreach (var rowItem in allRowsDict)
        //    {
        //            orden++;
        //            //Validar 1 x 1
        //    }
        //}
        public string RegistrarExamenAnalista(string idOrden, string idOdenExamen, string idExamen, int idTipoMuestra, int idUsuario)
        {
            int i = 0;
            string retorno = "";
            using (var resultadosDal = new ResultadosDal())
            {
                i = resultadosDal.RegistrarExamenAnalista(idOrden, idOdenExamen, idExamen, idTipoMuestra, idUsuario);
            }
            if (i == 0)
            {
                retorno = "Error, no se guardó correctamente.";
            }
            else { retorno = "Registro actualizado correctamene."; }
            return retorno;
        }
        public string ActualizarNroColonias(string idOrdenExamen, string nroColonias, int idUsuario)
        {
            int i = 0;
            string retorno = "";
            using (var resultadosDal = new ResultadosDal())
            {
                i = resultadosDal.ActualizarNroColonias(idOrdenExamen, nroColonias, idUsuario);
            }
            if (i == 0)
            {
                retorno = "Error, no se guardó correctamente.";
            }
            else { retorno = "Registro actualizado correctamene."; }

            return retorno;
        }
        public int RegistrarTramaAuditoria(TramaLog oTramaLog)
        {
            try
            {
                using (var oTrama = new ResultadosDal())
                {
                    return oTrama.RegistrarTramaAuditoria(oTramaLog);
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
        public ResultadoPacienteTBC ResultadoPacienteSIGTB(Guid idOrdenExamen)
        {
            var resultado = new ResultadoPacienteTBC();
            try
            {
                using (var dal = new ResultadosDal())
                {
                    var ListaTotal = dal.ResultadoPacienteSIGTB(idOrdenExamen);
                    var xmuestraPaciente = new ResultadoPacienteTBC();
                    if (ListaTotal.Count() > 0)
                    {
                        //ListaTotal.Where(o => o.estado_examen == "03").GroupBy(l => l.nombre_metodo).Select(l => l).ToList().ForEach(x =>
                        ListaTotal.GroupBy(l => l.nombre_metodo).Select(l => l).ToList().ForEach(x =>
                        {

                            xmuestraPaciente.estado_solicitud = "06";

                            var ls = new List<datoResultado>();
                            foreach (var data in x)
                            {
                                if (x.Count() == 1)
                                {
                                    ls.Add(new datoResultado { codigo = data.codigo, descripcion = data.descripcion, resultado = data.resultado });
                                }
                                else
                                {
                                    if (!string.IsNullOrEmpty(data.descripcion))
                                    {
                                        if (data.codigo.Length < 8)
                                        {
                                            ls.Add(new datoResultado { codigo = data.codigo, descripcion = data.descripcion, resultado = data.resultado });
                                        }
                                    }
                                }
                            }
                            var dato = ListaTotal.Where(a => a.nombre_metodo == x.Key).First();

                            //Encriptacion de Datos personales
                            //Inicio
                            string base64Key = "fi36EStzSyKQ2Sybz/qhfHm/FJDEalt+IzP8rr//cJU=";
                            var crypto = new Util(base64Key);

                            xmuestraPaciente.nroDocumento = crypto.Encrypt(dato.paciente.NroDocumento);
                            xmuestraPaciente.nombres = crypto.Encrypt(dato.paciente.Nombres);
                            xmuestraPaciente.apellidoPaterno = crypto.Encrypt(dato.paciente.ApellidoPaterno);
                            xmuestraPaciente.apellidoMaterno = crypto.Encrypt(dato.paciente.ApellidoMaterno);
                            xmuestraPaciente.fechaNacimiento = crypto.Encrypt(dato.paciente.NroDocumento);
                            //Fin

                            xmuestraPaciente.codigo_prueba_resultado = dato.codigoOrden;
                            xmuestraPaciente.uuid = dato.uuid;
                            xmuestraPaciente.lista_prueba_muestra.Add(new PacienteMuestraTBC
                            {
                                codigo_establecimiento_procesador = dato.codigo_establecimiento,
                                nombre_establecimiento_procesador = dato.nombre_establecimiento,
                                codigo_establecimiento_origen = dato.codigo_establecimiento_origen,
                                nombre_establecimiento_origen = dato.nombre_establecimiento_origen,
                                nombre_componente = dato.componente,
                                nombre_tipo_muestra_secundaria = dato.nombre_tipo_muestra_secundaria,
                                codigo_tipo_muestra = dato.codigo_tipo_muestra,
                                nombre_tipo_muestra = dato.nombre_tipo_muestra,
                                codigo_muestra = dato.codigo_muestra,
                                fecha_muestra = dato.fecha_muestra,
                                estado_muestra = dato.estado_muestra,
                                decripcion_rechazo_muestra = dato.decripcion_rechazo_muestra,
                                fecha_rechazo_muestra = dato.fecha_rechazo_muestra,
                                nombre_examen = dato.nombre_metodo,
                                codigo_tipo_examen = dato.codigo_tipo_examen,
                                estado_examen = dato.estado_examen,
                                fecha_resultado = dato.estado_examen == "03" ? dato.fecha_resultado : "",
                                lista_resultado = dato.estado_examen == "03" ? ls : null
                            });
                        });
                        return xmuestraPaciente;
                    }
                    else
                    {
                        resultado.validacion = new Error { descripcion = "El paciente no cuenta con muestras registradas.", codigoerror = 1 };
                    }

                }
            }
            catch (Exception ex)
            {
                resultado.validacion = new Error { descripcion = ex.StackTrace, codigoerror = 500 };
                return resultado;
            }
            return resultado;
        }

        public void ActualizarTramaAuditoria(TramaLog oTramaLog)
        {
            try
            {
                using (var oTrama = new ResultadosDal())
                {
                    oTrama.ActualizarTramaAuditoria(oTramaLog);
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
        public void RegistrarTramaError(TramaErrorExecption oTramaException)
        {
            try
            {
                using (var oTrama = new ResultadosDal())
                {
                    oTrama.RegistrarTramaError(oTramaException);
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }

        public ResultadoGeneralDPVIH ResultadoPacienteDPVIH(Guid idOrdenExamen)
        {
            var resultado = new ResultadoGeneralDPVIH();
                    var xmuestraPaciente = new ResultadoPacienteVIH();
            try
            {
                using (var dal = new ResultadosDal())
                {
                    var ListaTotal = dal.ResultadoPacienteDPVIH(idOrdenExamen);
                    if (ListaTotal.Count() > 0)
                    {
                        ListaTotal.ForEach(x =>
                        {
                            //Culimnar con el json....
                            var ls = new List<datoResultadoVIH>();
                            var paciente = new PacienteResultado()
                            {
                                uuid = x.uuid,
                                grupoPoblacional = "",
                                fechaDefuncion = "",
                                etnia = x.etnia
                            };
                            if (!string.IsNullOrWhiteSpace(x.Resultado))                            
                                ls.Add(new datoResultadoVIH() { codigo = "resultado_general", valor = x.Resultado });
                            if (!string.IsNullOrWhiteSpace(x.cd3))
                                ls.Add(new datoResultadoVIH() { codigo = "cd3", valor = x.cd3 });
                            if (!string.IsNullOrWhiteSpace(x.cd4))
                                ls.Add(new datoResultadoVIH() { codigo = "cd4", valor = x.cd4 });
                            if (!string.IsNullOrWhiteSpace(x.cd8))
                                ls.Add(new datoResultadoVIH() { codigo = "cd8", valor = x.cd8 });
                            if (!string.IsNullOrWhiteSpace(x.loga))
                                ls.Add(new datoResultadoVIH() { codigo = "log", valor = x.loga });
                            if (!string.IsNullOrWhiteSpace(x.copias_arn))
                                ls.Add(new datoResultadoVIH() { codigo = "carga_arn", valor = x.copias_arn });
                            if (!string.IsNullOrWhiteSpace(x.cd4_cd3))
                                ls.Add(new datoResultadoVIH() { codigo = "cd4_cd3", valor = x.cd4_cd3 });
                            if (!string.IsNullOrWhiteSpace(x.cd4_cd8))
                                ls.Add(new datoResultadoVIH() { codigo = "cd4_cd8", valor = x.cd4_cd8 });
                            if (!string.IsNullOrWhiteSpace(x.cd8_cd3))
                                ls.Add(new datoResultadoVIH() { codigo = "cd8_cd3", valor = x.cd8_cd3 });
                            if (!string.IsNullOrWhiteSpace(x.UnidadesInternacionales))
                                ls.Add(new datoResultadoVIH() { codigo = "unidades internacionales", valor = x.UnidadesInternacionales });

                            xmuestraPaciente.paciente = paciente;

                            xmuestraPaciente.resultadoExamen.Add(new PacienteMuestraVIH
                            {
                                codigoMuestra = x.codificacion,
                                codigOrden = x.codigoOrden,
                                fechaObtencion = x.fechaObtencion,
                                idExamen = x.idExamen,
                                descripcionExamen = x.nombreExamen,
                                codigoUnicoEessDestino = x.EESSDestino,
                                codigoUnicoEessOrigen = x.EESSOrigen,
                                fechaResultado = x.fechaResultado,
                                resultado = ls
                            });
                        });
                        resultado.pacienteResultados.Add(xmuestraPaciente);

                        return resultado;
                    }
                    else
                    {
                        resultado.validacion = new Error { descripcion = "El paciente no cuenta con muestras registradas.", codigoerror = 1 };
                    }

                }
            }
            catch (Exception ex)
            {
                resultado.validacion = new Error { descripcion = ex.StackTrace, codigoerror = 500 };
                return resultado;
            }
            return resultado;
        }

        public EnvioDataDengueCDC ResultadoDatoNotiwebNetlab(Guid idOrdenExamen)
        {
            EnvioDataDengueCDC EnvioDataDengueCDC = null;
            try
            {
                using (var dal = new ResultadosDal())
                {
                    EnvioDataDengueCDC = dal.ResultadoDatoNotiwebNetlab(idOrdenExamen);
                }
            }
            catch (Exception ex)
            {
                new Error { descripcion = ex.StackTrace, codigoerror = 400 };
            }
            return EnvioDataDengueCDC;
        }
        public void UpdateEstadoInteroperabilidad(string codigo_cdc)
        {
            using (var dal = new ResultadosDal())
            {
                dal.UpdateEstadoInteroperabilidad(codigo_cdc);
            }
        }
        public void UpdateCodigoCDCInteriperabilidad(string codigo_cdc, string codigo_INS)
        {
            using (var dal = new ResultadosDal())
            {
                dal.UpdateCodigoCDCInteriperabilidad(codigo_cdc, codigo_INS);
            }
        }

        public DatoNotiwebNetlab GetDatoNotiwebNetlabs(RecepcionCdc recepcionCdc)
        {
            using (var dal = new ResultadosDal())
            {
                return dal.GetDatoNotiwebNetlabs(recepcionCdc);
            }
        }
        public void RegistroDatoNotiwebNetlab(DatoNotiwebNetlab dato)
        {
            using (var dal = new ResultadosDal())
            {
                dal.RegistroDatoNotiwebNetlab(dato);
            }
        }

        public DatoClinicoNotiwebNetlab ConsultaDatoClinico(string codigoOrden)
        {
            DatoClinicoNotiwebNetlab datoClinicoNotiwebNetlab = null;
            //try
            //{
            //    using (var dal = new ResultadosDal())
            //    {
            //        datoClinicoNotiwebNetlab = dal.ConsultaDatoClinicoNotiwebNetlab(codigoOrden);
            //    }
            //}
            //catch (Exception ex)
            //{
            //    new Error { descripcion = ex.StackTrace, codigoerror = 400 };
            //}
            return datoClinicoNotiwebNetlab;

        }
        public void RegistroDatoNotiwebNetlab2(DatoNotiwebNetlab dato)
        {
            using (var dal = new ResultadosDal())
            {
                dal.RegistroDatoNotiwebNetlab2(dato);
            }
        }
    }
}
