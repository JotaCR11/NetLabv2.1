using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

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
        //public int idUsuarioRegistro { get; set; }
    }

}
