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
}
