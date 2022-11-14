using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Model.Entomologia
{
    public class Resultado
    {
        public Guid idOrdenResultado { get; set; }
        public Guid idOrden { get; set; }
        public int idTipoVector { get; set; }
        public int idEspecie { get; set; }
        public int totalVector { get; set; }
        public string comentarioTecnico { get; set; }
        public int idUsuarioAnalista { get; set; }
    }
}
