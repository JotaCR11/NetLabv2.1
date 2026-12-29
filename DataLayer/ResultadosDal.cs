using DataLayer.DalConverter;
using Framework.DAL;
using Framework.DAL.Settings.Implementations;
using Model;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.Odbc;
using System.Linq;
using System.Threading.Tasks;

namespace DataLayer
{
    public class ResultadosDal : DaoBase
    {

        public ResultadosDal(IDalSettings settings) : base(settings)
        {
        }

        public ResultadosDal() : this(new NetlabSettings())
        {
        }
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
            var objCommand = GetSqlCommand("pNLS_ValidarResultados");
            InputParameterAdd.Guid(objCommand, "idOrden", idOrden);
            InputParameterAdd.Varchar(objCommand, "idOrdenExamen", idOrdenExamen);
            InputParameterAdd.Int(objCommand, "IdLaboratorioUsuario", idLaboratorioUsuario);
            InputParameterAdd.Int(objCommand, "IdUsuario", idusuario);
            var dataSet = ExecuteDataSet(objCommand);

            var ordenDataTable = dataSet.Tables[0];
            var resultadosDataTable = dataSet.Tables[1];
            //var histPaciente = dataSet.Tables[2];

            #region Orden

            Orden orden = null;

            if (ordenDataTable.Rows.Count > 0)
            {
                var row = ordenDataTable.Rows[0];

                orden = new Orden
                {
                    codigoOrden = Converter.GetString(row, "codigoOrden"),
                    Paciente = new Paciente
                    {
                        NroDocumento = Converter.GetString(row, "paciente_nrodocumento"),
                        tipoDocumen = Converter.GetString(row, "TipoDocumen"),
                        Nombres = Converter.GetString(row, "paciente_nombres"),
                        FechaNacimiento = Converter.GetDateTime(row, "paciente_fechNac"),
                        edadPaciente = Converter.GetString(row, "Edad"),
                        codificacion = Converter.GetInt(row, "paciente_codificacion"),
                        TipoDocumento = Converter.GetInt(row, "tipoDocumento")
                    },
                    Proyecto = new Proyecto
                    {
                        Nombre = Converter.GetString(row, "proyecto_nombre"),
                        IdProyecto = Converter.GetInt(row, "proyecto_idProyecto")
                    },
                    establecimiento = new Establecimiento
                    {
                        Nombre = Converter.GetString(row, "establecimiento_nombre"),
                        IdEstablecimiento = Converter.GetInt(row, "idEstablecimiento")
                    },
                    idEstablecimiento = Converter.GetInt(row, "idEstablecimiento"),
                    nroOficio = Converter.GetString(row, "nroOficio"),
                    observacion = Converter.GetString(row, "observacion"),
                    estatus = Converter.GetInt(row, "estatus"),
                    idOrden = idOrden,
                    fechaSolicitud = Converter.GetDateTime(row, "fechaSolicitud")
                };
            }

            #endregion

            #region Resultados

            if (orden != null)
                orden.resultadosList = ResultadosConvertTo.ListResultados(resultadosDataTable);

            #endregion

            //#region Paciente
            //List<Paciente> listaPaciente = new List<Paciente>();

            //if (histPaciente.Rows.Count == 0) 
            //    return null;

            //listaPaciente = (from DataRow row in histPaciente.Rows
            //                 select new Paciente
            //                 {
            //                     Enfermedad = Converter.GetString(row, "Enfermedad"),
            //                     FechaObtencion = Converter.GetDateTime(row, "FechaObtencion"),
            //                     FechaValidacion = Converter.GetString(row, "FechaValidado"),
            //                     Examen = Converter.GetString(row, "Examen"),
            //                     Componente = Converter.GetString(row, "Componente"),
            //                     Resultado = Converter.GetString(row, "Resultado"),
            //                     EESSOrigen = Converter.GetString(row, "EstablecimientoOrigen"),
            //                     EstadoResultado = Converter.GetString(row, "EstatusResultado")
            //                 }).ToList();
            //orden.listPaciente = listaPaciente.ToList();
            //#endregion

            return orden;
        }
        /// Descripción: Obtiene informacion del solicitante de la Orden y paciente.
        /// Author: Marcos Mejia.
        /// Fecha Creacion: 30/04/2018
        public EnvioAlerta GetDatosCorreo(string idOrdenExamen)
        {
            var objCommand = GetSqlCommand("pNLS_ObtenerDatosCorreo");
            InputParameterAdd.Varchar(objCommand, "idOrdenExamen", idOrdenExamen);
            DataTable dataTable = Execute(objCommand);
            var datos = new EnvioAlerta();
            if (dataTable != null)
            {
                foreach (DataRow row in dataTable.Rows)
                {
                    datos.Solicitante = Converter.GetString(row, "solicitante");
                    datos.CorreoSolicitante = Converter.GetString(row, "correo");
                    datos.CelularSolicitante = Converter.GetString(row, "Telefono");
                    datos.Paciente = Converter.GetString(row, "paciente");
                    datos.CorreoPaciente = Converter.GetString(row, "correoElectronico");
                    datos.CelularPaciente = Converter.GetString(row, "Celular1");
                    datos.CodigoOrden = Converter.GetString(row, "codigoOrden");
                    datos.Resultado = Converter.GetString(row, "Resultado");
                    datos.Envio = Converter.GetInt(row, "EnvioSMS");
                }
            }
            return datos;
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
        public void UpdateResultado(Guid idOrdenExamen, string comentario, int esConforme, int idUsuario, string OcultaResultado)
        {
            var objCommand = GetSqlCommand("pNLU_ResultadosValidados");
            InputParameterAdd.Guid(objCommand, "idOrdenExamen", idOrdenExamen);
            InputParameterAdd.Varchar(objCommand, "comentario", comentario);
            InputParameterAdd.Int(objCommand, "esConforme", esConforme);
            InputParameterAdd.Int(objCommand, "idUsuario", idUsuario);
            InputParameterAdd.Varchar(objCommand, "OcultaResultado", OcultaResultado);
            //InputParameterAdd.DateTime(objCommand, "fechavalidado", fechavalidacion);
            ExecuteNonQuery(objCommand);
        }

        public string UpdateResultadoPruebaRapida(Guid idOrdenExamen, string comentario, int esConforme, int idUsuario)
        {
            string result = string.Empty;
            var objCommand = GetSqlCommand("pNLU_ResultadosValidados");
            InputParameterAdd.Guid(objCommand, "idOrdenExamen", idOrdenExamen);
            InputParameterAdd.Varchar(objCommand, "comentario", comentario);
            InputParameterAdd.Int(objCommand, "esConforme", esConforme);
            InputParameterAdd.Int(objCommand, "idUsuario", idUsuario);
            DataTable dataTable = Execute(objCommand);
            foreach (DataRow item in dataTable.Rows)
            {
                result = Converter.GetString(item, "idLaboratorioDestino");
            }

            return result;
        }

        public void EnvioSMS(string phone, string message, int tipo)
        {
            var objCommand = GetSqlCommand("pNLI_RegistrarEnvioSms");
            InputParameterAdd.Char(objCommand, "numero", phone);
            InputParameterAdd.Varchar(objCommand, "mensaje", message);
            InputParameterAdd.Int(objCommand, "tipoUsuario", tipo);
            ExecuteNonQuery(objCommand);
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
            var objCommand = GetSqlCommand("pNLS_OrdenAnalitoResultadobyCodigoOrden");
            InputParameterAdd.Varchar(objCommand, "codigoOrden", codigoOrden);
            InputParameterAdd.Varchar(objCommand, "muestra", muestra);
            InputParameterAdd.Varchar(objCommand, "TipoMuestra", TipoMuestra);
            InputParameterAdd.Int(objCommand, "idEstablecimientoDestino", idEstablecimientoDestino);
            InputParameterAdd.Varchar(objCommand, "NombreExamen", NombreExamen);

            var dataSet = ExecuteDataSet(objCommand);

            var ordenDataTable = dataSet.Tables[0];
            //var resultadosDataTable = dataSet.Tables[1];

            ResultAnalito ResultAnalito = null;

            if (ordenDataTable.Rows.Count > 0)
            {
                var row = ordenDataTable.Rows[0];
                ResultAnalito = new ResultAnalito
                {
                    IdAnalito = Converter.GetGuid(row, "idAnalito"),
                    IdOrdenExamen = Converter.GetGuid(row, "idOrdenExamen"),
                    IdOrdenResultadoAnalito = Converter.GetGuid(row, "IdOrdenResultadoAnalito"),
                    Metodos = new DetalleAnalitoDal().GetAnalitosbyIdAnalito(Converter.GetGuid(row, "idAnalito"), Converter.GetGuid(row, "IdOrdenResultadoAnalito"), Converter.GetGuid(row, "idOrdenExamen"))
                };
            }
            return ResultAnalito;
        }

        public String AddExamenAnalistaPlantilla(Guid idOrden, int idEstablecimiento, int idUsuario, int idplantilla)
        {
            string result = string.Empty;
            var objCommand = GetSqlCommand("pNLI_AddExamenAnalistaPlantilla");
            InputParameterAdd.Guid(objCommand, "idOrden", idOrden);
            InputParameterAdd.Int(objCommand, "idEstablecimiento", idEstablecimiento);
            InputParameterAdd.Int(objCommand, "idLaboratorio", idEstablecimiento);
            InputParameterAdd.Int(objCommand, "idPlantilla", idplantilla);
            InputParameterAdd.Int(objCommand, "idUsuario", idUsuario);
            DataTable dataTable = Execute(objCommand);

            foreach (DataRow item in dataTable.Rows)
            {
                result = Converter.GetString(item, "Resultado");
            }

            return result;
        }
        public string RecepcionarCodigoMuestra(string muestraCodificacion, int idestablecimiento, int idUsuario, string UsuarioRom, string nroSolicitud)
        {
            string result = string.Empty;
            var objCommand = GetSqlCommand("pNLU_OrdenMuestraRecepcionResultadoMasivo");
            InputParameterAdd.Varchar(objCommand, "codificacion", muestraCodificacion);
            InputParameterAdd.Varchar(objCommand, "solicitud", nroSolicitud);
            InputParameterAdd.Int(objCommand, "idEstablecimiento", idestablecimiento);
            InputParameterAdd.Int(objCommand, "idUsuario", idUsuario);
            InputParameterAdd.Varchar(objCommand, "UsuarioRom", UsuarioRom);
            return objCommand.ExecuteScalar().ToString();
        }
        public string ValidarCodigoMuestra(string muestraCodificacion, int idestablecimiento, int idUsuario, string metodoKit)
        {
            string result = string.Empty;
            var objCommand = GetSqlCommand("pNLU_OrdenMuestraRecepcionValidarMasivo");
            InputParameterAdd.Varchar(objCommand, "codificacion", muestraCodificacion);
            InputParameterAdd.Int(objCommand, "idEstablecimiento", idestablecimiento);
            InputParameterAdd.Int(objCommand, "idUsuario", idUsuario);
            InputParameterAdd.Char(objCommand, "metodoKit", metodoKit);
            OutputParameterAdd.Varchar(objCommand, "Resultado", 1250);
            ExecuteNonQuery(objCommand);
            return (string)objCommand.Parameters["@Resultado"].Value;
        }
        public string RecepcionarValidarCodigoMuestra(string muestraCodificacion, int idestablecimiento, int idUsuario, string metodoKit)
        {
            string result = string.Empty;
            var objCommand = GetSqlCommand("pNLU_OrdenMuestraRecepcionyValidacionMasivo");
            InputParameterAdd.Varchar(objCommand, "codificacion", muestraCodificacion);
            InputParameterAdd.Int(objCommand, "idEstablecimiento", idestablecimiento);
            InputParameterAdd.Int(objCommand, "idUsuario", idUsuario);
            InputParameterAdd.Char(objCommand, "metodoKit", metodoKit);
            OutputParameterAdd.Varchar(objCommand, "Resultado", 250);
            ExecuteNonQuery(objCommand);
            return (string)objCommand.Parameters["@Resultado"].Value;
        }

        public ResultAnalito getOrdenAnalitoResultadobyCodigoExamen(string codigoExamenNetLab, string idExamen)
        {
            var objCommand = GetSqlCommand("pNLS_TramaOrdenAnalitoResultadobyCodigoExamen");
            InputParameterAdd.Varchar(objCommand, "codigoExamen", codigoExamenNetLab);
            InputParameterAdd.Varchar(objCommand, "idExamen", idExamen);

            var dataSet = ExecuteDataSet(objCommand);

            var ordenDataTable = dataSet.Tables[0];
            //var resultadosDataTable = dataSet.Tables[1];

            ResultAnalito ResultAnalito = null;

            if (ordenDataTable.Rows.Count > 0)
            {
                var row = ordenDataTable.Rows[0];
                ResultAnalito = new ResultAnalito
                {
                    Resultado = Converter.GetString(row, "resultado"),
                    IdAnalito = Converter.GetGuid(row, "idAnalito"),
                    estatusE = Converter.GetInt(row, "estatusE"),
                    IdOrdenExamen = Converter.GetGuid(row, "idOrdenExamen"),
                    IdOrdenResultadoAnalito = Converter.GetGuid(row, "IdOrdenResultadoAnalito"),
                    Metodos = new DetalleAnalitoDal().GetAnalitosbyIdAnalito(Converter.GetGuid(row, "idAnalito"), Converter.GetGuid(row, "IdOrdenResultadoAnalito"), Converter.GetGuid(row, "idOrdenExamen"))
                };
            }
            return ResultAnalito;
        }

        public ResultadoCovidPaciente ObtenerResultadoCovidPorOrden(Guid idOrden)
        {
            var objCommand = GetSqlCommand("pNLS_CovidResultadobyCodigoOrden");
            InputParameterAdd.Guid(objCommand, "idOrden", idOrden);
            DataTable dataTable = Execute(objCommand);
            var resultado = new ResultadoCovidPaciente();
            if (dataTable != null)
            {
                foreach (DataRow row in dataTable.Rows)
                {
                    resultado = new ResultadoCovidPaciente
                    {
                        ape_materno = this.ObtenerDatosSinEspacios(row, "ape_materno"),
                        ape_paterno = this.ObtenerDatosSinEspacios(row, "ape_paterno"),
                        des_departamento = this.ObtenerDatosSinEspacios(row, "des_departamento"),
                        des_distrito = this.ObtenerDatosSinEspacios(row, "des_distrito"),
                        des_provincia = this.ObtenerDatosSinEspacios(row, "des_provincia"),
                        direccion = this.ObtenerDatosSinEspacios(row, "direccion"),
                        email = this.ObtenerDatosSinEspacios(row, "email"),
                        fec_coleccion = this.ObtenerDatosSinEspacios(row, "fec_colecciOn"),
                        fec_validacion = this.ObtenerDatosSinEspacios(row, "fec_validacion"),
                        hor_coleccion = this.ObtenerDatosSinEspacios(row, "hor_coleccion"),
                        //idUbigeoActual = this.ObtenerDatosSinEspacios(row, "idUbigeoActual"),
                        nombres = this.ObtenerDatosSinEspacios(row, "nombres"),
                        nro_celular = this.ObtenerDatosSinEspacios(row, "nro_celular"),
                        nro_documento = this.ObtenerDatosSinEspacios(row, "nro_documento"),
                        rest_prueba = this.ObtenerDatosSinEspacios(row, "rest_prueba"),
                        tip_documento = this.ObtenerDatosSinEspacios(row, "tip_documento"),
                        ubigeo = this.ObtenerDatosSinEspacios(row, "ubigeo"),
                        tip_prueba = this.ObtenerDatosSinEspacios(row, "tip_prueba")
                    };
                }
            }

            return resultado;
        }

        public void InsertarResultadoCovidFallido(ResultadoCovidPaciente datos, int idUsuario, string motivofalla)
        {
            var objCommand = GetSqlCommand("pNLI_InsertarRegistroCovidFallido");
            InputParameterAdd.Varchar(objCommand, "tip_documento", datos.tip_documento);
            InputParameterAdd.Varchar(objCommand, "nro_documento", datos.nro_documento);
            InputParameterAdd.Varchar(objCommand, "nombres", datos.nombres);
            InputParameterAdd.Varchar(objCommand, "ape_paterno", datos.ape_paterno);
            InputParameterAdd.Varchar(objCommand, "ape_materno", datos.ape_materno);
            InputParameterAdd.Varchar(objCommand, "nro_celular", datos.nro_celular);
            InputParameterAdd.Varchar(objCommand, "email", datos.email);
            InputParameterAdd.Varchar(objCommand, "ubigeo", datos.ubigeo);
            //InputParameterAdd.Varchar(objCommand, "idUbigeoActual", datos.idUbigeoActual);
            InputParameterAdd.Varchar(objCommand, "des_departamento", datos.des_departamento);
            InputParameterAdd.Varchar(objCommand, "des_provincia", datos.des_provincia);
            InputParameterAdd.Varchar(objCommand, "des_distrito", datos.des_distrito);
            InputParameterAdd.Varchar(objCommand, "direccion", datos.direccion);
            InputParameterAdd.Varchar(objCommand, "fec_colección", datos.fec_coleccion);
            InputParameterAdd.Varchar(objCommand, "hor_coleccion", datos.hor_coleccion);
            InputParameterAdd.Varchar(objCommand, "fec_validacion", datos.fec_validacion);
            InputParameterAdd.Varchar(objCommand, "rest_prueba", datos.rest_prueba);
            InputParameterAdd.Int(objCommand, "idUsuarioRegistro", idUsuario);
            InputParameterAdd.Varchar(objCommand, "motivofalla", motivofalla);
            DataTable dataTable = Execute(objCommand);
        }

        private string ObtenerDatosSinEspacios(DataRow row, string columna)
        {
            return string.IsNullOrWhiteSpace(Converter.GetString(row, columna)) ? string.Empty : Converter.GetString(row, columna).Trim();
        }

        public ResultadoCovidPaciente ObtenerResultadoCovidPorOrdenExamen(Guid idOrdenExamen)
        {
            var objCommand = GetSqlCommand("pNLS_CovidResultadobyCodigoOrdenExamen");
            InputParameterAdd.Guid(objCommand, "idOrdenExamen", idOrdenExamen);
            DataTable dataTable = Execute(objCommand);
            var resultado = new ResultadoCovidPaciente();
            if (dataTable != null)
            {
                foreach (DataRow row in dataTable.Rows)
                {
                    resultado = new ResultadoCovidPaciente
                    {
                        ape_materno = this.ObtenerDatosSinEspacios(row, "ape_materno"),
                        ape_paterno = this.ObtenerDatosSinEspacios(row, "ape_paterno"),
                        des_departamento = this.ObtenerDatosSinEspacios(row, "des_departamento"),
                        des_distrito = this.ObtenerDatosSinEspacios(row, "des_distrito"),
                        des_provincia = this.ObtenerDatosSinEspacios(row, "des_provincia"),
                        direccion = this.ObtenerDatosSinEspacios(row, "direccion"),
                        email = this.ObtenerDatosSinEspacios(row, "email"),
                        fec_coleccion = this.ObtenerDatosSinEspacios(row, "fec_colecciOn"),
                        fec_validacion = this.ObtenerDatosSinEspacios(row, "fec_validacion"),
                        hor_coleccion = this.ObtenerDatosSinEspacios(row, "hor_coleccion"),
                        //idUbigeoActual = this.ObtenerDatosSinEspacios(row, "idUbigeoActual"),
                        nombres = this.ObtenerDatosSinEspacios(row, "nombres"),
                        nro_celular = this.ObtenerDatosSinEspacios(row, "nro_celular"),
                        nro_documento = this.ObtenerDatosSinEspacios(row, "nro_documento"),
                        rest_prueba = this.ObtenerDatosSinEspacios(row, "rest_prueba"),
                        tip_documento = this.ObtenerDatosSinEspacios(row, "tip_documento"),
                        ubigeo = this.ObtenerDatosSinEspacios(row, "ubigeo"),
                        tip_prueba = this.ObtenerDatosSinEspacios(row, "tip_prueba")
                    };
                }
            }

            return resultado;
        }
        public List<Protocolo> ValidaCodigoLinealProtocolo(string codigoMuestra)
        {
            var objCommand = GetSqlCommand("pNLS_ValidaCodigoLinealProtocolo");
            InputParameterAdd.Varchar(objCommand, "codigoLineal", codigoMuestra);
            DataTable dataTable = Execute(objCommand);
            var lstresultado = new List<Protocolo>();
            if (dataTable != null)
            {
                foreach (DataRow row in dataTable.Rows)
                {
                    var protocolo = new Protocolo
                    {
                        nroSecuencia = Converter.GetInt(row, "nroSecuencia"),
                        codigoMuestra = Converter.GetString(row, "CodigoLineal"),
                        muestra_sin_recepcionar = Converter.GetString(row, "muestra_sin_recepcionar"),
                        muestra_con_resultado = Converter.GetString(row, "muestra_con_resultado")
                    };
                    lstresultado.Add(protocolo);
                }
            }

            return lstresultado;
        }
        public string RegistraCodigoLinealProtocoloMASED(Protocolo oProtocolo, int idUsuario)
        {
            string result = "";
            var objCommand = GetSqlCommand("pNLI_CodigoLinealProtocoloMASED");
            InputParameterAdd.Varchar(objCommand, "codigoLineal", oProtocolo.codigoMuestra);
            InputParameterAdd.Varchar(objCommand, "nroProtocolo", oProtocolo.nroProtocolo);
            InputParameterAdd.Int(objCommand, "tipoMetodo", int.Parse(oProtocolo.kit));
            InputParameterAdd.Int(objCommand, "idUsuarioRegistro", idUsuario);
            InputParameterAdd.Varchar(objCommand, "observacion", oProtocolo.observacion);
            try
            {
                ExecuteNonQuery(objCommand);
                result = "ok";
            }
            catch (Exception ex)
            {
                result = ex.Message;
            }
            return result;

        }
        public int RegistrarExamenAnalista(string idOrden, string idOdenExamen, string idExamen, int idTipoMuestra, int idUsuario)
        {
            int val = 0;
            try
            {
                var objCommand = GetSqlCommand("pNLI_CompletarRegistroExamen");
                InputParameterAdd.Guid(objCommand, "idOrden", Guid.Parse(idOrden));
                InputParameterAdd.Guid(objCommand, "idOrdenExamen", Guid.Parse(idOdenExamen));
                InputParameterAdd.Int(objCommand, "idTipoMuestra", idTipoMuestra);
                InputParameterAdd.Guid(objCommand, "idExamen", Guid.Parse(idExamen));
                InputParameterAdd.Int(objCommand, "idUsuario", idUsuario);
                ExecuteNonQuery(objCommand);
                val = 1;
            }
            catch (Exception ex)
            {
                val = 0;
            }

            return val;
        }
        public int ActualizarNroColonias(string idOrdenExamen, string nroColonias, int idUsuario)
        {
            int val = 0;
            try
            {
                var objCommand = GetSqlCommand("pNLI_OrdenExamenColonias");
                InputParameterAdd.Int(objCommand, "nroColonias", Int16.Parse(nroColonias));
                InputParameterAdd.Guid(objCommand, "idOrdenExamen", Guid.Parse(idOrdenExamen));
                InputParameterAdd.Int(objCommand, "idUsuario", idUsuario);
                ExecuteNonQuery(objCommand);
                val = 1;
            }
            catch (Exception ex)
            {
                val = 0;
            }

            return val;
        }
        public int RegistrarTramaAuditoria(TramaLog oTramaLog)
        {
            try
            {
                var objCommand = GetSqlCommand("pNLS_ITrama");
                InputParameterAdd.Int(objCommand, "IdEstadoTrama", oTramaLog.IdEstadoTrama);
                InputParameterAdd.Int(objCommand, "IdEnfermedadTrama", oTramaLog.IdEnfermedadTrama);
                InputParameterAdd.Int(objCommand, "IdOrigenTrama", oTramaLog.IdOrigenTrama);
                InputParameterAdd.Varchar(objCommand, "CodigoOrden", oTramaLog.CodigoOrden);
                InputParameterAdd.Varchar(objCommand, "Trama", oTramaLog.Trama);
                InputParameterAdd.Varchar(objCommand, "num_solicitud", oTramaLog.Num_solicitud);
                OutputParameterAdd.Int(objCommand, "IdTrama");

                ExecuteNonQuery(objCommand);

                return (int)objCommand.Parameters["@IdTrama"].Value;
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
        public void ActualizarTramaAuditoria(TramaLog oTramaLog)
        {
            try
            {
                var objCommand = GetSqlCommand("pNLS_UTrama");
                InputParameterAdd.Int(objCommand, "IdEstadoTrama", oTramaLog.IdEstadoTrama);
                InputParameterAdd.Int(objCommand, "IdTrama", oTramaLog.IdTrama);
                InputParameterAdd.Varchar(objCommand, "NroDocSolicitante", oTramaLog.num_doc_solicitante);
                InputParameterAdd.Guid(objCommand, "IdPaciente", oTramaLog.IdPaciente);
                InputParameterAdd.Varchar(objCommand, "CodigoOrden", oTramaLog.CodigoOrden == null ? "0" : oTramaLog.CodigoOrden);
                InputParameterAdd.BigInt(objCommand, "Time", Convert.ToInt64(oTramaLog.Time));
                ExecuteNonQuery(objCommand);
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
                var objCommand = GetSqlCommand("pNLS_ITramaLog");
                InputParameterAdd.Int(objCommand, "IdTrama", oTramaException.IdTrama);
                InputParameterAdd.Int(objCommand, "IdError", oTramaException.IdError);
                InputParameterAdd.Varchar(objCommand, "TipoExcepcion", oTramaException.TipoExecption);
                InputParameterAdd.Varchar(objCommand, "MensajeExcepcion", oTramaException.MensajeExcepcion);
                InputParameterAdd.Varchar(objCommand, "StackTrace", oTramaException.StackTrace);
                ExecuteNonQuery(objCommand);
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
        public List<PacienteMuestraTBCtotal> ResultadoPacienteSIGTB(Guid idOrdenExamen)
        {
            var list = new List<PacienteMuestraTBCtotal>();
            var paciente = new Paciente();
            var objCommand = GetSqlCommand("Interoperabilidad.InterfazSIGTB_OrdenExamen");
            InputParameterAdd.Guid(objCommand, "idOrdenExamen", idOrdenExamen);
            var ds = ExecuteDataSet(objCommand);
            DataTable dataPaciente = ds.Tables[0];
            DataTable dataResultados = ds.Tables[1];

            foreach (DataRow item in dataPaciente.Rows)
            {
                paciente.NroDocumento = Converter.GetString(item, "nroDocumento");
                paciente.Nombres = Converter.GetString(item, "nombres");
                paciente.ApellidoPaterno = Converter.GetString(item, "apellidoPaterno");
                paciente.ApellidoMaterno = Converter.GetString(item, "apellidoMaterno");
                paciente.FechaNacimiento = Converter.GetDateTime(item, "fechaNacimiento");
            }


            foreach (DataRow row in dataResultados.Rows)
            {
                var resultados = new PacienteMuestraTBCtotal()
                {
                    paciente = paciente,
                    codigoOrden = Converter.GetString(row, "codigoOrden"),
                    uuid = Converter.GetString(row, "uuid"),
                    codigo_establecimiento = Converter.GetString(row, "codigo_establecimiento"),
                    nombre_establecimiento = Converter.GetString(row, "Establecimiento"),
                    codigo_establecimiento_origen = Converter.GetString(row, "codigo_establecimiento_origen"),
                    nombre_establecimiento_origen = Converter.GetString(row, "nombre_establecimiento_origen"),
                    
                    codigo_tipo_muestra = Converter.GetString(row, "codigo_tipo_muestra_procesada"),
                    nombre_tipo_muestra_secundaria = Converter.GetString(row, "tipoMuestraSecundaria"),
                    nombre_tipo_muestra = Converter.GetString(row, "nombre_tipo_muestra_procesada"),
                    codigo_muestra = Converter.GetString(row, "codigo_muestra"),
                    fecha_muestra = Converter.GetString(row, "fecha_muestra"),
                    estado_muestra = Converter.GetString(row, "estado_muestra"),
                    decripcion_rechazo_muestra = Converter.GetString(row, "decripcion_rechazo_muestra"),
                    fecha_rechazo_muestra = Converter.GetString(row, "fecha_rechazo_muestra"),
                    nombre_metodo = Converter.GetString(row, "nombre_metodo"),
                    estado_examen = Converter.GetString(row, "estado_examen"),
                    fecha_resultado = Converter.GetString(row, "fechaResultado"),
                    codigo_tipo_examen = Converter.GetString(row, "cpt"),
                    codigo = Converter.GetString(row, "codigo"),
                    descripcion = Converter.GetString(row, "descripcion"),
                    resultado = Converter.GetString(row, "Resultado"),
                    componente = Converter.GetString(row, "Componente")
                };

                list.Add(resultados);
            }
            return list;
        }
        public List<PacienteMuestraVIHtotal> ResultadoPacienteDPVIH(Guid idOrdenExamen)
        {
            var list = new List<PacienteMuestraVIHtotal>();
            var objCommand = GetSqlCommand("Interoperabilidad.ObtenerResultados");
            InputParameterAdd.Guid(objCommand, "idOrdenExamen", idOrdenExamen);

            DataTable dataTable = Execute(objCommand);
            foreach (DataRow row in dataTable.Rows)
            {
                var resultados = new PacienteMuestraVIHtotal()
                {
                    //idOrdenExamen = Converter.GetString(row, "idOrdenExamen"),
                    codigoOrden = Converter.GetString(row, "codigoOrden"),
                    uuid = Converter.GetString(row, "uuid"),
                    etnia = Converter.GetString(row, "etnia"),
                    codificacion = Converter.GetString(row, "codificacion"),
                    idExamen = Converter.GetString(row, "idExamen"),
                    nombreExamen = Converter.GetString(row, "nombreExamen"),
                    EESSOrigen = Converter.GetString(row, "EESSOrigen"),
                    EESSDestino = Converter.GetString(row, "EESSDestino"),
                    fechaResultado = Converter.GetString(row, "fechaResultado"),
                    fechaObtencion = Converter.GetString(row, "fechaObtencion"),
                    cd4 = Converter.GetString(row, "cd4"),
                    cd8 = Converter.GetString(row, "cd8"),
                    cd3 = Converter.GetString(row, "cd3"),
                    cd4_cd8 = Converter.GetString(row, "cd4_cd8"),
                    cd4_cd3 = Converter.GetString(row, "cd4_cd3"),
                    cd8_cd3 = Converter.GetString(row, "cd8_cd3"),
                    copias_arn = Converter.GetString(row, "copias_arn"),
                    loga = Converter.GetString(row, "loga"),
                    UnidadesInternacionales = Converter.GetString(row, "UnidadesInternacionales ARN (UI/mL)"),
                    Resultado = Converter.GetString(row, "Resultado"),
                };

                list.Add(resultados);
            }
            return list;
        }

        public EnvioDataDengueCDC ResultadoDatoNotiwebNetlab(Guid idOrdenExamen)
        {
            DatoNotiwebNetlab datoNotiwebNetlab = null;
            DatoResultadoNotiwebNetlab datoResultadoNotiwebNetlab = null;
            var objCommand = GetSqlCommand("pNLS_ConsultaDataOrdenInteropNotiwebNetlab");
            InputParameterAdd.Guid(objCommand, "idOrdenExamen", idOrdenExamen);
            DataSet dataSet = ExecuteDataSet(objCommand);
            DataTable dataTable = dataSet.Tables[0];
            DataTable LisResultado = dataSet.Tables[1];

            if (dataTable.Rows.Count > 0)
            {
                foreach (DataRow row in dataTable.Rows)
                {
                    datoNotiwebNetlab = new DatoNotiwebNetlab
                    {
                        cod_estab_salud_est = Converter.GetString(row, "cod_estab_salud_est"),
                        cod_tipo_doc_pac = Converter.GetString(row, "cod_tipo_doc_pac"),
                        nro_doc_pac = Converter.GetString(row, "nro_doc_pac"),
                        apepat_pac = Converter.GetString(row, "apepat_pac"),
                        apemat_pac = Converter.GetString(row, "apemat_pac"),
                        nombres_pac = Converter.GetString(row, "nombres_pac"),
                        sexo_pac = Converter.GetString(row, "sexo_pac"),
                        cod_nacionalidad_pac = Converter.GetString(row, "cod_nacionalidad_pac"),
                        cod_etnia_pac = Converter.GetString(row, "cod_etnia_pac"),
                        cod_etniaproc_pac = Converter.GetString(row, "cod_etniaproc_pac"),
                        otroetniaproc_pac = Converter.GetString(row, "otroetniaproc_pac"),
                        hist_clinica_pac = Converter.GetString(row, "hist_clinica_pac"),
                        fecha_hos_pac = Converter.GetString(row, "fecha_hos_pac"),
                        tipo_edad_pac = Converter.GetString(row, "tipo_edad_pac"),
                        edad_pac = Converter.GetString(row, "edad_pac"),
                        cod_pais_dir_pac = Converter.GetString(row, "cod_pais_dir_pac"),
                        ubigeo_dir_pac = Converter.GetString(row, "ubigeo_dir_pac"),
                        cod_procede_pac = Converter.GetString(row, "cod_procede_pac"),
                        tipo_via_pac = Converter.GetString(row, "tipo_via_pac"),
                        num_puerta_pac = Converter.GetString(row, "num_puerta_pac"),
                        agrup_rural_pac = Converter.GetString(row, "agrup_rural_pac"),
                        nombre_agrup_pac = Converter.GetString(row, "nombre_agrup_pac"),
                        num_manzana_pac = Converter.GetString(row, "num_manzana_pac"),
                        num_block_pac = Converter.GetString(row, "num_block_pac"),
                        num_interior_pac = Converter.GetString(row, "num_interior_pac"),
                        num_kilometro_pac = Converter.GetString(row, "num_kilometro_pac"),
                        num_lote_pac = Converter.GetString(row, "num_lote_pac"),
                        referencia_pac = Converter.GetString(row, "referencia_pac"),
                        cod_ubigeo_pac = Converter.GetString(row, "cod_ubigeo_pac"),
                        cod_local_pac = Converter.GetString(row, "cod_local_pac"),
                        cod_diag = Converter.GetString(row, "cod_diag"),
                        cod_tipo_diag = Converter.GetString(row, "cod_tipo_diag"),
                        protegido_diag = Converter.GetString(row, "protegido_diag"),
                        tipo_muestra_diag = Converter.GetString(row, "tipo_muestra_diag"),
                        gestante_diag = Converter.GetString(row, "gestante_diag"),
                        fecha_ini_sint = Converter.GetDateTime(row, "fecha_ini_sint").ToString("yyyy-MM-ddTHH:mm:ss"),
                        fecha_ini_def = Converter.GetDateTime(row, "fecha_ini_def").ToString("yyyy-MM-ddTHH:mm:ss"),
                        cod_dengue_def = Converter.GetString(row, "cod_dengue_def"),
                        fecha_not = Converter.GetDateTime(row, "fecha_not").ToString("yyyy-MM-ddTHH:mm:ss"),
                        codigo_cdc = Converter.GetString(row, "codigo_cdc"),
                        codigo_Extrerno = Converter.GetString(row, "codigo_INS"),
                        codigoOrden = Converter.GetString(row, "codigoOrden")
                    };

                    datoResultadoNotiwebNetlab = new DatoResultadoNotiwebNetlab
                    {
                        codigo_cdc = Converter.GetString(row, "codigo_cdc"),
                        codigo_INS = Converter.GetString(row, "codigo_INS"),
                        CodigoLoinc = Converter.GetString(row, "CodigoLoinc"),
                        Examen = Converter.GetString(row, "Examen"),
                        FechaResultado = Converter.GetDateTime(row, "FechaResultado").ToString("yyyy-MM-ddTHH:mm:ss"),
                        FechaObtencion = Converter.GetDateTime(row, "FechaObtencion").ToString("yyyy-MM-ddTHH:mm:ss"),
                        FechaRecepcionRom = Converter.GetDateTime(row, "FechaRecepcionRom").ToString("yyyy-MM-ddTHH:mm:ss"),
                        TipoMuestra = Converter.GetString(row, "TipoMuestra"),
                        ListaResultado = new List<datoResultadoDengue>()
                    };
                }
                foreach (DataRow row in LisResultado.Rows)
                {
                    datoResultadoNotiwebNetlab.ListaResultado.Add(new datoResultadoDengue
                    {
                        codigo = Converter.GetString(row, "codigo"),
                        valor = Converter.GetString(row, "valor")
                    });
                }
            }
            return new EnvioDataDengueCDC
            {
                datoNotiwebNetlab = datoNotiwebNetlab,
                datoResultadoNotiwebNetlab = datoResultadoNotiwebNetlab
            };
        }

        public void UpdateEstadoInteroperabilidad(string codigo_cdc)
        {
            var objCommand = GetSqlCommand("pNLU_EstadoInteroperabilidadCDC");
            InputParameterAdd.Varchar(objCommand, "codigo_cdc", codigo_cdc);
            ExecuteNonQuery(objCommand);
        }

        public void UpdateCodigoCDCInteriperabilidad(string codigo_cdc, string codigo_INS)
        {
            var objCommand = GetSqlCommand("pNLU_CodigoCDCInteroperabilidadCDC");
            InputParameterAdd.Varchar(objCommand, "codigo_cdc", codigo_cdc);
            InputParameterAdd.Varchar(objCommand, "codigo_INS", codigo_INS);
            ExecuteNonQuery(objCommand);
        }

        public DatoNotiwebNetlab GetDatoNotiwebNetlabs(RecepcionCdc recepcionCdc)
        {
            var DatoNotiwebNetlab = new DatoNotiwebNetlab();
            var objCommand = GetSqlCommand("pNLS_ObtenerDatoNotiwebNetlab");
            InputParameterAdd.Int(objCommand, "cod_tipo_doc_pac", Convert.ToInt32(recepcionCdc.TipoDocumento));
            InputParameterAdd.Varchar(objCommand, "nro_doc_pac", recepcionCdc.NroDocumento);
            InputParameterAdd.Varchar(objCommand, "cod_estab_salud_est", recepcionCdc.CodigoUnico);
            InputParameterAdd.Varchar(objCommand, "fecha_not", recepcionCdc.FechaNotificacion);
            DataTable dataTable = Execute(objCommand);
            if (dataTable.Rows.Count > 0)
            {
                foreach (DataRow row in dataTable.Rows)
                {
                    DatoNotiwebNetlab = new DatoNotiwebNetlab
                    {
                        cod_estab_salud_est = Converter.GetString(row, "cod_estab_salud_est"),
                        cod_tipo_doc_pac = Converter.GetString(row, "cod_tipo_doc_pac"),
                        nro_doc_pac = Converter.GetString(row, "nro_doc_pac"),
                        apepat_pac = Converter.GetString(row, "apepat_pac"),
                        apemat_pac = Converter.GetString(row, "apemat_pac"),
                        nombres_pac = Converter.GetString(row, "nombres_pac"),
                        sexo_pac = Converter.GetString(row, "sexo_pac"),
                        cod_nacionalidad_pac = Converter.GetString(row, "cod_nacionalidad_pac"),
                        cod_etnia_pac = Converter.GetString(row, "cod_etnia_pac"),
                        cod_etniaproc_pac = Converter.GetString(row, "cod_etniaproc_pac"),
                        otroetniaproc_pac = Converter.GetString(row, "otroetniaproc_pac"),
                        hist_clinica_pac = Converter.GetString(row, "hist_clinica_pac"),
                        fecha_hos_pac = Converter.GetString(row, "fecha_hos_pac"),
                        tipo_edad_pac = Converter.GetString(row, "tipo_edad_pac"),
                        edad_pac = Converter.GetString(row, "edad_pac"),
                        cod_pais_dir_pac = Converter.GetString(row, "cod_pais_dir_pac"),
                        ubigeo_dir_pac = Converter.GetString(row, "ubigeo_dir_pac"),
                        cod_procede_pac = Converter.GetString(row, "cod_procede_pac"),
                        tipo_via_pac = Converter.GetString(row, "tipo_via_pac"),
                        num_puerta_pac = Converter.GetString(row, "num_puerta_pac"),
                        agrup_rural_pac = Converter.GetString(row, "agrup_rural_pac"),
                        nombre_agrup_pac = Converter.GetString(row, "nombre_agrup_pac"),
                        num_manzana_pac = Converter.GetString(row, "num_manzana_pac"),
                        num_block_pac = Converter.GetString(row, "num_block_pac"),
                        num_interior_pac = Converter.GetString(row, "num_interior_pac"),
                        num_kilometro_pac = Converter.GetString(row, "num_kilometro_pac"),
                        num_lote_pac = Converter.GetString(row, "num_lote_pac"),
                        referencia_pac = Converter.GetString(row, "referencia_pac"),
                        cod_ubigeo_pac = Converter.GetString(row, "cod_ubigeo_pac"),
                        cod_local_pac = Converter.GetString(row, "cod_local_pac"),
                        cod_diag = Converter.GetString(row, "cod_diag"),
                        cod_tipo_diag = Converter.GetString(row, "cod_tipo_diag"),
                        protegido_diag = Converter.GetString(row, "protegido_diag"),
                        tipo_muestra_diag = Converter.GetString(row, "tipo_muestra_diag"),
                        gestante_diag = Converter.GetString(row, "gestante_diag"),
                        fecha_ini_sint = Converter.GetString(row, "fecha_ini_sint"),
                        fecha_ini_def = Converter.GetString(row, "fecha_ini_def"),
                        cod_dengue_def = Converter.GetString(row, "cod_dengue_def"),
                        fecha_not = Converter.GetString(row, "fecha_not"),
                        codigo_cdc = Converter.GetString(row, "codigo_cdc"),
                        codigo_Extrerno = Converter.GetString(row, "codigo_INS")
                    };
                }
            }
            return DatoNotiwebNetlab;
        }

        public void RegistroDatoNotiwebNetlab(DatoNotiwebNetlab dato)
        {
            var objCommand = GetSqlCommand("pNLI_RegistroDatoNotiwebNetlab");
            InputParameterAdd.Varchar(objCommand, "cod_estab_salud_est", dato.cod_estab_salud_est);
            InputParameterAdd.Varchar(objCommand, "cod_tipo_doc_pac", dato.cod_tipo_doc_pac);
            InputParameterAdd.Varchar(objCommand, "nro_doc_pac", dato.nro_doc_pac);
            InputParameterAdd.Varchar(objCommand, "apepat_pac", dato.apepat_pac);
            InputParameterAdd.Varchar(objCommand, "apemat_pac", dato.apemat_pac);
            InputParameterAdd.Varchar(objCommand, "nombres_pac", dato.nombres_pac);
            InputParameterAdd.Varchar(objCommand, "sexo_pac", dato.sexo_pac);
            InputParameterAdd.Varchar(objCommand, "cod_nacionalidad_pac", dato.cod_nacionalidad_pac);
            InputParameterAdd.Varchar(objCommand, "cod_etnia_pac", dato.cod_etnia_pac);
            InputParameterAdd.Varchar(objCommand, "cod_etniaproc_pac", dato.cod_etniaproc_pac);
            InputParameterAdd.Varchar(objCommand, "otroetniaproc_pac", dato.otroetniaproc_pac);
            InputParameterAdd.Varchar(objCommand, "hist_clinica_pac", dato.hist_clinica_pac);
            InputParameterAdd.Varchar(objCommand, "fecha_hos_pac", dato.fecha_hos_pac);
            InputParameterAdd.Varchar(objCommand, "tipo_edad_pac", dato.tipo_edad_pac);
            InputParameterAdd.Varchar(objCommand, "edad_pac", dato.edad_pac);
            InputParameterAdd.Varchar(objCommand, "cod_pais_dir_pac", dato.cod_pais_dir_pac);
            InputParameterAdd.Varchar(objCommand, "ubigeo_dir_pac", dato.ubigeo_dir_pac);
            InputParameterAdd.Varchar(objCommand, "cod_procede_pac", dato.cod_procede_pac);
            InputParameterAdd.Varchar(objCommand, "tipo_via_pac", dato.tipo_via_pac);
            InputParameterAdd.Varchar(objCommand, "num_puerta_pac", dato.num_puerta_pac);
            InputParameterAdd.Varchar(objCommand, "agrup_rural_pac", dato.agrup_rural_pac);
            InputParameterAdd.Varchar(objCommand, "nombre_agrup_pac", dato.nombre_agrup_pac);
            InputParameterAdd.Varchar(objCommand, "num_manzana_pac", dato.num_manzana_pac);
            InputParameterAdd.Varchar(objCommand, "num_block_pac", dato.num_block_pac);
            InputParameterAdd.Varchar(objCommand, "num_interior_pac", dato.num_interior_pac);
            InputParameterAdd.Varchar(objCommand, "num_kilometro_pac", dato.num_kilometro_pac);
            InputParameterAdd.Varchar(objCommand, "num_lote_pac", dato.num_lote_pac);
            InputParameterAdd.Varchar(objCommand, "referencia_pac", dato.referencia_pac);
            InputParameterAdd.Varchar(objCommand, "cod_ubigeo_pac", dato.cod_ubigeo_pac);
            InputParameterAdd.Varchar(objCommand, "cod_local_pac", dato.cod_local_pac);
            InputParameterAdd.Varchar(objCommand, "cod_diag", dato.cod_diag);
            InputParameterAdd.Varchar(objCommand, "cod_tipo_diag", dato.cod_tipo_diag);
            InputParameterAdd.Varchar(objCommand, "protegido_diag", dato.protegido_diag);
            InputParameterAdd.Varchar(objCommand, "tipo_muestra_diag", dato.tipo_muestra_diag);
            InputParameterAdd.Varchar(objCommand, "gestante_diag", dato.gestante_diag);
            InputParameterAdd.Varchar(objCommand, "fecha_ini_sint", dato.fecha_ini_sint);
            InputParameterAdd.Varchar(objCommand, "fecha_ini_def", dato.fecha_ini_def);
            InputParameterAdd.Varchar(objCommand, "cod_dengue_def", dato.cod_dengue_def);
            InputParameterAdd.Varchar(objCommand, "fecha_not", dato.fecha_not);
            InputParameterAdd.Varchar(objCommand, "codigo_cdc", dato.codigo_cdc);
            ExecuteNonQuery(objCommand);
        }
        
        public void ConsultaDatoClinicoNotiwebNetlab(string codigoOrden)
        {
            var objCommand = GetSqlCommand("pNLS_ObtieneDCInteroperabilidadCDC");
            InputParameterAdd.Varchar(objCommand, "codigoOrden", codigoOrden);

            ExecuteNonQuery(objCommand);
        }
        public void RegistroDatoNotiwebNetlab2(DatoNotiwebNetlab dato)
        {
            var objCommand = GetSqlCommand("pNLI_RegistroDatoNotiwebNetlab2");

            InputParameterAdd.Varchar(objCommand, "cod_estab_salud_est", dato.cod_estab_salud_est ?? "0");
            InputParameterAdd.Varchar(objCommand, "cod_tipo_doc_pac", dato.cod_tipo_doc_pac ?? "0");
            InputParameterAdd.Varchar(objCommand, "nro_doc_pac", dato.nro_doc_pac ?? "0");
            InputParameterAdd.Varchar(objCommand, "apepat_pac", dato.apepat_pac ?? "0");
            InputParameterAdd.Varchar(objCommand, "apemat_pac", dato.apemat_pac ?? "0");
            InputParameterAdd.Varchar(objCommand, "nombres_pac", dato.nombres_pac ?? "0");
            InputParameterAdd.Varchar(objCommand, "sexo_pac", dato.sexo_pac ?? "0");
            InputParameterAdd.Varchar(objCommand, "cod_nacionalidad_pac", dato.cod_nacionalidad_pac ?? "0");
            InputParameterAdd.Varchar(objCommand, "cod_etnia_pac", dato.cod_etnia_pac ?? "0");
            InputParameterAdd.Varchar(objCommand, "cod_etniaproc_pac", dato.cod_etniaproc_pac ?? "0");
            InputParameterAdd.Varchar(objCommand, "otroetniaproc_pac", dato.otroetniaproc_pac ?? "0");
            InputParameterAdd.Varchar(objCommand, "hist_clinica_pac", dato.hist_clinica_pac ?? "0");
            InputParameterAdd.Varchar(objCommand, "fecha_hos_pac", dato.fecha_hos_pac);
            InputParameterAdd.Varchar(objCommand, "tipo_edad_pac", dato.tipo_edad_pac ?? "0");
            InputParameterAdd.Varchar(objCommand, "edad_pac", dato.edad_pac ?? "0");
            InputParameterAdd.Varchar(objCommand, "cod_pais_dir_pac", dato.cod_pais_dir_pac ?? "0");
            InputParameterAdd.Varchar(objCommand, "ubigeo_dir_pac", dato.ubigeo_dir_pac ?? "0");
            InputParameterAdd.Varchar(objCommand, "cod_procede_pac", dato.cod_procede_pac ?? "0");
            InputParameterAdd.Varchar(objCommand, "tipo_via_pac", dato.tipo_via_pac ?? "0");
            InputParameterAdd.Varchar(objCommand, "num_puerta_pac", dato.num_puerta_pac ?? "0");
            InputParameterAdd.Varchar(objCommand, "agrup_rural_pac", dato.agrup_rural_pac ?? "0");
            InputParameterAdd.Varchar(objCommand, "nombre_agrup_pac", dato.nombre_agrup_pac ?? "0");
            InputParameterAdd.Varchar(objCommand, "num_manzana_pac", dato.num_manzana_pac ?? "0");
            InputParameterAdd.Varchar(objCommand, "num_block_pac", dato.num_block_pac ?? "0");
            InputParameterAdd.Varchar(objCommand, "num_interior_pac", dato.num_interior_pac ?? "0");
            InputParameterAdd.Varchar(objCommand, "num_kilometro_pac", dato.num_kilometro_pac ?? "0");
            InputParameterAdd.Varchar(objCommand, "num_lote_pac", dato.num_lote_pac ?? "0");
            InputParameterAdd.Varchar(objCommand, "referencia_pac", dato.referencia_pac ?? "0");
            InputParameterAdd.Varchar(objCommand, "cod_ubigeo_pac", dato.cod_ubigeo_pac ?? "0");
            InputParameterAdd.Varchar(objCommand, "cod_local_pac", dato.cod_local_pac ?? "0");
            InputParameterAdd.Varchar(objCommand, "cod_diag", dato.cod_diag ?? "0");
            InputParameterAdd.Varchar(objCommand, "cod_tipo_diag", dato.cod_tipo_diag ?? "0");
            InputParameterAdd.Varchar(objCommand, "protegido_diag", dato.protegido_diag ?? "0");
            InputParameterAdd.Varchar(objCommand, "tipo_muestra_diag", dato.tipo_muestra_diag ?? "0");
            InputParameterAdd.Varchar(objCommand, "gestante_diag", dato.gestante_diag ?? "0");
            InputParameterAdd.Varchar(objCommand, "fecha_ini_sint", dato.fecha_ini_sint);
            InputParameterAdd.Varchar(objCommand, "fecha_ini_def", dato.fecha_ini_def);
            InputParameterAdd.Varchar(objCommand, "cod_dengue_def", dato.cod_dengue_def ?? "0");

            InputParameterAdd.Varchar(objCommand, "fecha_not", dato.fecha_not);
            InputParameterAdd.Varchar(objCommand, "codigo_cdc", dato.codigo_cdc);


            ExecuteNonQuery(objCommand);
        }
    }

}
