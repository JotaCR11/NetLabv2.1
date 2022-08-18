using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;

namespace Model
{
    [Serializable]
    public class ReporteGenExpert
    {
        public int id { get; set; }
        public string Departamento { get; set; }
        public string Disa { get; set; }
        public string Establecimiento { get; set; }
        public string Mes { get; set; }
        public int iMes { get; set; }        
        public int totalProcesado { get; set; }
        public int totalRifDetectada { get; set; }
        public string RifDetectada { get; set; }
        public int totalRifNoDet { get; set; }
        public string RifNoDetectada { get; set; }
        public int totalRifIndet { get; set; }
        public string RifIndeterminada { get; set; }
        public int totalMTBNoDetec { get; set; }
        public string MtbNoDetectado { get; set; }
        public int totalError { get; set; }
        public string Error { get; set; }
        public int totalInvalido { get; set; }
        public string Invalido { get; set; }
        public int totalSinRes { get; set; }
        public string SinResultado { get; set; }
        public string TasaPositividadMTB { get; set; }
        public string TasaResisRif { get; set; }
        public string TasaPruebaFalla { get; set; }
        public string Eficiencia { get; set; }
        public int nroPruebasEquipo { get; set; }
    }
    [Serializable]
    public class ReporteGenExpertDisa
    {
        public int id { get; set; }
        public string Disa { get; set; }
        public string Anio { get; set; }
        public string Mes { get; set; }
        public int iMes { get; set; }
        public int totalProcesado { get; set; }
    }
    [Serializable]
    public class ReporteGenExpertEstablecimiento
    {
        public int id { get; set; }
        public string Establecimiento { get; set; }
        public string Anio { get; set; }
        public string Mes { get; set; }
        public int iMes { get; set; }
        public int totalProcesado { get; set; }
    }

    [Serializable]
    public class ReporteGenExpertTotal
    {
        public List<ReporteGenExpert> ReporteGenExpert
        {
            get; set;
        }
        public List<ReporteGenExpertDisa> ReporteGenExpertDisa
        {
            get; set;
        }
        public List<ReporteGenExpertEstablecimiento> ReporteGenExpertEESS
        {
            get; set;
        }
        public List<ReporteGenExpertEficiencia> ReporteGenExpertEficiencia { get; set; }
        public List<ReporteGenExpertNacional> ReporteGenExpertNacional { get; set; }
    }
    [Serializable]
    public class datoDisa
    {
        public string Disa { get; set; }
        public List<string> Valor { get; set; }
    }
    [Serializable]
    public class datoEESS
    {
        public string Establecimiento { get; set; }
        public List<string> Valor { get; set; }
    }
    [Serializable]
    public class cargaFiltroEstablecimientos
    {
        public string establecimiento { get; set; }
        public string disa { get; set; }
    }
    [Serializable]
    public class ReporteGenExpertEficiencia
    {
        public int id { get; set; }
        public string Disa { get; set; }
        public string Establecimiento { get; set; }
        public int anio { get; set; }
        public string Enero { get; set; }
        public string Febrero { get; set; }
        public string Marzo { get; set; }
        public string Abril { get; set; }
        public string Mayo { get; set; }
        public string Junio { get; set; }
        public string Julio { get; set; }
        public string Agosto { get; set; }
        public string Septiembre { get; set; }
        public string Octubre { get; set; }
        public string Noviembre { get; set; }
        public string Diciembre { get; set; }
    }

    [Serializable]
    public class ReporteGenExpertNacional
    {
        public int id { get; set; }
        public string Mes { get; set; }
        public int iMes { get; set; }
        public int totalProcesado { get; set; }
        public int totalRifDetectada { get; set; }
        public string RifDetectada { get; set; }
        public int totalRifNoDet { get; set; }
        public string RifNoDetectada { get; set; }
        public int totalRifIndet { get; set; }
        public string RifIndeterminada { get; set; }
        public int totalMTBNoDetec { get; set; }
        public string MtbNoDetectado { get; set; }
        public int totalError { get; set; }
        public string Error { get; set; }
        public int totalInvalido { get; set; }
        public string Invalido { get; set; }
        public int totalSinRes { get; set; }
        public string SinResultado { get; set; }
        public string TasaPositividadMTB { get; set; }
        public string TasaResisRif { get; set; }
        public string TasaPruebaFalla { get; set; }
        public string Eficiencia { get; set; }
    }
}