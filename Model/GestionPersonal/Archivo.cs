using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Model.GestionPersonal
{
    public class Archivo : General
    {
        public Guid idArchivo { get; set; }
        public string nombreArchivo { get; set; }
        public byte[] archivofisico { get; set; }
    }

}
