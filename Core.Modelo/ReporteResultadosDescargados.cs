using NPoco;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Core.Modelo
{
    //Tabla Tbl_001: ReporteResultadosDescargados
    [TableName("Tbl_001")]
    [PrimaryKey("Id", AutoIncrement = true)]
    public class ReporteResultadosDescargados
    {
        public int Id { get; set; }
        public Guid CodigoVerificacion { get; set; }
        public string PacienteNombres { get; set; }
        public string PacienteDocumento { get; set; }
        public int NroInforme { get; set; }
        public int Estado { get; set; }
        public int ContadorLectura { get; set; }
        public DateTime FechaRegistro { get; set; }
        public string Resultado { get; set; }
        public string FechaResultado { get; set; }
        public string FechaObtencion { get; set; }
    }
}
