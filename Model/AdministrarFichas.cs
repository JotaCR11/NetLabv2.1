using System;
using System.ComponentModel.DataAnnotations;

namespace Model
{
    [Serializable]
    public class AdministrarFichas
    {
        [DisplayFormat(DataFormatString = "{0:MM/dd/yyyy}")]
        public string fechaObtencion { get; set; }
        [DisplayFormat(DataFormatString = "{0:MM/dd/yyyy}")]
        public string fechaResultado { get; set; }
        public string codigoOrden { get; set; }
        public string codigoMuestra { get; set; }
        public string ruta { get; set; }        
        public HistorialDescarga oHistorialDescarga { get; set; }
    }
    [Serializable]
    public class HistorialDescarga
    {
        public int idUsuario { get; set; }
        public string fechaDescarga { get; set; }
        public string codigoMuestra { get; set; }
    }
}
