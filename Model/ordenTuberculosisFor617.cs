using System;
using System.Collections.Generic;
using System.Linq;
using System.Security.Cryptography;
using System.Text;
using System.Threading.Tasks;
using System.Web.Mvc;

namespace Model
{
    [Serializable]
    public class ordenTuberculosisFor617 : General
    {
        public Guid idOrdenTuberculosis { get; set; }
        public Guid idOrden { get; set; }
        public string codigoOrden { get; set; }
        public string codigoMuestra { get; set; }
        public string EstablecimientoProcedencia { get; set; }
        public string nroOficio { get; set; }
        public string TipoMuestraRecepcionada { get; set; }

        public string Examen { get; set; }

        public DateTime fechaRecepcionRom { get; set; }
        public DateTime fechaEvaluacionINS { get; set; }
        public DateTime fechaObtencion { get; set; }
        public DateTime? fechaEntregaRomLab { get; set; }
        public string responsableEvaluacion { get; set; }

        public string calidadMuestra { get; set; }
        public string volumenMuestra { get; set; }
        public int diasRecepcionLab { get; set; }
        public string caracteristicasCultivo { get; set; }
        public DateTime? fechaSiembra { get; set; }
        public int diasRecepcionLabSiembra { get; set; }

        public string ExamenAdicional { get; set; }
        public string perfilResistencia { get; set; }
        public string criterioRechazo { get; set; }
        public string resultadoEvaluacion { get; set; }
        public string observacion1 { get; set; }
        public string observacion2 { get; set; }
        public string Baciloscopia { get; set; }
        public string AntecedentePaciente { get; set; }
        public string MuestraPrimaria { get; set; }

        public string strfechaRecepcionRom { get; set; }
        public string strfechaEvaluacionINS { get; set; }
        public string strfechaObtencion { get; set; }
        public string strfechaEntregaRomLab { get; set; }

        public string crecimiento { get; set; }
        public string strUsuario { get; set; }
        public string strfechaRegistro { get; set; }
    }
    public class DatoAdicional
    {
        public List<SelectListItem> ListaResistencia()
        {
            List<SelectListItem> ListaResistencia = new List<SelectListItem>();

            ListaResistencia.Add(new SelectListItem { Text = "-", Value = "-" });
            ListaResistencia.Add(new SelectListItem { Text = "MDR", Value = "MDR" });
            ListaResistencia.Add(new SelectListItem { Text = "INH-R", Value = "INH-R" });
            ListaResistencia.Add(new SelectListItem { Text = "RIF-R", Value = "RIF-R" });
            ListaResistencia.Add(new SelectListItem { Text = "RIF-DETC", Value = "RIF-DETC" });
            
            return ListaResistencia;
        }
        public List<SelectListItem> ListaCriterioRechazo()
        {         
            List<SelectListItem> ListaCriterioRechazo = new List<SelectListItem>();
            ListaCriterioRechazo.Add(new SelectListItem { Text = "-", Value = "-" });
            ListaCriterioRechazo.Add(new SelectListItem { Text = "> 45 DÍAS", Value = "> 45 DÍAS" });
            ListaCriterioRechazo.Add(new SelectListItem { Text = "< 21 DÍAS", Value = "< 21 DÍAS" });
            ListaCriterioRechazo.Add(new SelectListItem { Text = "COLONIAS CONTAMINADAS", Value = "COLONIAS CONTAMINADAS" });
            ListaCriterioRechazo.Add(new SelectListItem { Text = "COLONIAS INSUFICIENTES", Value = "COLONIAS INSUFICIENTES" });
            ListaCriterioRechazo.Add(new SelectListItem { Text = "NO DESARROLLO", Value = "NO DESARROLLO" });
            ListaCriterioRechazo.Add(new SelectListItem { Text = "MEDIO DESQUEBRAJADO", Value = "MEDIO DESQUEBRAJADO" });
            ListaCriterioRechazo.Add(new SelectListItem { Text = "CRECIMIENTO HASTA LA TAPA", Value = "CRECIMIENTO HASTA LA TAPA" });
            ListaCriterioRechazo.Add(new SelectListItem { Text = "> 4 DÍAS", Value = "> 4 DÍAS" });
            ListaCriterioRechazo.Add(new SelectListItem { Text = "MUESTRA HEMOPTOICA", Value = "MUESTRA HEMOPTOICA" });
            ListaCriterioRechazo.Add(new SelectListItem { Text = "MUESTRA HIDROLIZADA", Value = "MUESTRA HIDROLIZADA" });
            ListaCriterioRechazo.Add(new SelectListItem { Text = "MUESTRA CON RESTOS DE ALIMENTO", Value = "MUESTRA CON RESTOS DE ALIMENTO" });
            ListaCriterioRechazo.Add(new SelectListItem { Text = "MUESTRA INSUFICIENTE", Value = "MUESTRA INSUFICIENTE" });
            return ListaCriterioRechazo;
        }
        public List<SelectListItem> ListaResultadoEvaluacion()
        {
            List<SelectListItem> ListaResultadoEvaluacion = new List<SelectListItem>();
            ListaResultadoEvaluacion.Add(new SelectListItem { Text = "-", Value = "-" });
            ListaResultadoEvaluacion.Add(new SelectListItem { Text = "ACEPTABLE", Value = "ACEPTABLE" });
            ListaResultadoEvaluacion.Add(new SelectListItem { Text = "RECHAZO", Value = "RECHAZO" });
            ListaResultadoEvaluacion.Add(new SelectListItem { Text = "DUPLICIDAD", Value = "DUPLICIDAD" });
            return ListaResultadoEvaluacion;
        }
        public List<SelectListItem> ListaTipoMuestra()
        {
            List<SelectListItem> ListaTipoMuestra = new List<SelectListItem>();

            ListaTipoMuestra.Add(new SelectListItem { Text = "-", Value = "-" });
            ListaTipoMuestra.Add(new SelectListItem { Text = "Cultivo Solido", Value = "Cultivo Solido" });
            ListaTipoMuestra.Add(new SelectListItem { Text = "Cultivo Liquido", Value = "Cultivo Liquido" });
            ListaTipoMuestra.Add(new SelectListItem { Text = "Esputo", Value = "Esputo" });

            return ListaTipoMuestra;
        }
        public List<SelectListItem> ListaExamen()
        {
            List<SelectListItem> ListaExamen = new List<SelectListItem>();
            ListaExamen.Add(new SelectListItem { Text = "-", Value = "-" });
            ListaExamen.Add(new SelectListItem { Text = "LPA1", Value = "LPA1" });
            ListaExamen.Add(new SelectListItem { Text = "LPA2", Value = "LPA2" });
            ListaExamen.Add(new SelectListItem { Text = "MODS", Value = "MODS" });
            ListaExamen.Add(new SelectListItem { Text = "GENEXPERT", Value = "GENEXPERT" });
            ListaExamen.Add(new SelectListItem { Text = "IDENTIFICACIÓN MOLECULAR", Value = "IDENTIFICACIÓN MOLECULAR" });
            ListaExamen.Add(new SelectListItem { Text = "LPA 2 Y BACTEC", Value = "LPA 2 Y BACTEC" });
            ListaExamen.Add(new SelectListItem { Text = "SOLO PANEL", Value = "SOLO PANEL" });
            ListaExamen.Add(new SelectListItem { Text = "SOLO NUEVAS DROGAS", Value = "SOLO NUEVAS DROGAS" });

            return ListaExamen;
        }
    }
    public class ExportExcel
    {

    }
}
