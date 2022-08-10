using System;

namespace Model
{
    [Serializable]
    public class AdministrarFichas
    {
        public string fechaObtencion { get; set; }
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
