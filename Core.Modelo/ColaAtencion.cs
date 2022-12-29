using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Core.Modelo
{
    public class ColaAtencion
    {
        public int Id { get; set; }//identity
        public Guid IdPaciente { get; set; }
        public bool Preferencial { get; set; }
        public int Estado { get; set; } //1: registrado/espera, 2: atendido
        public DateTime FechaCreacion { get; set; }
        public DateTime? FechaAtendido { get; set; }

        public int idUsuarioAtencion { get; set; }
        public string tipoDocumento { get; set; }
        public string nroDocumento { get; set; }
    }
}
