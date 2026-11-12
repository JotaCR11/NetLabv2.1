using Model;
using System;
using System.Collections.Generic;
using System.Linq;
using static Model.ResultadoWebService;

namespace NetLab.Models.Reportes
{
    [Serializable]
    public class ReporteResultadoViewModels
    {
        public OrdenResultado Orden { get; set; }

        public Laboratorio Laboratorio { get; set; }

        public List<MuestraResultado> Muestras { get; set; }

        public List<ExamenResultadoDetalle> Examenes { get; set; } 

        public List<ExamenResultadoInterpretacion> Interpretacion { get; set; }

        public CargoUsuarioEstablecimiento CargoUsuarioEstablecimiento { get; set; }

        public string QRValidacion { get; set; }

    }
    [Serializable]
    public class FarmacoVM
    {
        public string Id { get; set; } = "";
        public string Nombre { get; set; } = "";
        public string Resultado { get; set; } = "";
    }
    [Serializable]
    public class ResistenciaVM
    {
        public string Conclusiones { get; set; }
    }
    [Serializable]
    public class ResultadoFarmaco
    {
        public string GlosaNorm { get; set; } = "";
        public string Resultado { get; set; } = "";
    }
    [Serializable]
    public static class ReglasResistencia
    {
        public static string Normalizar(string s)
        {
            if (s == null) s = "";
            int pos = s.IndexOf('(');
            if (pos >= 0) s = s.Substring(0, pos);
            return s.Trim().ToUpperInvariant();
        }
        private static bool Resistente(List<ResultadoFarmaco> farmacos, string nombre)
        {
            return farmacos.Any(delegate (ResultadoFarmaco f)
            {
                return f.GlosaNorm.ToUpper() == nombre && f.Resultado == "DETECTADA";
            });
        }
        private static bool Sensible(List<ResultadoFarmaco> farmacos, string nombre)
        {
            return farmacos.Any(delegate (ResultadoFarmaco f)
            {
                return f.GlosaNorm.ToUpper() == nombre && f.Resultado == "NO DETECTADA";
            });
        }
        public static ResistenciaVM Evaluar(List<ResultadoFarmaco> resultados)
        {
            ResistenciaVM vm = new ResistenciaVM();

            // Reglas: agregar una línea por cada nueva condición
            if (Resistente(resultados, "ISONIACIDA") && Sensible(resultados, "RIFAMPICINA"))
               return new ResistenciaVM() {Conclusiones = "El paciente es TB resitente a isoniacida(TB-Hr)"};

            if (Resistente(resultados, "RIFAMPICINA"))
                return new ResistenciaVM()
                {
                    Conclusiones = "El paciente es TB resitente a rifampicina(TB RR)"
                };

            if (Resistente(resultados, "ISONIACIDA") && Resistente(resultados, "RIFAMPICINA"))
                return new ResistenciaVM() { Conclusiones = "El paciente es TB mutidrogoresistente(TB-MDR)" };

            if (Resistente(resultados, "ISONIACIDA") && Resistente(resultados, "RIFAMPICINA") || Resistente(resultados, "MOXIFLOXACINO/LEVOFLOXACINO"))
                return new ResistenciaVM() { Conclusiones = "El paciente es TB pre extensamente resistente (TB pre-XDR)" };

            if ((Resistente(resultados, "ISONIACIDA") && Resistente(resultados, "RIFAMPICINA") && Resistente(resultados, "MOXIFLOXACINO/LEVOFLOXACINO"))
                && (Resistente(resultados, "BEDAQUILINA") || Resistente(resultados, "LINEZOLID")))
                return new ResistenciaVM() { Conclusiones = "El paciente es TB extensamente resistente (TB-XDR)" };

            if (Resistente(resultados, "ISONIACIDA") && Resistente(resultados, "BEDAQUILINA") || Resistente(resultados, "MOXIFLOXACINO/LEVOFLOXACINO") && Resistente(resultados, "PIRAZINAMIDA"))
                return new ResistenciaVM() { Conclusiones = "PACIENTE TB POLI-RESISTENTE" };

            return vm;

        }
    }
}