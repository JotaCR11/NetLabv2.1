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
        public string fechaRecepcionRom { get; set; }
        public string fechaEvaluacionINS { get; set; }
        public string fechaObtencion { get; set; }
        public string fechaEntregaRomLab { get; set; }
        public string responsableEvaluacion { get; set; }

        public string calidadMuestra { get; set; }
        public string volumenMuestra { get; set; }
        public int diasRecepcionLab { get; set; }
        public string caracteristicasCultivo { get; set; }
        public string fechaSiembra { get; set; }
        public int diasRecepcionLabSiembra { get; set; }

        public string perfilResistencia { get; set; }
        public string criterioRechazo { get; set; }
        public string resultadoEvaluacion { get; set; }
        public string observacion1 { get; set; }
        public string observacion2 { get; set; }
    }

}
