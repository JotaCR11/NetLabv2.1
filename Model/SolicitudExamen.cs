using Model.Enums;
using System;
using System.Collections.Generic;

namespace Model
{
    [Serializable]
    public class SolicitudExamen
    {
        public Paciente Paciente { get; set; }
        public Establecimiento Establecimiento { get; set; }
        public OrdenSolicitante Solicitante { get; set; }
        public int Criterio { get; set; }
        public string CodigoCV { get; set; }
        //public ExamenResultadoDetalle Resultado { get; set; }
        public string pResultado { get; set; }
        public string pFechaResultado { get; set; }
        public string ResultadoCD4 { get; set; }
        public string FechaResultadoCD4 { get; set; }
        public string CodigoCD4 { get; set; }
        public List<DrogaGeno> ListaDrogas { get; set; }
        public DrogaGeno drogas { get; set; }
        public int numeroSolicitud { get; set; }
        public int tipoSolicitud { get; set; }
        public string fechaSolicitud { get; set; }
        public Guid idExamen { get; set; }
        public string Examen { get; set; }
        public int estado { get; set; }
        public int tipoNetlab { get; set; }
        public string codificacion { get; set; }
        public string Gestante { get; set; }
        public List<DatosSolicitudExamen> datosSolicitudExamen { get; set; }
        public int page { get; set; }
        public List<ValidarDatoExamenGeno> validaDatos { get; set; }
        public string validaDatosJson { get; set; }
        public string datosSolicitudExamenJson { get; set; }
    }

    [Serializable]
    public class DrogaGeno
    {
        public int idDroga { get; set; }
        public string nombreDroga { get; set; }
        public int estado { get; set; }
        public int idGrupo { get; set; }
        public ConsumoDroga valor { get; set; }
        public string valordescripcion
        {
            get
            {
                return EnumExtensionMethods.GetDescription(valor);
            }
            set { }
        }
    }

    [Serializable]
    public class DatosSolicitudExamen
    {
        public int tipoExamenVih { get; set; }
        public string codigoMuestra { get; set; }
        public string fechaResultado { get; set; }
        //public string convResultado { get; set; }
        public string resultado { get; set; }
    }

    [Serializable]
    public class ValidarDatoExamenGeno
    {
        //public int id { get; set; }
        public int idCriterio { get; set; }
        //public Guid idExamen { get; set; }
        public int tipoExamen { get; set; }
        public int tipoDato { get; set; }
        public string operador { get; set; }
        public string valorDato { get; set; }
        public string mensaje { get; set; }
        public int estado { get; set; }
        public int idUsuario { get; set; }
        public DateTime fechaRegistro { get; set; }
    }
}