using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Web;

namespace Model.GestionPersonal
{
    public class Archivo : General
    {
        public Guid idArchivo { get; set; }
        public Guid idPersonal { get; set; }
        public string nombreArchivo { get; set; }
        public HttpPostedFileBase archivofisico { get; set; }
    }
    public class ArchivoPersonal : General
    {
        public Guid idArchivoPersonal { get; set; }
        public Guid idPersonal { get; set; }
        public string nombreArchivo { get; set; }
        public string ruta { get; set; }
    }
}
