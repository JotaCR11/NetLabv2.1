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
        public const string Rifampicina = "RIFAMPICINA";
        public const string Isoniacida = "ISONIACIDA";
        public const string Pirazinamida = "PIRAZINAMIDA";
        public const string Etambutol = "ETAMBUTOL";
        public const string Fluoroquinolonas = "MOXIFLOXACINO/LEVOFLOXACINO";
        public const string Amikacina = "AMIKACINA";
        public const string Etionamida = "ETIONAMIDA";
        public const string Linezolid = "LINEZOLID";
        public const string Bedaquilina = "BEDAQUILINA";
        public const string Clofazimina = "CLOFAZIMINA";
        public const string Streptomicina = "STREPTOMICINA";
        public const string Capreomicina = "CAPREOMICINA";
        public const string Kanamicina = "KANAMICINA";

        public static readonly string[] Drogas =
        {
            Rifampicina, Isoniacida, Pirazinamida, Etambutol, Fluoroquinolonas,
            Amikacina, Etionamida, Linezolid, Bedaquilina, Clofazimina,
            Streptomicina, Capreomicina, Kanamicina
        };

        private static readonly HashSet<string> DrogasConocidas = new HashSet<string>(Drogas);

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

        public static List<string> ObtenerResistentes(List<ResultadoFarmaco> resultados)
        {
            return resultados
                .Select(r => new { Droga = Normalizar(r.GlosaNorm), Valor = r.Resultado })
                .Where(r => DrogasConocidas.Contains(r.Droga) && Resistente(resultados, r.Droga))
                .Select(r => r.Droga)
                .Distinct()
                .ToList();
        }

        public static ResistenciaVM Evaluar(List<ResultadoFarmaco> resultados)
        {
            ResistenciaVM vm = new ResistenciaVM();

            // Reglas: agregar una línea por cada nueva condición

            if (Resistente(resultados, "ISONIACIDA")
                 && Resistente(resultados, "RIFAMPICINA")
                 && Resistente(resultados, "MOXIFLOXACINO/LEVOFLOXACINO")
                 && (Resistente(resultados, "BEDAQUILINA")
                 || Resistente(resultados, "LINEZOLID"))
                )
                return new ResistenciaVM() { Conclusiones = "El paciente es TB extensamente resistente (TB-XDR)" };


            if (Resistente(resultados, "ISONIACIDA")
                && Resistente(resultados, "RIFAMPICINA")

                && (Resistente(resultados, "MOXIFLOXACINO/LEVOFLOXACINO") ||
                    Resistente(resultados, "BEDAQUILINA") ||
                    Resistente(resultados, "LINEZOLID"))                 
                )
                return new ResistenciaVM() { Conclusiones = "El paciente es TB pre extensamente resistente (TB pre-XDR)" };


            if (Resistente(resultados, "ISONIACIDA")
                 && Resistente(resultados, "RIFAMPICINA"))
                return new ResistenciaVM() { Conclusiones = "El paciente es TB mutidrogoresistente(TB-MDR)" };

            if (Resistente(resultados, "RIFAMPICINA")
                 && Sensible(resultados, "ISONIACIDA")
                 && Sensible(resultados, "PIRAZINAMIDA")
                 && Sensible(resultados, "ETAMBUTOL")
                 && Sensible(resultados, "AMIKACINA")
                 && Sensible(resultados, "ETIONAMIDA")
                 && Sensible(resultados, "CLOFAZIMINA")
                 && Sensible(resultados, "STREPTOMICINA")
                 && Sensible(resultados, "CAPREOMICINA")
                 && Sensible(resultados, "KANAMICINA")
                 && Sensible(resultados, "MOXIFLOXACINO/LEVOFLOXACINO")
                 && Sensible(resultados, "BEDAQUILINA")
                 && Sensible(resultados, "LINEZOLID"))
                return new ResistenciaVM()
                {
                    Conclusiones = "El paciente es TB resitente a rifampicina(TB RR)"
                };


            if (Resistente(resultados, "ISONIACIDA")
                 && Sensible(resultados, "RIFAMPICINA")
                 && Sensible(resultados, "PIRAZINAMIDA")
                 && Sensible(resultados, "ETAMBUTOL")
                 && Sensible(resultados, "AMIKACINA")
                 && Sensible(resultados, "ETIONAMIDA")
                 && Sensible(resultados, "CLOFAZIMINA")
                 && Sensible(resultados, "STREPTOMICINA")
                 && Sensible(resultados, "CAPREOMICINA")
                 && Sensible(resultados, "KANAMICINA")
                 && Sensible(resultados, "MOXIFLOXACINO/LEVOFLOXACINO")
                 && Sensible(resultados, "BEDAQUILINA")
                 && Sensible(resultados, "LINEZOLID"))
                return new ResistenciaVM() { Conclusiones = "El paciente es TB resitente a isoniacida(TB-Hr)" };


            if (Sensible(resultados, "RIFAMPICINA") && (
               ObtenerResistentes(resultados).Count() >= 2 
                ))
                return new ResistenciaVM() { Conclusiones = "El paciente es TB POLI-RESISTENTE" };

            return vm;

        }
    }
}