using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Model
{
    [Serializable]
    public class ResultadoDto// : EntityBase
    {
        public string Apellidos { get; set; }
        public string Nombres { get; set; }
        public Guid IdOrden { get; set; }
        public string NombreExamen { get; set; }
        public string TipoMuestra { get; set; }
        public DateTime FechaObtencionDT { get; set; }
        public string FechaObtencion { get { return FechaObtencionDT.ToString("d"); } set { } }
        public string ResultadoVerificado { get; set; }
        public DateTime FechaResultadoDT { get; set; }
        public string FechaResultado { get { return FechaResultadoDT.ToString("d"); } set { } }
        public int IdEstablecimiento { get; set; }
        public Guid IdExamen { get; set; }
        public int idExamenAgrupado { get; set; }
    }
}
