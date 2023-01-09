using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Core.Modelo
{
    public class Paciente
    {
        public Guid IdPaciente { get; set; }
        public int TipoDocumento { get; set; }
        public string NroDocumento { get; set; }
    }
}
