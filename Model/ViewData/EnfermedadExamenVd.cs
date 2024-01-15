using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Model.ViewData
{
    public class EnfermedadExamenVd
    {
        public int IdEnfermedad { get; set; }
        public List<Examen> examenes { get; set; }
    }
}
