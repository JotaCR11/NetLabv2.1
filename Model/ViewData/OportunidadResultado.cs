using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Model.ViewData
{
    [Serializable]
    public class OportunidadResultado
    {
        public int idIndicador { get; set; }
        public int total { get; set; }
        public int anio { get; set; }
        public string mes { get; set; }
        public int nroOportuno { get; set; }
        public string porcOportunidad { get; set; }
        public string tiempoCatalogo { get; set; }
        public string tipo { get; set; }

    }
    [Serializable]
    public class RechazosINS
    {
        public int idIndicador { get; set; }
        public int total { get; set; }
        public int anio { get; set; }
        public string mes { get; set; }
        public int nroRechazo { get; set; }
        public string porcRechazo { get; set; }
    }

    [Serializable]
    public class RechazoCodificacion
    {
        public List<RechazoCodificacionIndicador> RechazoCodificacionIndicador { get; set; }
        public List<RechazoCodificacionTotal> ListaRechazoTotal { get; set; }
        public List<RechazoCodificacionEstablecimientoOrigen> ListaRechazoxEstablecimiento { get; set; }
        public List<RechazoCodificacionRanking> ListaRechazoRanking { get; set; }
    }
    [Serializable]
    public class RechazoCodificacionIndicador
    {
        public int idIndicador { get; set; }
        public int total { get; set; }
        public int anio { get; set; }
        public string mes { get; set; }
        public int nroRechazo { get; set; }
        public string porcRechazo { get; set; }
    }
    [Serializable]
    public class RechazoCodificacionTotal
    {
        public string EstablecimientoOrigen { get; set; }
        public DateTime fecha { get; set; }
        public int Anio { get; set; }
        public string MesNombre { get; set; }
        public string Rechazo { get; set; }
        public string Usuario { get; set; }
    }
    [Serializable]
    public class RechazoCodificacionEstablecimientoOrigen
    {
        public int NroMes { get; set; }
        public int Anio { get; set; }
        public string MesNombre { get; set; }
        public int NroRechazos { get; set; }
        public string EstablecimientoOrigen { get; set; }
    }
    [Serializable]
    public class RechazoCodificacionRanking
    {
        public int NroMes { get; set; }
        public int Ranking { get; set; }
        public int Anio { get; set; }
        public string MesNombre { get; set; }
        public string Usuario { get; set; }
        public int NroRechazos { get; set; }
    }
    [Serializable]
    public class RechazoNominal
    {
        public string Anio { get; set; }
        public string Mes { get; set; }
        public string codigoOrden { get; set; }
        public string codigoMuestra { get; set; }
        public string rechazo { get; set; }
        public string tipoMuestra { get; set; }
        public string establecimientoOrigen { get; set; }
        public string establecimientoEnvio { get; set; }
    }
    [Serializable]
    public class vdRechazoLaboratorio
    {
        public List<RechazosINS> ListaRechazos { get; set; }
        public List<RechazoNominal> ListaRechazosNominal { get; set; }
    }
    [Serializable]
    public class OportunidadLaboratorioNominal {
        public string codigoOrden { get; set; }
        public string anio { get; set; }
        public int nroMes { get; set; }
        public string nombreMes { get; set; }
        public int oportuno { get; set; }
        public string EstablecimientoOrigen { get; set; }
        public string EstablecimientoDestino { get; set; }
        public string codigoMuestra { get; set; }
        public string fechaAgregarExamen { get; set; }
        public string fechaRecepcionRom { get; set; }
        public string fechaVerificacion { get; set; }
    } 
    [Serializable]
    public class vdOportunidadLaboratorio
    {
        public List<OportunidadResultado> ListaOportunidadResultado { get; set; }
        public List<OportunidadLaboratorioNominal> ListaOportunidadLaboratorioNominal { get; set; }
        public List<OportunidadResultado> ListaOportunidadResultadoAnterior { get; set; }
    }
}
