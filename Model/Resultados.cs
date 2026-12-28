using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Text;
using System.Threading.Tasks;


namespace Model
{
    [Serializable]
    public class Resultados
    {
        public Guid idOrden { get; set; }


        public Guid idOrdenExamen { get; set; }

        public string Examen { get; set; }

        public Guid idExamen { get; set; }

        public string NombreExamen { get; set; }

        public string Enfermedad { get; set; }

        public string CodigoMuestra { get; set; }

        public string NombreMuestra { get; set; }

        public DateTime fechaColeccion { get; set; }

        public DateTime horaColeccion { get; set; }

        public DateTime fechaRecepcion { get; set; }

        public DateTime horaRecepcion { get; set; }

        public DateTime fechaRecepcionP { get; set; }

        public DateTime horaRecepcionP { get; set; }

        public DateTime fechaResultado { get; set; }

        public string Analista { get; set; }

        public DateTime FechaProceso { get; set; }

        public int codificacion { get; set; }

        public int idAreaProcesamiento { get; set; }

        public DateTime fechaNacimiento { get; set; }

        public string Analito { get; set; }

        public string resultado { get; set; }

        public string NombEstab { get; set; }

        public int validado { get; set; }

        public int idUsuarioValidado { get; set; }

        public string CodifMuestra { get; set; }

        public int liberado { get; set; }

        public string Unidad { get; set; }

        public string observacion { get; set; }

        public string Metodo { get; set; }

        public string ValorNormal { get; set; }

        public DateTime fechaSolicitud { get; set; }

        public string estiloColor { get; set; }

        public string horaColeccionStr { get; set; }

        public string horaRecepcionStr { get; set; }

        public string horaRecepcionPStr { get; set; }

        public int conforme { get; set; }

        public List<Metodo> Metodos { get; set; }
        public int OcultaResultado { get; set; }
        public int idLaboratorioDestino { get; set; }
    }

    [Serializable]
    public class ResultadoWebService
    {

        public class Resultado
        {
            public string num_solicitud { get; set; }
            public string num_orden { get; set; }
            public string est_orden { get; set; }
            public int cod_enfermedad { get; set; }
            public int cod_tip_muestra { get; set; }
            public string cod_muestra { get; set; }
            public string est_muestra { get; set; }
            public string cod_tip_examen { get; set; }
            public string cod_examen { get; set; }
            public string est_examen { get; set; }
            public string des_resultado { get; set; }
            public string des_rechazo_muestra { get; set; }
            public string des_rechazo_examen { get; set; }
            public string fec_rechazo { get; set; }
            public string fec_resultados { get; set; }
            public string fec_rechazo_muestra { get; set; }
            public string fec_rechazo_examen { get; set; }
        }
    }

    [Serializable]
    public static class EstadoRecepcionMuestra
    {
        public const string MUESTRA_RECIBIDA = "MUESTRA RECIBIDA";
        public const string MUESTRA_NORECIBIDA = "MUESTRA NO RECIBIDA";
        public const string ERROR = "ERROR";
    }

    [Serializable]
    public class Protocolo
    {
        public int nroSecuencia { get; set; }
        public string nroProtocolo { get; set; }
        public string codigoMuestra { get; set; }
        public string kit { get; set; }
        public string muestra_sin_recepcionar { get; set; }
        public string muestra_con_resultado { get; set; }
        public string observacion { get; set; }
    }
    [Serializable]
    public class ProtocoloEvaluado
    {
        public int nroSecuencia { get; set; }
        public int nroProtocolo { get; set; }
        public string codigoMuestra { get; set; }
        public DateTime fechaExtraccion { get; set; }
        public string equipo { get; set; }
        public string loteMarca { get; set; }
        public DateTime fechaRegistro { get; set; }
        public int idUsuario { get; set; }
        public string estadoMuestra { get; set; }
        public string Kit { get; set; }
    }
    [Serializable]
    public class ResultadoKobos
    {
        public int idPruebaRapidaKobo { get; set; }
        public string tipoDocumento { get; set; }
        public string nroDocumento { get; set; }
        public string Nombres { get; set; }
        public string apellidoPaterno { get; set; }
        public string apellidoMaterno { get; set; }
        public string direccion { get; set; }
        public string fechaNacimiento { get; set; }
        public string ejecutorPrueba { get; set; }
        public string establecimientoEjecutor { get; set; }
        public string fechaObtencion { get; set; }
        public string FechaResultado { get; set; }
        public string Resultado { get; set; }
        public int edad { get; set; }
        public string nroInforme { get; set; }
        public string Examen { get; set; }
        public string tipoMuestra { get; set; }
    }

    [Serializable]
    public class ResultadoCovidPaciente
    {
        public string tip_documento { get; set; }
        public string nro_documento { get; set; }
        public string nombres { get; set; }
        public string ape_paterno { get; set; }
        public string ape_materno { get; set; }
        public string nro_celular { get; set; }
        public string email { get; set; }
        public string ubigeo { get; set; }
        //public string idUbigeoActual { get; set; }
        public string des_departamento { get; set; }
        public string des_provincia { get; set; }
        public string des_distrito { get; set; }
        public string direccion { get; set; }
        public string fec_coleccion { get; set; }
        public string hor_coleccion { get; set; }
        public string fec_validacion { get; set; }
        public string rest_prueba { get; set; }
        public string tip_prueba { get; set; }
    }

    [Serializable]
    public class ResultadosINS_SIGTB
    {
        public string FechaObtencionMuestra { get; set; }
        public string FechaRecepcionINS { get; set; }
        public string CodigoOrden { get; set; }
        public string CodigoMuestra { get; set; }
        public string DepartamentoOrigen { get; set; }
        public string DisaOrigen { get; set; }
        public string EstablecimientoOrigen { get; set; }
        public int EdadPaciente { get; set; }
        public string SexoPaciente { get; set; }
        public string Enfermedad { get; set; }
        public string Examen { get; set; }
        public string Resultado { get; set; }
        public string Estado { get; set; }
    }
    [Serializable]
    public class PacienteMuestraTBCtotal
    {
        public string codigo_establecimiento { get; set; }
        public string nombre_establecimiento { get; set; }
        public string codigo_establecimiento_origen { get; set; }
        public string nombre_establecimiento_origen { get; set; }
        public string codigo_diagnostico { get; set; }
        public string codigo_tipo_muestra { get; set; }
        public string nombre_tipo_muestra { get; set; }
        public string codigo_muestra { get; set; }
        public string fecha_muestra { get; set; }
        public string estado_muestra { get; set; }
        public string decripcion_rechazo_muestra { get; set; }
        public string fecha_rechazo_muestra { get; set; }
        public string nombre_metodo { get; set; }
        public string codigo_tipo_examen { get; set; }
        public string estado_examen { get; set; }
        public string fecha_resultado { get; set; }
        public string codigo { get; set; }
        public string descripcion { get; set; }
        public string resultado { get; set; }
        public string nombre_tipo_muestra_secundaria { get; set; }
        public string uuid { get; set; }
        public string componente { get; set; }
        public string codigoOrden { get; set; }
        public Paciente paciente { get; set; }
    }
    [Serializable]
    public class ResultadoPacienteTBC
    {
        public string codigo_prueba_resultado { get; set; }
        public string estado_solicitud { get; set; }
        public string uuid { get; set; }
        public string nroDocumento { get; set; }
        public string nombres { get; set; }
        public string apellidoPaterno { get; set; }
        public string apellidoMaterno { get; set; }
        public string fechaNacimiento { get; set; }
        public List<PacienteMuestraTBC> lista_prueba_muestra { get; set; }
        public Error validacion { get; set; }
        public ResultadoPacienteTBC()
        {
            lista_prueba_muestra = new List<PacienteMuestraTBC>();
            validacion = new Error();
        }
    }

    //DPVIH
    [Serializable]
    public class PacienteMuestraVIHtotal
    {
        public string idOrdenExamen { get; set; }
        public string codigoOrden { get; set; }
        public string codificacion { get; set; }
        public string etnia { get; set; }
        public string uuid { get; set; }
        public string idExamen { get; set; }
        public string nombreExamen { get; set; }
        public string EESSOrigen { get; set; }
        public string EESSDestino { get; set; }
        public string fechaResultado { get; set; }
        public string fechaObtencion { get; set; }
        public string Resultado { get; set; }
        public string cd4 { get; set; }
        public string cd8 { get; set; }
        public string cd3 { get; set; }
        public string cd4_cd8 { get; set; }
        public string cd4_cd3 { get; set; }
        public string cd8_cd3 { get; set; }
        public string copias_arn { get; set; }
        public string loga { get; set; }
        public string UnidadesInternacionales { get; set; }


    }
    [Serializable]
    public class PacienteMuestraVIH
    {
        public string codigoMuestra { get; set; }
        public string codigOrden { get; set; }
        public string fechaObtencion { get; set; }
        public string idExamen { get; set; }
        public string descripcionExamen { get; set; }
        public string codigoUnicoEessOrigen { get; set; }
        public string codigoUnicoEessDestino { get; set; }
        public string fechaResultado { get; set; }
        public List<datoResultadoVIH> resultado { get; set; }
        public PacienteMuestraVIH()
        {
            resultado = new List<datoResultadoVIH>();
        }
    }
    [Serializable]
    public class ResultadoGeneralDPVIH
    {
        public List<ResultadoPacienteVIH> pacienteResultados { get; set; }
        public Error validacion { get; set; }
        public ResultadoGeneralDPVIH()
        {
            pacienteResultados = new List<ResultadoPacienteVIH>();
            validacion = new Error();
        }
    }
    [Serializable]
    public class ResultadoPacienteVIH
    {
        public PacienteResultado paciente { get; set; }
        public List<PacienteMuestraVIH> resultadoExamen { get; set; }
        public ResultadoPacienteVIH()
        {
            paciente = new PacienteResultado();
            resultadoExamen = new List<PacienteMuestraVIH>();
        }
    }
    [Serializable]
    public class PacienteResultado
    {
        public string uuid { get; set; }
        public string grupoPoblacional { get; set; }
        public string fechaDefuncion { get; set; }
        public string etnia { get; set; }
    }

    [Serializable]
    public class PacienteMuestraTBC
    {
        public string codigo_establecimiento_origen { get; set; }
        public string nombre_establecimiento_origen { get; set; }
        public string codigo_establecimiento_procesador { get; set; }
        public string nombre_establecimiento_procesador { get; set; }
        public string codigo_tipo_muestra { get; set; }
        public string nombre_tipo_muestra { get; set; }
        public string nombre_tipo_muestra_secundaria { get; set; }
        public string codigo_muestra { get; set; }
        public string fecha_muestra { get; set; }
        public string estado_muestra { get; set; }
        public string decripcion_rechazo_muestra { get; set; }
        public string fecha_rechazo_muestra { get; set; }
        public string nombre_examen { get; set; }
        public string nombre_componente { get; set; }
        public string codigo_tipo_examen { get; set; }
        public string estado_examen { get; set; }
        public string fecha_resultado { get; set; }
        public List<datoResultado> lista_resultado { get; set; }
        public PacienteMuestraTBC()
        {
            lista_resultado = new List<datoResultado>();
        }
    }
    [Serializable]
    public class datoResultadoVIH
    {
        public string codigo { get; set; }
        public string valor { get; set; }
    }

    [Serializable]
    public class datoResultado
    {
        public string codigo { get; set; }
        public string descripcion { get; set; }
        public string resultado { get; set; }
    }
    [Serializable]
    public class Error
    {
        public int codigoerror { get; set; }
        public string descripcion { get; set; }
        public string nombrevariable { get; set; }
        public string valor { get; set; }
        public Error()
        {
            codigoerror = 0;
            descripcion = string.Empty;
            nombrevariable = string.Empty;
            valor = string.Empty;
        }
    }
    [Serializable]
    public class TramaLog
    {
        public int IdTrama { get; set; }
        public int IdEstadoTrama { get; set; }
        public int? IdEnfermedadTrama { get; set; }
        public int IdOrigenTrama { get; set; }
        public string CodigoOrden { get; set; }
        public string Trama { get; set; }
        public string Num_solicitud { get; set; }
        public Guid IdPaciente { get; set; }
        public string num_doc_solicitante { get; set; }
        public float Time { get; set; }

    }
    [Serializable]
    public class TramaErrorExecption
    {
        public int IdTrama { get; set; }
        public int IdError { get; set; }
        public string TipoExecption { get; set; }
        public string StackTrace { get; set; }
        public string MensajeExcepcion { get; set; }
    }

    [Serializable]
    public class DatoNotiwebNetlab
    {
        public string cod_estab_salud_est { get; set; }
        public string cod_tipo_doc_pac { get; set; }
        public string nro_doc_pac { get; set; }
        public string apepat_pac { get; set; }
        public string apemat_pac { get; set; }
        public string nombres_pac { get; set; }
        public string sexo_pac { get; set; }
        public string cod_nacionalidad_pac { get; set; }
        public string cod_etnia_pac { get; set; }
        public string cod_etniaproc_pac { get; set; }
        public string otroetniaproc_pac { get; set; }
        public string hist_clinica_pac { get; set; }
        public string fecha_hos_pac { get; set; }
        public string tipo_edad_pac { get; set; }
        public string edad_pac { get; set; }
        public string cod_pais_dir_pac { get; set; }
        public string ubigeo_dir_pac { get; set; }
        public string cod_procede_pac { get; set; }
        public string tipo_via_pac { get; set; }
        public string num_puerta_pac { get; set; }
        public string agrup_rural_pac { get; set; }
        public string nombre_agrup_pac { get; set; }
        public string num_manzana_pac { get; set; }
        public string num_block_pac { get; set; }
        public string num_interior_pac { get; set; }
        public string num_kilometro_pac { get; set; }
        public string num_lote_pac { get; set; }
        public string referencia_pac { get; set; }
        public string cod_ubigeo_pac { get; set; }
        public string cod_local_pac { get; set; }
        public string cod_diag { get; set; }
        public string cod_tipo_diag { get; set; }
        public string protegido_diag { get; set; }
        public string tipo_muestra_diag { get; set; }
        public string gestante_diag { get; set; }
        public string fecha_ini_sint { get; set; }
        public string fecha_ini_def { get; set; }
        public string cod_dengue_def { get; set; }
        public string fecha_not { get; set; }
        public string codigo_cdc { get; set; }
        public string codigo_Extrerno { get; set; }
        public string codigoOrden { get; set; }
    }

    [Serializable]
    public class datoResultadoDengue
    {
        public string codigo { get; set; }
        public string valor { get; set; }
    }

    [Serializable]
    public class DatoResultadoNotiwebNetlab
    {
        public string codigo_cdc { get; set; }
        public string codigo_INS { get; set; }
        public string CodigoLoinc { get; set; }
        public string Examen { get; set; }
        public string FechaResultado { get; set; }
        public string FechaObtencion { get; set; }
        public string FechaRecepcionRom { get; set; }
        public string TipoMuestra { get; set; }
        public List<datoResultadoDengue> ListaResultado { get; set; }
    }
    [Serializable]
    public class EnvioDataDengueCDC
    {
        public DatoNotiwebNetlab datoNotiwebNetlab { get; set; }
        public DatoResultadoNotiwebNetlab datoResultadoNotiwebNetlab { get; set; }
        public DatoClinicoNotiwebNetlab datoClinicoNotiwebNetlab { get; set; }
    }
    [Serializable]
    public class ApiResponseTokenCDC
    {
        //[JsonPropertyName("statusCode")]
        public int statusCode { get; set; }

        //[JsonPropertyName("success")]
        public bool success { get; set; }

        //[JsonPropertyName("message")]
        public string message { get; set; }

        //[JsonPropertyName("data")]
        public DataResponse data { get; set; }

        //[JsonPropertyName("timestamp")]
        public DateTime timestamp { get; set; }

        //[JsonPropertyName("errors")]
        public List<string> errors { get; set; }
    }
    [Serializable]
    public class DataResponse
    {
        //[JsonPropertyName("token")]
        public string token { get; set; }

        //[JsonPropertyName("nombreUsuario")]
        public string nombreUsuario { get; set; }

        //[JsonPropertyName("roles")]
        public List<string> roles { get; set; }
    }

    [Serializable]
    public class ResponseDatoNotiwebNetlab
    {
        public int statusCode { get; set; }
        public bool success { get; set; }
        public string message { get; set; }
        public List<DatoNotiwebNetlab> data { get; set; }
        public object errors { get; set; }
    }

    [Serializable]
    public class DatoNotiwebInput
    {
        public string semana_diag { get; set; }
        public string anio_diag { get; set; }
        public string cod_e_salud { get; set; }
        public string cod_diag { get; set; }
        public string cod_tipo_doc_pac { get; set; }
        public string nro_doc_pac { get; set; }
    }

    [Serializable]
    public class RecepcionCdc
    {
        public string page { get; set; }
        public Guid IdPaciente { get; set; }
        public string TipoDocumento { get; set; }
        public string NroDocumento { get; set; }
        public int IdEnfermedad { get; set; }
        public string NombreEnfermedad { get; set; }
        public Guid IdExamen { get; set; }
        public string NombreExamen { get; set; }
        public int IdTipomuestra { get; set; }
        public string TipoMuestra { get; set; } 
        public string FechaNotificacion { get; set; }
        public string FechaInicioSintomas { get; set; }
        public string FechaHospitalizacion { get; set; }
        public string CodigoUnico { get; set; }
        public string TipoRegistro { get; set; }
        public int IdEstablecimiento { get; set; }
        public string Establecimiento { get; set; }
        public int idMaterial { get; set; }
        public int idPresentacion { get; set; }
        public string glosa { get; set; }
        public int idReactivo { get; set; }
        public decimal volumen { get; set; }
        public ApiResponseTokenCDC ApiResponseToken { get; set; }
        public int origen { get; set; }
        public int indice { get; set; } // fila elegida de la consulta por documento
        public string FechaFallecimiento { get; set; }
        public string HistClinica { get; set; }
        public string gestante { get; set; }
    }
  
    [Serializable]
    public class DatoClinicoNotiwebNetlab
    {
        public string id { get; set; }
        public string valor { get; set; }

    }
}

