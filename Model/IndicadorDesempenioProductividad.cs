using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Model
{
    [Serializable]
    public class IndicadorDesempenioProductividadLPA
    {
        public List<IndicadorPorcentaje> OportunidadRespuesta { get; set; }
        public List<IndicadorPorcentaje> OportunidadResultadoIndeterminado { get; set; }
        public List<IndicadorPorcentaje> RechazoEsputo { get; set; }
        public List<IndicadorPorcentaje> RechazoCultivo { get; set; }
        public List<IndicadorPorcentaje> ResultadoCultivoNegativo { get; set; }
        public List<IndicadorPorcentaje> ResultadoCultivoContaminado { get; set; }
        public List<ResumenIndicadorDesempenioProductividad> Resumen { get; set; }
    }
    [Serializable]
    public class IndicadorDesempenioProductividadPanel
    {
        public List<IndicadorPorcentaje> OportunidadRespuesta { get; set; }
        public List<IndicadorPorcentaje> OportunidadResultadoIndeterminado { get; set; }
        public List<IndicadorPorcentaje> RechazoCultivoSolido { get; set; }
        public List<IndicadorPorcentaje> RechazoCultivoLiquido { get; set; }        
        public List<IndicadorPorcentaje> ResultadoCultivoContaminado { get; set; }
        public List<ResumenIndicadorDesempenioProductividad> Resumen { get; set; }
    }
    [Serializable]
    public class IndicadorPorcentaje
    {
        public int idIndicador { get; set; }
        public int total { get; set; }
        public int anio { get; set; }
        public string mes { get; set; }
        public int nroOportuno { get; set; }
        public string porcOportunidad { get; set; }
        public int tiempoCatalogo { get; set; }
    }
    [Serializable]
    public class ResumenIndicadorDesempenioProductividad
    {
        public int Nro { get; set; }
        public string Periodo { get; set; }
        public string Laboratorio { get; set; }
        public string TiempoRespuesta { get; set; }
        public string Indeterminado { get; set; }
        public string RechazoEsputo { get; set; }
        public string RechazoCultivo { get; set; }
        public string ResultadoCultivoNegativo { get; set; }
        public string ResultadoCultivoContaminado { get; set; }
    }
}
