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
        public int Estado { get; set; } //1: registrado/espera, 2: en atencion, 3: atendido
        public DateTime FechaCreacion { get; set; }
        public DateTime FechaEnAtencion { get; set; }
        public DateTime FechaAtendido { get; set; }
    }
}
